#!/usr/bin/env bash
set -euo pipefail

BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
OUT_DIR="$BASE_DIR/references/snapshots"
mkdir -p "$OUT_DIR"

fetch() {
  local url="$1"
  local name="$2"
  echo "Fetching $url -> $name"
  curl -fsSL "$url" -o "$OUT_DIR/$name"
}

fetch "https://code.claude.com/docs/llms.txt" "llms.txt"
fetch "https://code.claude.com/docs/en/skills.md" "skills.md"
fetch "https://code.claude.com/docs/en/headless.md" "headless.md"
fetch "https://code.claude.com/docs/en/cli-reference.md" "cli-reference.md"

echo "Done. Files in: $OUT_DIR"
