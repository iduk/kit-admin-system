# Skills Registry

사용 가능한 스킬. 관련 작업 시 반드시 Skill tool로 호출한다.

## 글로벌 스킬 (~/.claude/skills/)

| 스킬 | 설명 |
|------|------|
| `coding-standards` | 코드 작성/리뷰 시 |
| `api-conventions` | API 설계 시 |
| `database-patterns` | DB 스키마/쿼리 시 |
| `component-design` | 프론트엔드 컴포넌트 시 |
| `error-handling` | 에러 처리 시 |
| `security-guide` | 인증/보안 시 |
| `screen-design-output` | 화면 설계서 시 |
| `testing-guide` | TC 작성/테스트 코드 작성 시 |
| `troubleshooting-process` | 디버깅/문제해결 시 |

## 로컬 스킬 (.claude/skills/)

| 스킬 | 설명 |
|------|------|
| `verify-implementation` | 구현 검증 통합 실행 |
| `manage-skills` | 세션 변경 분석 → verify 스킬 생성/관리 |

## 검증 스킬 (자동 추가)

manage-skills가 verify 스킬을 생성하면 아래 테이블에 자동 추가된다.

| 스킬 | 설명 | 커버 파일 패턴 |
|------|------|--------------|
| `verify-implementation` | 등록된 verify 스킬 통합 실행 | - |
| `manage-skills` | 세션 변경 분석 → verify 스킬 생성/관리 | - |
