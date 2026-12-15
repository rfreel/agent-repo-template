# AGENTS.md

<!-- Keep this file under ~100 lines. It is a map, not a manual: point to docs/ for depth.
     `mise run lint` fails if it grows past 150 lines or names a path that does not exist.
     Replace every <FILL: ...> before committing. -->

## Project

<FILL: one or two sentences: what this repo is and who uses it.>
Stack: <FILL: e.g. "Python 3.14, uv, FastAPI, Postgres 17">.

## Commands (run from the repo root)

- Setup (idempotent, safe to re-run): `./scripts/bootstrap.sh`
- Everything CI runs: `mise run check` (= lint + typecheck + test)
- Format / autofix: `mise run fmt`
- One step only: `mise run lint` · `mise run typecheck` · `mise run test`
- List every task: `mise tasks` · `make <target>` works too where make is installed

## Definition of done

1. `mise run check` exits 0. Paste the last lines of its output in your report.
2. New behaviour has a test that fails without your change.
3. No new warnings, no skipped or deleted tests, no lowered lint levels.

## Map

- `src/` <FILL: what lives here>
- `tests/` <FILL>
- `docs/` deeper design notes (read on demand, not up front)
- `mise.toml` pinned tool versions + task graph; `mise-tasks/` per-language task scripts
- `.github/workflows/ci.yml` runs `mise run setup`, then `fmt`/`lint`/`typecheck`, then `test`; `gates` runs on PRs and a schedule

## Conventions that tools cannot discover

- <FILL: only rules an agent would get wrong by reading the code, e.g. "money is integer cents">

## Stack notes

<!-- STACK NOTES (apply.sh inserts overlay notes above this line) -->

## Also update (files that change together)

- When `mise.toml` tools change, nothing else needs editing (CI and the devcontainer read it).
- <FILL: "When X changes, also update Y and Z. Why: ...">

## Boundaries

- Always: work on a branch; keep diffs focused; run `mise run check` before saying "done".
- Ask first: adding a production dependency; changing CI, lockfiles by hand, public APIs, DB schemas.
- Never: commit secrets or `.env*`; edit generated files or lockfiles by hand; disable a failing
  test to make CI pass; push to `main` or force-push.

## Git

- Conventional, imperative commit subjects ("fix: handle empty input").
- One logical change per commit; the repo must pass `mise run check` at each commit.

## Gotchas

- <FILL: landmines, e.g. "tests need TZ=UTC", "port 5432 must be free">
