#!/usr/bin/env bash
# Hook: SessionStart
# 세션 시작 시 최근 git 커밋과 progress/current.md를 컨텍스트로 로드

set -euo pipefail

REPO_ROOT=$(git rev-parse --show-toplevel 2>/dev/null) || REPO_ROOT="$CLAUDE_PROJECT_DIR"
cd "$REPO_ROOT" || exit 0

CONTEXT=""

# progress/current.md 로드
if [ -f "progress/current.md" ]; then
  CURRENT=$(cat "progress/current.md" 2>/dev/null || true)
  if [ -n "$CURRENT" ]; then
    CONTEXT="progress/current.md:\n$CURRENT\n\n"
  fi
fi

# 최근 git 커밋
RECENT_COMMITS=$(git log --oneline -5 2>/dev/null || true)
if [ -n "$RECENT_COMMITS" ]; then
  CONTEXT="${CONTEXT}Recent commits:\n$RECENT_COMMITS"
fi

# JSON 출력
if [ -n "$CONTEXT" ]; then
  ESCAPED=$(echo -e "$CONTEXT" | python3 -c 'import sys,json; print(json.dumps(sys.stdin.read()))' 2>/dev/null || echo "\"$CONTEXT\"")
  echo "{\"additionalContext\": $ESCAPED}"
fi
