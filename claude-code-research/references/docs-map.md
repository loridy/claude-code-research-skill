# Claude Code Docs Map (official)

Primary index: `https://code.claude.com/docs/llms.txt`

Read this first to route requests.

## Core pages

- Overview: `https://code.claude.com/docs/en/overview.md`
- CLI reference: `https://code.claude.com/docs/en/cli-reference.md`
- Programmatic/headless (`claude -p`): `https://code.claude.com/docs/en/headless.md`
- Skills: `https://code.claude.com/docs/en/skills.md`
- Settings: `https://code.claude.com/docs/en/settings.md`
- Permissions: `https://code.claude.com/docs/en/permissions.md`
- MCP: `https://code.claude.com/docs/en/mcp.md`
- Hooks: `https://code.claude.com/docs/en/hooks.md`
- Model config: `https://code.claude.com/docs/en/model-config.md`

## Routing guide

- User asks about command flags/options → read **CLI reference**.
- User asks about automation/CI/non-interactive usage → read **headless** + **CLI reference**.
- User asks about custom slash commands or skill packaging → read **skills**.
- User asks about safety or permission prompts → read **permissions**.
- User asks about external tools integration → read **MCP**.

## Notes

- Prefer official page terminology and examples.
- If docs appear outdated, rerun `scripts/fetch_docs.sh` and use refreshed snapshots.
