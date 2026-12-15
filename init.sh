#!/usr/bin/env bash
# Apply language/type overlays to this repo in place, then remove the template scaffolding.
# Usage: ./init.sh [--protect] lang/python [lang/go ...] [type/cli ...] [extra/format-on-edit]
#   No arguments: print the menu.
#   --protect: also apply the main-branch ruleset on GitHub (scripts/protect-main.sh).
#              Alone, it only applies the ruleset.
# Never overwrites: an existing file that differs is left alone and the overlay's
# version is written to .kit-incoming/ for a manual merge.
set -euo pipefail
cd "$(dirname "$0")"
target="$PWD"
OVL="$target/.template/overlays"
[ -d "$OVL" ] || { echo "init: .template/ not found (already initialised?)" >&2; exit 1; }

menu() {
  echo "Languages (lang/<name>):"
  for d in "$OVL"/lang/*/; do echo "  lang/$(basename "$d")"; done
  echo "Project types (type/<name>):"
  for d in "$OVL"/type/*/; do echo "  type/$(basename "$d")"; done
  echo
  echo "Extras (extra/<name>):"
  for d in "$OVL"/extra/*/; do echo "  extra/$(basename "$d")"; done
  echo
  echo "Usage: ./init.sh [--protect] lang/python [lang/go ...] [type/cli ...] [extra/format-on-edit]"
}
protect=0; args=()
for a in "$@"; do
  if [ "$a" = "--protect" ]; then protect=1; else args+=("$a"); fi
done
set -- ${args[@]+"${args[@]}"}
if [ $# -eq 0 ]; then
  if [ $protect -eq 1 ]; then exec ./scripts/protect-main.sh; fi
  menu; exit 0
fi

# Validate everything first so a typo does not leave a half-applied repo.
for o in "$@"; do
  [ -d "$OVL/$o" ] || { echo "init: unknown overlay: $o" >&2; echo >&2; menu >&2; exit 1; }
done

copy_tree() {
  local src="$1" rel dst
  while IFS= read -r rel; do
    rel="${rel#./}"; dst="$target/$rel"
    if [ -e "$dst" ] || [ -L "$dst" ]; then
      if ! cmp -s "$src/$rel" "$dst" 2>/dev/null; then
        mkdir -p "$(dirname "$target/.kit-incoming/$rel")"
        cp -P "$src/$rel" "$target/.kit-incoming/$rel"
        echo "kept existing $rel (overlay version in .kit-incoming/$rel)"
      fi
    else
      mkdir -p "$(dirname "$dst")"; cp -P "$src/$rel" "$dst"
    fi
  done < <(cd "$src" && find . \( -type f -o -type l \) -print | sort)
}
insert_before() {
  local tmp; tmp="$(mktemp)"
  awk -v pat="$2" -v ins="$3" '$0 ~ pat { while ((getline l < ins) > 0) print l; close(ins) } { print }' "$1" > "$tmp"
  cat "$tmp" > "$1"; rm -f "$tmp"
}
insert_after() {
  local tmp; tmp="$(mktemp)"
  awk -v pat="$2" -v l="$3" '{ print } $0 ~ pat { print l }' "$1" > "$tmp"
  cat "$tmp" > "$1"; rm -f "$tmp"
}

for o in "$@"; do
  d="$OVL/$o"
  [ -d "$d/files" ] && copy_tree "$d/files"
  if [ -f "$d/tools.toml" ] && grep -q '^# @overlay-tools' "$target/mise.toml"; then
    while IFS= read -r line; do
      case "$line" in ''|'#'*) continue;; esac
      name="${line%%[ =]*}"; name="${name#\"}"; name="${name%\"}"
      grep -qE "^\"?${name}\"? *=" "$target/mise.toml" || insert_after "$target/mise.toml" '^# @overlay-tools' "$line"
    done < "$d/tools.toml"
  fi
  if [ -f "$d/gitignore.txt" ] && ! grep -qxF "$(head -n1 "$d/gitignore.txt")" "$target/.gitignore"; then
    cat "$d/gitignore.txt" >> "$target/.gitignore"
  fi
  if [ -f "$d/AGENTS.fragment.md" ] && grep -q '<!-- STACK NOTES' "$target/AGENTS.md" \
     && ! grep -qxF "$(head -n1 "$d/AGENTS.fragment.md")" "$target/AGENTS.md"; then
    insert_before "$target/AGENTS.md" '<!-- STACK NOTES' "$d/AGENTS.fragment.md"
  fi
  echo "applied $o"
done
find "$target/mise-tasks" -type f -exec chmod +x {} + 2>/dev/null || true
chmod +x "$target/scripts/bootstrap.sh" 2>/dev/null || true

# CODEOWNERS: point it at the owner of this repo instead of the template author.
owner=""
if command -v gh >/dev/null 2>&1; then owner="$(gh repo view --json owner -q .owner.login 2>/dev/null || true)"; fi
if [ -z "$owner" ]; then
  url="$(git -C "$target" remote get-url origin 2>/dev/null || true)"
  owner="$(printf '%s' "$url" | sed -nE 's#^(git@[^:]+:|https?://[^/]+/|ssh://[^/]+/)([^/]+)/.*#\2#p' | head -n1)"
fi
if [ -f "$target/.github/CODEOWNERS" ]; then
  if [ -n "$owner" ]; then
    sed -i.bak "s/@rfreel/@$owner/g" "$target/.github/CODEOWNERS" && rm -f "$target/.github/CODEOWNERS.bak"
    echo "CODEOWNERS now points at @$owner"
  else
    sed -i.bak '1i # TODO: replace @rfreel with your GitHub user or team (owner not detected)' "$target/.github/CODEOWNERS" && rm -f "$target/.github/CODEOWNERS.bak"
    echo "warning: could not detect the repo owner; left a TODO in .github/CODEOWNERS"
  fi
fi

rm -f "$target/.github/workflows/template-selftest.yml"
rm -rf "$target/.template"
rm -f "$target/init.sh"
cat <<'EOF'

init: done. .template/ and init.sh removed.
Next:
  1. ./scripts/bootstrap.sh && mise run check
  1b. Commit the lockfiles it creates (uv.lock, pnpm-lock.yaml, Cargo.lock, gradle.lockfile): CI installs with --locked / --frozen-lockfile
  2. Fill in every <FILL: ...> in AGENTS.md (mise run lint fails until the paths it names exist)
  3. Replace the README with your own, then commit
  4. Optional: ./scripts/protect-main.sh (require check + test on main; needs gh and an existing GitHub repo)
EOF
if [ "$protect" -eq 1 ]; then ./scripts/protect-main.sh || echo "warning: --protect failed; run ./scripts/protect-main.sh once the repo exists on GitHub" >&2; fi
