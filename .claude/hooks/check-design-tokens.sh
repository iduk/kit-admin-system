#!/bin/bash
# check-design-tokens.sh
# 프론트엔드 파일 수정 시 design-system.md 미정의 값 감지
# PostToolUse (Write|Edit) 에서 실행

TOOL_INPUT="${TOOL_INPUT:-}"
DESIGN_SYSTEM="contract/design-system.md"

if [ ! -f "$DESIGN_SYSTEM" ]; then
  exit 0
fi

if ! echo "$TOOL_INPUT" | grep -qE '\.(tsx|jsx|css|scss)'; then
  exit 0
fi

MODIFIED_FILE=$(echo "$TOOL_INPUT" | grep -oE '[a-zA-Z0-9_/.-]+\.(tsx|jsx|css|scss)' | head -1)
if [ -z "$MODIFIED_FILE" ] || [ ! -f "$MODIFIED_FILE" ]; then
  exit 0
fi

DEFINED_COLORS=$(grep -oE '#[0-9a-fA-F]{6}' "$DESIGN_SYSTEM" | sort -u)
USED_COLORS=$(grep -oE '#[0-9a-fA-F]{6}' "$MODIFIED_FILE" | sort -u)

VIOLATIONS=""
for color in $USED_COLORS; do
  if ! echo "$DEFINED_COLORS" | grep -qiF "$color"; then
    VIOLATIONS="$VIOLATIONS $color"
  fi
done

if [ -n "$VIOLATIONS" ]; then
  echo "⚠️  design-system.md 미정의 색상값:$VIOLATIONS"
  echo "contract/design-system.md의 토큰만 사용하세요."
fi
