### Monorepo

- Each app/package may have its own `AGENTS.md` with its local commands; the nearest file wins.
  Codex concatenates root-to-leaf (32 KiB cap); Claude Code loads a subfolder's file when it reads files there.
- Root `mise run check` must cover every package. Add one task script per language, not per package.
- JS/TS: pnpm workspaces (`pnpm-workspace.yaml`), run in one package with `pnpm --filter <name> <script>`.
- Python: uv workspace (`[tool.uv.workspace] members = [...]`). Rust: `[workspace]` + `[workspace.lints]`. Go: `go.work`.
