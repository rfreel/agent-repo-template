#!/usr/bin/env bash
# Apply language/type overlays to this repo in place, then remove the template scaffolding.
# Usage: ./init.sh lang/python [lang/go ...] [type/cli ...]
#   No arguments: print the menu.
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
  echo "Usage: ./init.sh lang/python [lang/go ...] [type/cli ...]"
}
[ $# -ge 1 ] || { menu; exit 0; }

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
      name="${line%%[ =]*}"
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

rm -rf "$target/.template"
rm -f "$target/init.sh"
cat <<'EOF'

init: done. .template/ and init.sh removed.
Next:
  1. ./scripts/bootstrap.sh && mise run check
  2. Fill in every <FILL: ...> in AGENTS.md (mise run lint fails until the paths it names exist)
  3. Replace the README and CODEOWNERS with your own, then commit
EOF
