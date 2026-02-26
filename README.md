# claude-code-research (OpenClaw Skill)

Skill package for researching Claude Code official docs and translating findings into actionable OpenClaw workflows.

## Contents

- `claude-code-research/SKILL.md`
- `claude-code-research/references/*`
- `claude-code-research/scripts/fetch_docs.sh`
- `claude-code-research.skill` (packaged distributable)

## Install

### Option A: Copy into workspace

Copy `claude-code-research/` into your OpenClaw workspace under:

```bash
skills/claude-code-research/
```

### Option B: Use packaged file

Use `claude-code-research.skill` with your skill installer flow.

## Notes

- Source references come from: https://code.claude.com/docs
- Keep docs snapshots fresh by running:

```bash
bash claude-code-research/scripts/fetch_docs.sh
```
