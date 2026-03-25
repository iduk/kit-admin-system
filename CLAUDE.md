# KIT Workspace — Claude Code 운영 지침

## 이 파일의 목적

Claude Code가 이 워크스페이스에서 실행될 때 **자동으로** 읽고 따라야 할 지시서다.
사람이 매번 설명하지 않아도 아래 절차를 스스로 수행한다.

---

## 프로젝트 개요

| 항목 | 내용 |
|------|------|
| 프로젝트 | KIT 외국인 학생 입학/학사 관리 시스템 |
| 현재 단계 | 2차 개발 |
| 배포 목표 | 2026-04-24 |
| 개발 체제 | 1인 개발 (프론트 + 백엔드 전부) + AI |

## 레포 구성

| 역할 | 경로 | 코드 작성 위치 |
|------|------|--------------|
| 관리자 프론트 (React/FSD) | `../kit-frontend-admin` | 2차 관리자 화면 전부 여기 |
| 학생 포털 프론트 (React) | `../kit-frontend-web` | 학생용 화면 여기 |
| 학생 포털 API (Spring Boot) | `../kit-backend-api` | 학생 포털 API 여기 |
| 관리자 API (Spring Boot) | `../kit-backend-admin` | 관리자 API 여기 (2차 메인) |
| 배치 스케줄러 | `../kit-backend-batch` | 배치 작업 여기 |

> 2차 개발 주 작업: `../kit-frontend-admin` + `../kit-backend-admin`
> kit-workspace 자체에는 코드를 쓰지 않는다. 문서/상태 관리만 한다.

## 기획 스펙 위치

**기획 명세서**
- 경로: `../kit-frontend-admin/docs/specs_2nd/`
- `INDEX.md` — 전체 화면 목록 및 파일 인덱스
- `SPEC_2ND.md` — 마스터 명세서 (154개 화면 전체 상세)
- `KO.{번호}_{기능명}.md` — 기능별 상세 설계서

**Figma 원본 (참조용)**
- URL: `https://www.figma.com/design/8frPKJNGKoRXvrD5RJ7xkH/`
- specs_2nd/가 불명확할 때 직접 참조

---

## ⚡ 작업 시작 전 필수 절차 (매 세션, 매 작업마다)

compact 발생 후에도 이 절차를 동일하게 수행하면 상태가 복원된다.

```
1. base/manifest.json 읽기          → 전체 진행 상태 파악
2. base/decisions.md 최근 10건 확인 → 최근 결정사항 인지
3. progress/current.md 읽기         → 이전 작업 이어받기
4. 작업 대상 req/ 파일 읽기         → 요구사항 파악
5. 해당 contract/ 파일 읽기         → 개발 규격 파악 (있는 경우)
6. domain/ 관련 파일 읽기           → 도메인 규칙 파악 (있는 경우)
```

---

## 🚀 신규 기능 작업 흐름

사람이 "수강생관리 만들어줘"처럼 기능을 요청하면 아래 흐름을 **자동으로** 수행한다.

### Step 1 — 기획 스펙 읽기
```
../kit-frontend-admin/docs/specs_2nd/ 에서 해당 기능 파일 찾기
→ 화면 구조, API 요구사항, 상태 정의 파악
```

### Step 2 — req 작성
```
req/{모듈코드}_{순번}_{yyyyMMdd_HHmm}.md 생성
base/manifest.json → 해당 item status: "pending" 추가
base/decisions.md → req 작성 기록
```

### Step 3 — contract 작성 (tech-lead 에이전트)
```
req 분석 후 contract/{모듈코드}_{순번}_{yyyyMMdd_HHmm}.md 생성
포함 내용:
  - API 엔드포인트 (URL, method, 요청/응답 타입)
  - DB 스키마 변경 (신규 테이블, 컬럼, 인덱스)
  - 비즈니스 규칙 (상태 전이, 유효성 검사)
  - 프론트엔드 화면 구성 요소
base/manifest.json → contract 경로 업데이트
```

### Step 4 — 구현 (fullstack-developer 에이전트)
```
contract 기반으로 구현
  - 백엔드: Spring Boot + MyBatis (기존 패턴 파악 후 동일 패턴 적용)
  - 프론트: React + FSD 구조 (kit-frontend-admin 기존 패턴 따름)
base/manifest.json → status: "in_progress"
```

### Step 5 — 완료 처리
```
base/manifest.json → status: "done"
progress/current.md → 완료 내용 + 다음 할 일 갱신
base/decisions.md → 완료 기록
```

---

## 모듈 코드 (2차 개발)

