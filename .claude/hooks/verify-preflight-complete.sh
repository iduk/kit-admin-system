#!/bin/bash
# verify-preflight-complete.sh
# Stop 이벤트에서 실행 — kit-workspace 기준으로 수정

# progress/current.md 없으면 무시
if [ ! -f "progress/current.md" ]; then
  exit 0
fi

MANIFEST="base/manifest.json"
DECISIONS="base/decisions.md"
ERRORS=""
PASS_COUNT=0
TOTAL=3

# 조건 1: manifest.json 존재 + 최소 1개 모듈 등록
if [ -f "$MANIFEST" ]; then
  MODULE_COUNT=$(grep -c '"items"' "$MANIFEST" 2>/dev/null || echo 0)
  if [ "$MODULE_COUNT" -gt 0 ]; then
    PASS_COUNT=$((PASS_COUNT + 1))
  else
    ERRORS="$ERRORS\n  ❌ 조건1: manifest.json에 등록된 모듈이 없음"
  fi
else
  ERRORS="$ERRORS\n  ❌ 조건1: manifest.json이 없음"
fi

# 조건 2: decisions.md 존재 + 최소 1건 기록
if [ -f "$DECISIONS" ] && [ "$(wc -l < $DECISIONS)" -gt 5 ]; then
  PASS_COUNT=$((PASS_COUNT + 1))
else
  ERRORS="$ERRORS\n  ❌ 조건2: decisions.md가 없거나 기록이 부족함"
fi

# 조건 3: progress/current.md가 갱신됨 (기본 메시지가 아님)
if grep -q "없음 (초기 상태)" "progress/current.md" 2>/dev/null; then
  ERRORS="$ERRORS\n  ❌ 조건3: progress/current.md가 아직 초기 상태"
else
  PASS_COUNT=$((PASS_COUNT + 1))
fi

# 결과 출력
if [ "$PASS_COUNT" -eq "$TOTAL" ]; then
  echo "✅ 세션 종료 체크 통과 (${PASS_COUNT}/${TOTAL})"
elif [ "$PASS_COUNT" -ge 2 ]; then
  echo "📋 세션 종료 체크 (${PASS_COUNT}/${TOTAL} 충족)"
  echo -e "$ERRORS"
fi
