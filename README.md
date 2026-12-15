# agent-repo-template

A repo that coding agents and humans can both work in: one task graph (`mise run check`), one CI file that runs the same commands, and `AGENTS.md` as the map.

## Quickstart

1. Click **Use this template** on GitHub, then clone your new repo.
2. Run `./init.sh lang/python` (or `lang/typescript`, `lang/rust`, `lang/go`, `lang/jvm`, `lang/cpp`, `lang/swift`; add `type/cli`, `type/api`, ... if you like). Run `./init.sh` alone to see the full menu.
3. Run `./scripts/bootstrap.sh` (installs mise user-local), then `mise run check`.

`init.sh` never overwrites your files, then deletes itself and `.template/`.

## What you get

- `mise.toml` + `mise-tasks/`: `setup`, `fmt`, `lint`, `typecheck`, `test`, `check`, `gates`
- `.github/workflows/ci.yml`: `check` then `test` on every push and PR; slow `gates` on PRs, a 6-hourly schedule and manual runs
- Dependabot for pinned actions (7-day cooldown), PR template, CODEOWNERS
- `AGENTS.md` (+ `CLAUDE.md`, Cursor, Gemini, devcontainer wiring)

Before your first PR, edit `.github/CODEOWNERS` (it ships as `* @rfreel`).

by Freelsgood
