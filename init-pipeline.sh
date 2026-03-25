#!/bin/bash
# kit-workspace 루트에서 실행: ./init-pipeline.sh
# 이미 초기화된 경우 기존 파일은 건드리지 않는다

echo "📁 KIT Workspace 파일 체계 초기화..."

mkdir -p base req contract tc progress domain .claude/agents .claude/skills

# manifest.json
if [ ! -f base/manifest.json ]; then
cat > base/manifest.json << 'EOF'
{
  "project": "KIT 학사관리시스템",
  "version": "2.0",
  "updated_at": "",
  "phase": "2차 개발",
  "modules": {}
}
EOF
echo "  ✅ base/manifest.json"
else
  echo "  ⏭️  base/manifest.json (이미 존재)"
fi

# decisions.md
if [ ! -f base/decisions.md ]; then
cat > base/decisions.md << 'EOF'
# 결정 로그

> 모든 결정은 시간순 append-only. 이전 기록을 수정/삭제하지 않는다.

---
EOF
echo "  ✅ base/decisions.md"
else
  echo "  ⏭️  base/decisions.md (이미 존재)"
fi

# progress/current.md
if [ ! -f progress/current.md ]; then
cat > progress/current.md << 'EOF'
# 현재 진행 상황

## 마지막 작업
- 없음 (초기 상태)

## 다음 할 일
- 첫 번째 기능 req 작성
EOF
echo "  ✅ progress/current.md"
else
  echo "  ⏭️  progress/current.md (이미 존재)"
fi

echo ""
echo "✅ 초기화 완료."
echo ""
echo "사용법:"
echo "  cd /Users/duki/Documents/WORK/repo/kit-workspace"
echo "  claude"
echo "  > 수강생관리 목록 화면 만들어줘"
