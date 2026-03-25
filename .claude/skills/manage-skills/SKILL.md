---
name: manage-skills
description: 세션 변경사항을 분석하여 검증 스킬 누락을 탐지합니다. 기존 스킬을 동적으로 탐색하고, 새 스킬을 생성하거나 기존 스킬을 업데이트한 뒤 스킬 레지스트리를 관리합니다.
disable-model-invocation: true
argument-hint: "[선택사항: 특정 스킬 이름 또는 집중할 영역]"
---

# 세션 기반 스킬 유지보수

## 목적

현재 세션에서 변경된 내용을 분석하여 검증 스킬의 드리프트를 탐지하고 수정합니다:

1. **커버리지 누락** — 어떤 verify 스킬에서도 참조하지 않는 변경된 파일
2. **유효하지 않은 참조** — 삭제되거나 이동된 파일을 참조하는 스킬
3. **누락된 검사** — 기존 검사에서 다루지 않는 새로운 패턴/규칙
4. **오래된 값** — 더 이상 일치하지 않는 설정값 또는 탐지 명령어

## 실행 시점
- 새로운 패턴이나 규칙을 도입하는 기능을 구현한 후
- PR 전에 verify 스킬이 변경된 영역을 커버하는지 확인할 때
- 주기적으로 스킬을 코드베이스 변화에 맞춰 정렬할 때

## 등록된 검증 스킬

(아직 등록된 검증 스킬이 없습니다)

<!-- 스킬이 추가되면 아래 형식으로 등록:
| 스킬 | 설명 | 커버 파일 패턴 |
|------|------|---------------|
| `verify-example` | 예시 검증 | `src/example/**/*.ts` |
-->

## 워크플로우

### Step 1: 세션 변경사항 분석
```bash
git diff HEAD --name-only
git log --oneline main..HEAD 2>/dev/null
git diff main...HEAD --name-only 2>/dev/null
```

### Step 2: 등록된 스킬과 변경 파일 매핑
각 변경 파일이 어떤 verify 스킬에 커버되는지 확인.
커버 안 되는 파일 → UNCOVERED 표시.

### Step 3: 커버리지 갭 분석
영향받은 스킬의 SKILL.md를 읽고:
- 누락된 파일 참조
- 오래된 탐지 명령어
- 커버되지 않은 새 패턴

### Step 4: CREATE vs UPDATE 결정
- 기존 스킬 도메인 관련 → UPDATE
- 3개 이상 관련 파일이 공통 규칙 공유 → CREATE
- 그 외 → 면제

### Step 5~6: 스킬 업데이트 또는 생성
새 스킬 생성 시 이름은 반드시 `verify-`로 시작.
생성 후 아래 3개 파일 업데이트:
- `manage-skills/SKILL.md` (이 파일) — 등록된 검증 스킬 테이블
- `verify-implementation/SKILL.md` — 실행 대상 스킬 테이블
- `.claude/skills/registry.md` — 스킬 레지스트리

## Related Files

| File | Purpose |
|------|---------|
| `.claude/skills/verify-implementation/SKILL.md` | 통합 검증 스킬 |
| `.claude/skills/registry.md` | 스킬 레지스트리 |
