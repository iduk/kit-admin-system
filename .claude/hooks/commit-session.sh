#!/usr/bin/env bash
# Hook: Stop
# 세션 종료 시 변경사항 자동 커밋

set -euo pipefail

REPO_ROOT=$(git rev-parse --show-toplevel 2>/dev/null) || REPO_ROOT="$CLAUDE_PROJECT_DIR"
cd "$REPO_ROOT" || exit 0

git add -u 2>/dev/null || true

if git diff-index --quiet HEAD 2>/dev/null; then
  exit 0
fi

DIFF=$(git diff --cached 2>/dev/null | head -2000)

COMMIT_MSG=""
if command -v claude &>/dev/null; then
  COMMIT_MSG=$(echo "$DIFF" | claude -p \
    "You are a commit message generator. Write a single commit message.
Rules:
- First line: 'WIP(scope): short summary' (max 72 chars)
- Always use 'WIP' prefix
- Output ONLY the commit message" 2>/dev/null) || true
fi

if [ -z "$COMMIT_MSG" ]; then
  FILE_COUNT=$(git diff --cached --name-only | wc -l | tr -d ' ')
  COMMIT_MSG="wip: update $FILE_COUNT files"
fi

echo "$COMMIT_MSG" | git commit -F - 2>/dev/null || \
  echo "wip: auto-save" | git commit -F - --no-verify 2>/dev/null || true
