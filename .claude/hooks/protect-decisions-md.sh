#!/bin/bash
# protect-decisions-md.sh
# decisions.md에 대한 Edit(부분 수정) 도구 사용을 차단
# append-only 정책 강제
# PreToolUse (Edit) 에서 실행

TOOL_INPUT="${TOOL_INPUT:-}"

if ! echo "$TOOL_INPUT" | grep -q "decisions.md"; then
  exit 0
fi

cat << 'EOF'
{
  "hookSpecificOutput": {
    "hookEventName": "PreToolUse",
    "permissionDecision": "deny",
    "permissionDecisionReason": "decisions.md는 append-only입니다. Edit(부분 수정)은 금지됩니다. 기존 내용을 유지하고 하단에 새 항목을 추가하는 방식으로 Write 도구를 사용하세요."
  }
}
EOF
