#!/bin/bash
# check-manifest-sync.sh
# req/ 파일 추가 시 manifest.json에 등록되어 있는지 검증
# PostToolUse (Write|Edit) 에서 실행

TOOL_INPUT="${TOOL_INPUT:-}"
if ! echo "$TOOL_INPUT" | grep -q "req/"; then
  exit 0
fi

MANIFEST="base/manifest.json"
if [ ! -f "$MANIFEST" ]; then
  exit 0
fi

REQ_FILES=$(ls req/*.md 2>/dev/null | xargs -I{} basename {})
if [ -z "$REQ_FILES" ]; then
  exit 0
fi

REGISTERED=$(cat "$MANIFEST" | grep -o '"current":\s*"req/[^"]*"' | sed 's/"current":\s*"req\///;s/"//')

MISSING=""
for f in $REQ_FILES; do
  if ! echo "$REGISTERED" | grep -qF "$f"; then
    MISSING="$MISSING $f"
  fi
done

if [ -n "$MISSING" ]; then
  echo "⚠️  manifest.json에 미등록된 req 파일:$MISSING"
  echo "base/manifest.json에 해당 항목을 추가하세요."
fi
