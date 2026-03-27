# 현재 진행 상황

## 상태: Figma 기반 req/contract 재작성 진행 중 (2026-03-28)

### 마지막 작업
**cls_001 교과관리 + cls_002 강의실관리 req + contract 작성 (2026-03-28 01:30)**
- Figma get_design_context로 각 3개 프레임(목록/등록/수정) 분석 완료
- 기존 BE 코드(CourseController, LectureRoomController) + FE 코드(SubjectPage, LectureRoomPage) 직접 확인
- `req/cls_001_20260328_0100.md` + `contract/cls_001_20260328_0100.md` 작성
- `req/cls_002_20260328_0100.md` + `contract/cls_002_20260328_0100.md` 작성
- manifest.json cls_001/cls_002 업데이트 (req/contract 경로 + history)
- decisions.md 기록 완료
- 두 모듈 모두 1차 구현 완료 상태 — 2차에서는 Figma 대비 UI 정합성 검증 + TC 작성만 필요

**현재 manifest.json 상태 (2026-03-28 기준)**
- **Done**: 5개 (5.5%)
  - adm_001, pay_001, sys_001, portal_001, batch_001
- **Pending**: 38개 (94.5%)
  - req/contract 작성 완료: 4개 (usr_001, usr_002, cls_001, cls_002)
  - 미작성: 34개

**Pending 항목 상세 분포**
- 시스템관리 4개: sys_004~007 (접속업무내역, 푸시알림내역, 푸시전송, 내정보)
- 홈/대시보드 1개: home_001
- 사용자관리 3개: usr_001(완료), usr_002(완료), usr_003
- 학생관리 3개: stu_001~003
- 수업관리 11개: cls_001(완료), cls_002(완료), cls_003~011
- 성적관리 4개: grd_001~004
- 상담/평가 7개: cns_001~007
- 출력물/게시판 2개: doc_001, brd_001
- 등록관리 3개: reg_001~003

### 다음 할 일
1. 남은 34개 항목에 대한 Figma `get_design_context` 기반 req/contract 작성
2. specs_2nd/ 경로 일절 참조 금지 (Figma 원본만 사용)
3. 추천 순서: 기초(home, usr_003, stu_001~003, cls_003) → 연동(cls_004~011) → grd → cns → doc/brd → sys_004~007 → reg
4. 각 항목별로:
   - Figma에서 get_design_context로 화면 정보 수집
   - req/contract 작성
   - manifest.json 업데이트 (req/contract 경로 추가, history 기록)
   - 마지막에 status를 done으로 변경
5. 목표: 2026-04-24 deadline 전에 모든 req/contract 작성 완료
