# Claude Code Skills Reference (official behavior)

## Key facts

- Skill entrypoint is `SKILL.md` with YAML frontmatter + markdown instructions.
- Skill directories can include supporting files and scripts.
- Skills can be auto-invoked by model or manually invoked by slash command.

## Important frontmatter fields

- `name`
- `description`
- `disable-model-invocation: true` (manual-only)
- `user-invocable: false` (background-only)
- `allowed-tools`
- `model`
- `context: fork` + `agent` (subagent routing)

## Practical design rules

1. Keep `SKILL.md` concise; move detail into `references/`.
2. Put reusable deterministic tasks in `scripts/`.
3. Include clear trigger phrases in `description`.
4. Add examples that users can run immediately.

## OpenClaw-specific note

OpenClaw skill load precedence includes `<workspace>/skills`, so placing skills there makes them directly available in this workspace.
