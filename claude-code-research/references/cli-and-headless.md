# Claude CLI + Headless Quick Reference

## Modes

- Interactive: `claude`
- Non-interactive programmatic: `claude -p "..."`

## High-value flags

- Continue latest: `-c` / `--continue`
- Resume session: `-r <session>` / `--resume <session>`
- Output format: `--output-format text|json|stream-json`
- Structured output: `--json-schema '<schema>'`
- Auto-approve tools: `--allowedTools "Read,Edit,Bash"`
- Bound cost: `--max-budget-usd 5.00`
- Bound turns: `--max-turns 3`
- Add directories: `--add-dir <path>`
- Model selection: `--model <model-name-or-alias>`

## Practical automation patterns

### 1) Deterministic extraction (JSON)
```bash
claude -p "Extract top risks from report.md" \
  --output-format json \
  --json-schema '{"type":"object","properties":{"risks":{"type":"array","items":{"type":"string"}}},"required":["risks"]}'
```

### 2) Controlled coding task
```bash
claude -p "Run tests and fix failures" \
  --allowedTools "Bash,Read,Edit" \
  --max-turns 6
```

### 3) Streaming output
```bash
claude -p "Summarize logs" \
  --output-format stream-json \
  --verbose \
  --include-partial-messages
```

## Cautions

- `--dangerously-skip-permissions` is high risk; avoid by default.
- In `-p` mode, user-invoked slash commands are not the primary flow; describe task explicitly.
