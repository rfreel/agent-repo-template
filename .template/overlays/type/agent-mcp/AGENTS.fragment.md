### Agent / MCP server / plugin

- MCP config for clients is committed: `.mcp.json` (Claude Code), `.cursor/mcp.json` (Cursor), `.codex/config.toml` (Codex).
- Exercise the server by hand with `npx @modelcontextprotocol/inspector` before reporting a tool works.
- Tool names, input schemas and descriptions are public API: snapshot-test them.
- Skills live in `.agents/skills/<name>/SKILL.md` (`name` must match the folder; `description` says when to use it).
