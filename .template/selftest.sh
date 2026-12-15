#!/usr/bin/env bash
# Prove an overlay set works: copy this repo to a temp dir, run init, then setup + check + gates.
# Usage: [SELFTEST_TOOLS="swift@6.4.3"] .template/selftest.sh lang/python [type/cli ...]
# SELFTEST_TOOLS: extra mise tools to add in the copy (for example a toolchain the host lacks).
# Used by .github/workflows/template-selftest.yml and handy locally. Removed by init.sh with .template/.
set -euo pipefail
[ $# -ge 1 ] || { echo "usage: $0 lang/<name> [overlay ...]" >&2; exit 2; }
src="$(cd "$(dirname "$0")/.." && pwd)"
work="$(mktemp -d)"
cp -a "$src/." "$work/"
cd "$work"
./init.sh "$@"
git add -A >/dev/null
mise trust --quiet
for tool in ${SELFTEST_TOOLS:-}; do mise use "$tool"; done
mise install
# First run outside CI mode so uv.lock / pnpm-lock.yaml get created, then the CI-style locked run.
CI= mise run setup
mise run setup
mise run check
mise run gates
echo "selftest ok: $* (in $work)"
