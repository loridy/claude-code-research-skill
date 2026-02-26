---
name: claude-code-research
description: Research Claude Code official documentation and produce actionable implementation guidance for OpenClaw users. Use when asked to integrate Claude Code, explain Claude CLI flags/modes, design Claude-based automation workflows, or validate behavior against https://code.claude.com/docs.
---

# Claude Code Research

Use this skill to answer Claude Code integration/questions from official docs, then translate them into concrete OpenClaw-ready steps.

## Workflow

1. Read `references/docs-map.md` to find relevant official pages quickly.
2. Read only the needed reference files (avoid loading everything).
3. If missing or stale, refresh docs using `scripts/fetch_docs.sh`.
4. Produce output in this order:
   - What Claude Code can do (from docs)
   - What this means for OpenClaw workflow
   - Exact commands/config snippets
   - Risks/limits (permissions, auth, non-interactive vs interactive)

## Output rules

- Prefer official Claude Code terms: **skills**, **CLI flags**, **Agent SDK**, **print mode (`-p`)**.
- Distinguish clearly:
  - interactive session (`claude`)
  - non-interactive/automation (`claude -p ...`)
- For automation requests, include at least one reproducible command example.
- If a user asks for “Claude to do web research,” require a deterministic data-fetch stage and then LLM synthesis stage.

## OpenClaw translation checklist

When user asks “can ClawdBot use this directly?”, map Claude docs to OpenClaw with:

1. Where config/skill should live (`<workspace>/skills/...`).
2. Whether credentials are needed and where to store them.
3. Which parts run server-side vs frontend.
4. A minimal safe rollout plan (MVP command, validation, then expansion).

## Resources

- Docs index and navigation: `references/docs-map.md`
- CLI/automation quick reference: `references/cli-and-headless.md`
- Skills-specific reference: `references/skills-reference.md`
- Refresh helper: `scripts/fetch_docs.sh`
