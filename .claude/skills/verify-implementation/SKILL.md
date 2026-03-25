---
name: verify-implementation
description: 프로젝트의 모든 verify 스킬을 순차 실행하여 통합 검증 보고서를 생성합니다. 기능 구현 후, PR 전, 코드 리뷰 시 사용.
disable-model-invocation: true
argument-hint: "[선택사항: 특정 verify 스킬 이름]"
---

# 구현 검증

## 목적

프로젝트에 등록된 모든 `verify-*` 스킬을 순차적으로 실행하여 통합 검증을 수행합니다.

## 실행 시점
- 새로운 기능을 구현한 후
- Pull Request를 생성하기 전
- 코드 리뷰 중

## 실행 대상 스킬

(아직 등록된 검증 스킬이 없습니다)

<!-- 스킬이 추가되면 아래 형식으로 등록:
| # | 스킬 | 설명 |
|---|------|------|
| 1 | `verify-example` | 예시 검증 설명 |
-->

## 워크플로우

### Step 1: 실행 대상 스킬 확인
등록된 스킬이 0개이면 `/manage-skills` 실행 안내 후 종료.
1개 이상이면 순차 실행.

### Step 2: 각 스킬 실행
1. 해당 스킬의 SKILL.md 읽기
2. Workflow 단계별 검사 실행
3. PASS/FAIL 판정 (Exceptions 참조)
4. 이슈 기록 (파일 경로, 문제, 수정 방법)

### Step 3: 통합 보고서 출력
모든 스킬 실행 후 요약 보고서 생성.
이슈 발견 시 수정 옵션 제시 (전체/개별/건너뛰기).

### Step 4: 수정 후 재검증
수정 적용 후 이슈 있던 스킬만 재실행.

## Related Files

| File | Purpose |
|------|---------|
| `.claude/skills/manage-skills/SKILL.md` | 스킬 유지보수 |
| `CLAUDE.md` | 프로젝트 지침 |
