# agent-repo-template

A repo that coding agents and humans can both work in: one task graph (`mise run check`), one CI file that runs the same commands, and `AGENTS.md` as the map.

## Quickstart

1. Click **Use this template** on GitHub, then clone your new repo.
2. Run `./init.sh lang/python` (or `lang/typescript`, `lang/rust`, `lang/go`, `lang/jvm`, `lang/cpp`, `lang/swift`; add `type/cli`, `type/api`, ... if you like). Run `./init.sh` alone to see the full menu.
3. Run `./scripts/bootstrap.sh` (installs mise user-local), then `mise run check`.

`init.sh` never overwrites your files, points CODEOWNERS at your GitHub user, then deletes itself and `.template/`. Add `extra/format-on-edit` for editor format hooks.

Optional: `./init.sh --protect lang/python` (or `./scripts/protect-main.sh` later) applies a ruleset to `main` on GitHub: `check` and `test` must pass, no force-push or deletion, admins can bypass. Rulesets do not copy over from a template, so this is a one-time step per repo. It needs `gh` and admin rights.

## What you get

- `mise.toml` + `mise-tasks/`: `setup`, `fmt`, `lint`, `typecheck`, `test`, `check`, `gates`
- Per-language `gates` (run on PRs and a schedule): pip-audit, pnpm audit, cargo audit, govulncheck, OSV scan of the Gradle lockfile, ASan + UBSan tests, Swift strict-concurrency build
- `.github/workflows/ci.yml`: `check` then `test` on every push and PR; slow `gates` on PRs, a 6-hourly schedule and manual runs
- Dependabot for pinned actions (7-day cooldown), PR template, CODEOWNERS
- `AGENTS.md` (+ `CLAUDE.md`, Cursor, Gemini, devcontainer wiring)

`.github/workflows/template-selftest.yml` runs init + check + gates for all 7 languages on PRs that touch `.template/` or `init.sh`. It exists only in the template; init removes it.

by Freelsgood