| 코드 | 메뉴 | 기획 파일 |
|------|------|----------|
| `home` | 홈 (대시보드) | KO.02.00_홈.md |
| `usr` | 사용자관리 확장 | KO.03.01_교직원관리.md, KO.03.02_강사관리.md |
| `stu` | 학생관리 | KO.07.01_수강생관리.md, KO.07.02_학적상태변경.md, KO.07.03_학생계정관리.md |
| `cls` | 수업관리 | KO.08.00_수업관리_공통.md ~ KO.08.18_강의계획서관리.md |
| `grd` | 성적관리 | KO.09.00_성적관리_공통.md ~ KO.09.04_성적정보조회.md |
| `cns` | 상담/평가관리 | KO.10.00_상담평가_공통.md ~ KO.10.12_평가결과.md |
| `doc` | 출력물관리 | KO.11.00_출력물관리.md |
| `brd` | 게시판관리 | KO.12.01_공지사항관리.md |
| `sys` | 시스템관리 확장 | KO.04.04_접속업무내역.md ~ KO.04.06_푸시전송.md |
| `reg` | 등록관리 이월 | 1차 이월 항목 |

---

## 파일 체계

```
base/manifest.json               ← 전체 진행 상태 (Single Source of Truth)
base/decisions.md                ← 결정 로그 (append-only, 절대 삭제 금지)
domain/{도메인}.md               ← 도메인 레퍼런스 (테이블/API/상태코드)
req/{모듈}_{id}_{날짜}.md        ← 요구사항
contract/{모듈}_{id}_{날짜}.md   ← 개발 규격
tc/{모듈}_{id}_tc{n}_{날짜}.md   ← 테스트 케이스
progress/current.md              ← 현재 진행 상황
```

---

## req 발동 기준

### 즉시 처리 (req 불필요)
아래를 **모두** 충족: CSS 스타일 단독 변경 / API 없음 / DB 변경 없음 / 비즈니스 로직 변경 없음
단, `progress/current.md`에 한 줄 기록 필수.

### 무조건 발동
API 엔드포인트 신설·변경 또는 DB 스키마 변경이 수반되는 경우.
"급하게", "간단히" 등 표현과 무관하게 req → contract → 구현 순서를 밟는다.

---

## Contract 작성 의무

구현 코드 작성 **전에** contract 먼저 생성. contract 없으면 구현 불가.

### Contract 체크리스트
- [ ] API 엔드포인트 전체 목록 (URL, method, 요청/응답 타입)
- [ ] DB 스키마 변경 (신규 테이블, 컬럼, 인덱스)
- [ ] 역할/권한 조건
- [ ] 비즈니스 규칙 (상태 전이, 유효성 검사 등)
- [ ] 프론트엔드 화면 구성 요소

---

## 백엔드 작업 원칙 (비개발자 운영 환경)

- 기존 레포에서 **같은 패턴의 코드**를 먼저 찾고 그 패턴을 그대로 따른다
- Spring Boot + MyBatis 기반 (kit-backend-admin, kit-backend-api)
- DB 스키마는 별도 개발자가 담당 → contract에 필요한 테이블/컬럼만 명시
- 이해 불가한 코드는 구현하지 않고 **사람에게 보고 후 대기**
- 관련 domain/ 파일 없으면 작업 전 domain/ 파일 먼저 생성

---

## decisions.md 기록 형식

```
## {yyyy-MM-dd HH:mm} — {제목}
- 유형: 🧑 사람 결정 / ✅ 자체 결정 / 🔄 역제안 / 🔍 TC 실행 중 발견
- 내용: {무엇을 결정했는지}
- 사유: {왜 이렇게 결정했는지}
- 영향: {어떤 req/contract에 영향이 있는지}
```

---

## 작업 완료 기준 (Definition of Done)

아래 **모두** 충족해야 "done":
1. contract 파일이 존재하고 manifest.json이 가리키고 있다
2. decisions.md에 완료 기록이 있다
3. progress/current.md가 갱신되어 있다
4. TC가 전체 PASS이고 manifest.json tc 배열에 등록되어 있다

→ **하나라도 빠지면 "done" 불가**

---

## 스킬 참조

글로벌 스킬 (`~/.claude/skills/`) + 로컬 스킬 (`.claude/skills/`) 모두 사용:

| 스킬 | 사용 시점 |
|------|----------|
| `coding-standards` | 코드 작성/리뷰 시 |
| `api-conventions` | API 설계 시 |
| `database-patterns` | DB 스키마/쿼리 시 |
| `component-design` | 프론트엔드 컴포넌트 시 |
| `error-handling` | 에러 처리 시 |
| `security-guide` | 인증/보안 시 |
| `manage-skills` | 세션 종료 후 verify 스킬 관리 시 |
| `verify-implementation` | 구현 검증 시 |
