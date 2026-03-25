# KIT Workspace

KIT 학사관리시스템 2차 개발 작업 허브.
코드는 각 레포에, 작업 상태/문서/규칙은 여기서 관리한다.

---

## 시작 방법

```bash
cd /Users/duki/Documents/WORK/repo/kit-workspace
claude
```

첫 마디:
```
수강생관리 목록 화면 만들어줘
```

Claude Code가 자동으로:
1. CLAUDE.md 읽기 → 규칙 파악
2. base/manifest.json 읽기 → 상태 파악
3. specs_2nd/KO.07.01_수강생관리.md 읽기 → 기획 파악
4. req 작성 → contract 작성 → 구현

세션이 끊겨도:
```
이어서 해줘
```
→ progress/current.md 읽고 자동 복원

---

## 디렉토리 구조

```
kit-workspace/
├── CLAUDE.md                    ← 자동 실행 지시서 (핵심)
├── README.md                    ← 이 파일
├── init-pipeline.sh             ← 초기화 스크립트
├── .claude/
│   ├── agents/                  ← 프로젝트 전용 에이전트
│   │   ├── fullstack-developer.md
│   │   ├── planner.md
│   │   ├── tech-lead.md
│   │   ├── qa-engineer.md
│   │   └── project-manager.md
│   └── skills/
│       ├── registry.md
│       ├── manage-skills/
│       └── verify-implementation/
├── base/
│   ├── manifest.json            ← 전체 진행 상태 (Single Source of Truth)
│   └── decisions.md             ← 결정 로그 (append-only)
├── domain/                      ← 도메인 레퍼런스
│   └── refund.md
├── req/                         ← 요구사항 (작업할 때 생성)
├── contract/                    ← 개발 규격 (작업할 때 생성)
├── tc/                          ← 테스트 케이스 (작업할 때 생성)
└── progress/
    └── current.md               ← 현재 진행 상황
```

---

## 레포 구성

| 역할 | 경로 |
|------|------|
| 관리자 프론트 (2차 메인) | `../kit-frontend-admin` |
| 관리자 API (2차 메인) | `../kit-backend-admin` |
| 학생 포털 프론트 | `../kit-frontend-web` |
| 학생 포털 API | `../kit-backend-api` |
| 배치 스케줄러 | `../kit-backend-batch` |

> kit-workspace 자체에는 코드를 쓰지 않는다. 문서/상태 관리만.

---

## 기획 스펙

- 명세서: `../kit-frontend-admin/docs/specs_2nd/`
- Figma 원본: `https://www.figma.com/design/8frPKJNGKoRXvrD5RJ7xkH/`
