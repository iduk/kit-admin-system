# decisions.md — 결정 로그

> append-only. 삭제하지 않는다.

## 2026-03-26 — 2차 개발 전체 리셋
- 유형: 🧑 사람 결정
- 내용: 2차 개발 항목 전체 리셋. manifest.json 2차 항목 모두 pending으로 초기화, req/contract/tc 파일 삭제, decisions.md 초기화
- 사유: 처음부터 다시 진행하기 위한 리셋. 1차 완료분(adm, pay, sys_001, portal, batch)은 유지
- 영향: 2차 개발 전체 (home, usr, stu, cls, grd, cns, doc, brd, sys_004~006, reg)

## 2026-03-27 — Step 1 완료: 요구사항 추출 (34개 req 파일)
- 유형: ✅ 자체 결정
- 내용: Figma 스펙(specs_2nd/ 45개 파일) 분석 완료. 34개 req 파일 생성, manifest.json에 전체 반영. 모듈별 세분화 — cls 3→11, grd 1→4, cns 1→7, sys에 sys_007(내정보) 추가. reg_001~003은 1차 이월로 req 미작성
- 사유: 초기화 절차 Step 1 (요구사항 추출) 완수
- 영향: manifest.json 전체 갱신 (2차 항목 37개 = req 있음 34 + req 없음 3)

## 2026-03-27 — Step 2 완료: Architecture Overview v1 작성
- 유형: ✅ 자체 결정
- 내용: architecture_overview_20260327_0040.md 작성 완료. ERD 초안(신규 ~30테이블), API 전체 목록(~172개, 신규 ~164), 화면 IA(~151개 화면), 공유 타입/패턴, 모듈 의존성 그래프, 구현 순서 제안 포함
- 사유: 초기화 절차 Step 2 (Architecture 생성) 완수. 기존 백엔드/프론트엔드 레포 구조 분석 반영
- 영향: manifest.json architecture_overview 필드 갱신. 이후 contract 작성의 기준 문서

## 2026-03-27 00:45 — Step 3: cns_001, cns_005 contract 작성
- 유형: ✅ 자체 결정
- 내용: 상담기준관리(cns_001), 평가기준관리(cns_005) contract 작성 완료. 두 모듈은 동일한 3-table 패턴(기준-항목 매핑)을 공유하며 DB prefix만 다름 (counsel_ vs eval_). 각 9개 API, 3개 신규 테이블, 8개 화면(목록+모달체인) 정의. 기존 CourseController/AdmissionStandardController 코드 패턴 분석하여 반영
- 사유: 초기화 절차 Step 3 (Contract 순차 생성) 시작. cns_001, cns_005는 의존성 없는 기초 데이터 모듈이므로 우선 작성
- 영향: manifest.json cns_001, cns_005 contract 필드 갱신

## 2026-03-27 00:45 — Step 3: cls_001, cls_002, cls_003 contract 작성
- 유형: ✅ 자체 결정
- 내용: 교과관리(cls_001), 강의실관리(cls_002), 휴강정보관리(cls_003) contract 작성 완료. cls_001/cls_002는 기존 BE(lesson.course, lesson.lectureroom)/FE(features/course, features/lecture-room) 코드를 참조하여 문서화 — 신규 작업 없음. cls_003은 전체 신규: BE cancellation 패키지(4 API, CRUD), FE features/class-cancel + pages/class/cancelled, 신규 테이블 tb_class_cancel(2개 인덱스)
- 사유: Step 3 (Contract 순차 생성) 계속. 의존성 없는 기초 데이터 모듈(cls_001, cls_002)과 cls_004 의존 모듈(cls_003) 작성
- 영향: manifest.json cls_001/cls_002/cls_003 contract 필드 갱신. cls_003은 cls_004(강좌관리) 구현 후 강좌 선택 드롭다운 작동

## 2026-03-27 00:45 — Step 3: usr_001, stu_002, stu_003 contract 작성
- 유형: ✅ 자체 결정
- 내용: 교직원관리(usr_001), 학적상태변경(stu_002), 학생계정관리(stu_003) contract 작성 완료. (1) usr_001: FE 단독 변경(탭 제거)이나, 현재 StaffDetailPanel.tsx 확인 결과 이미 탭이 제거된 상태 — 코드 변경 불필요, TC 검증만 필요. (2) stu_002: BE(AcademicStatusController, GET+PATCH 2개 API)와 FE(StudentStatusPage + features/academic-status) 모두 구현 완료 상태 — TC 검증만 필요. (3) stu_003: BE(StudentAccountController, GET+PATCH 2개 API) 구현 완료, FE는 StudentAccountPage 스텁만 존재 — features/student-account 전체 신규 구현 필요. architecture 문서와 실제 API URL 불일치 발견: /v1/student-accounts → /v1/students/account (실제 구현 기준으로 contract 작성)
- 사유: Phase A 기초 데이터 모듈 중 독립 작업 가능한 3개 contract 작성
- 영향: manifest.json usr_001/stu_002/stu_003 contract 필드 갱신. stu_003 FE 구현 시 stu_002 패턴(features/academic-status) 참조 권장. architecture_overview의 API URL은 다음 갱신 시 실제 URL로 수정 필요

## 2026-03-27 00:45 — Step 3: brd_001, sys_004, sys_005, sys_006 contract 작성
- 유형: ✅ 자체 결정
- 내용: 게시판관리(brd_001), 접속업무내역(sys_004), 푸시알림내역(sys_005), 푸시전송(sys_006) contract 작성 완료. (1) brd_001: 공지 CRUD 5개 API, 리치텍스트 에디터(Tiptap), 공지 상태 전이(BEFORE/ACTIVE/ENDED — 날짜 기반 조회시점 계산), 파일첨부(multipart), tb_notice+tb_notice_file 2개 테이블, BE board 패키지, FE features/notice. (2) sys_004: 조회+엑셀 2개 API, tb_access_log 1개 테이블, 기본 필터 최근 7일, 최대 90일, BE system.accessLog 패키지, FE features/access-log. (3) sys_005: 조회+엑셀 2개 API, tb_push_history+tb_push_target 2개 테이블(architecture 대비 tb_push_target 추가), 기본 필터 최근 30일, BE push 패키지, FE features/push-history. (4) sys_006: 전송+수신자검색 2개 API, sys_005 테이블 공유(INSERT만), 수신 대상 유형별 로직(ALL/STUDENT/STAFF/INSTRUCTOR/INDIVIDUAL), 예약 발송(PENDING), 실제 FCM 연동은 향후, BE push 패키지 공유(PushSendController 추가), FE push-history feature 확장(PushSendModal)
- 사유: Phase A 기초 데이터 모듈 contract 순차 작성 계속. brd_001/sys_004/sys_005는 의존 없는 독립 모듈, sys_006만 sys_005 의존
- 영향: manifest.json brd_001/sys_004/sys_005/sys_006 contract 필드 갱신. architecture_overview 대비 추가사항: sys_004 엑셀 API 1개, sys_005 엑셀 API 1개 + tb_push_target 테이블, sys_006 수신자 검색 API 1개 — 다음 architecture 갱신 시 반영 필요

## 2026-03-27 01:00 — Step 3: stu_001 contract 소급 작성
- 유형: ✅ 자체 결정
- 내용: 수강생관리(stu_001) contract 소급 작성 완료. 프로젝트 최대 단일 모듈(8탭 상세패널). BE(StudentController 30개 엔드포인트, StudentService, 42개 DTO, StudentMapper.xml 42개 SQL) + FE(pages/student/list 11파일, features/student 16모듈 — api/model/ui) 모두 1차에서 구현 완료 상태. DB 테이블 11개(tb_student 마스터 + 10개 하위 테이블) 모두 기존. 암호화 컬럼 5개(여권번호, 연락처, 배우자연락처, 가족성명/연락처, 예금주연락처). architecture_overview 대비 불일치 발견: Base URL `/v1/student` → 실제 `/v1/students`, PK가 stdntNo가 아닌 stdntSeq, 보험은 req에서 조회만이나 실제 CRUD 전체 구현. 미구현 2건: 수강정보 탭(cls_008 의존), 엑셀 내보내기.
- 사유: Step 3 (Contract 순차 생성) 계속. stu_001은 독립 모듈이며 Phase B 핵심. 기존 코드 분석 기반 소급 작성
- 영향: manifest.json stu_001 contract 필드 갱신. architecture_overview의 stu API URL/수/PK 명칭 — 다음 갱신 시 반영 필요

## 2026-03-27 01:30 — Step 3 (Phase C+D) 완료: 나머지 15개 contract 작성
- 유형: ✅ 자체 결정
- 내용: Phase B~D 전체 contract 작성 완료. cls_004~011(8개), grd_001~004(4개), cns_002~004+006~007(5개), usr_002(1개), doc_001(1개) — 총 19개. Phase A 12개 포함 전체 32/34 contract 완료. 미작성: home_001(대시보드), sys_007(내정보) — 사용자 지시로 맨 마지막 진행
- 사유: Step 3 완수 (home_001, sys_007 제외)
- 영향: manifest.json 전체 contract 필드 갱신 완료. Step 4 (구현) 진행 가능

## 2026-03-27 01:30 — 사용자 결정: home_001, sys_007 맨 마지막 진행
- 유형: 🧑 사람 결정
- 내용: 내정보(sys_007)와 대시보드(home_001)는 맨 마지막에 작업
- 사유: 사용자 지시
- 영향: 해당 2개 모듈의 contract/구현은 다른 모듈 완료 후 진행

## 2026-03-27 10:00 — Step 4 시작: TC 작성 4건 + stu_003 FE 구현
- 유형: ✅ 자체 결정
- 내용: DBA 대기 중 진행 가능한 작업 수행. (1) TC 작성: cls_001(11건), cls_002(10건), usr_001(7건), stu_002(12건), stu_003(12건) — 총 52개 TC. (2) stu_003 FE 구현: features/student-account 전체 신규 생성 (api/model/ui + index.ts), StudentAccountPage.tsx 스텁→전체 구현, queryKeys에 studentAccount 추가. 목록조회+필터+체크박스선택+비밀번호일괄초기화+ConfirmDialog+권한연동 포함
- 사유: DBA 스키마 대기 중 선행 가능한 TC 작성 및 기존 API 기반 FE 구현
- 영향: manifest.json cls_001/cls_002/usr_001/stu_002 tc 배열 갱신, stu_003 status in_progress + tc 배열 갱신

## 2026-03-27 21:00 — Contract 전체 리셋 (Figma 원본 기반 재작성)
- 유형: 🧑 사람 결정
- 내용: contract/ 디렉토리 32개 파일 전체 삭제. manifest.json에서 2차 항목 contract 경로 null 초기화, TC 배열 클리어, stu_003 status → pending. 원인: Step 1(요구사항 추출) 시 Figma Description 노드를 직접 읽지 않고 추측("예상")으로 specs_2nd 작성 → contract가 Figma 원본과 불일치 (stu_003에서 14건 차이 발견). BE API 응답 기반으로 보완하며 추가 왜곡 발생
- 사유: Figma가 Single Source of Truth인데 직접 읽는 절차 누락. 전체 contract를 Figma Description 직접 추출 기반으로 재작성 필요
- 영향: 2차 전체 32개 contract 리셋. TC 5개(52건) 무효화. stu_003 FE 구현은 유지하되 contract 재작성 후 diff 기반 수정 예정

## 2026-03-28 00:40 — 2차 전체 리셋: req + contract 전량 삭제 (specs_2nd 오염)
- 유형: 🧑 사람 결정
- 내용: 2차 개발 req 34개 + contract 24개 전량 삭제. manifest.json에서 모든 2차 항목의 req/contract → null 초기화. `spec_source` 필드 제거, `figma_source` 필드로 교체
- 사유: req 파일이 specs_2nd/ (FE 이전 버전 스펙) 기반으로 작성됨. contract도 이 req와 specs_2nd를 참조하여 오염. Figma 화면설계서가 Single Source of Truth이므로 specs_2nd 경로는 일절 참조 불가. screen-design-output 스킬 호출 시에도 specs_2nd 경로가 인자로 전달되어 오염 확산
- 영향: 2차 전체 모듈 (home, usr, stu, cls, grd, cns, doc, brd, sys_004~007) 백지 상태. Figma get_design_context만으로 req/contract 재작성 필요

## 2026-03-28 01:00 — usr_002 강사관리 req + contract 작성
- 유형: ✅ 자체 결정
- 내용: 강사관리(usr_002) req + contract 작성 완료. Figma get_design_context로 13개 프레임(목록, 등록, 상태변경, 상세, 기본정보 읽기/수정, 자격증학력경력 탭+3개 모달, 은행정보 읽기/수정, 수업정보) 분석. 전체 신규 구현: 21개 API, 13개 화면, 5개 DB 테이블(tb_instructor, tb_instructor_cert, tb_instructor_edu, tb_instructor_career, tb_instructor_bank). BE instructor 패키지(6 Controller), FE features/instructor + pages/user/instructor. 교직원관리(usr_001)와 유사 구조에 자격증/학력/경력 탭, 은행정보 탭, 수업정보 탭 추가
- 사유: Figma 원본 기반 req/contract 재작성 작업 (usr_001에 이어 두 번째)
- 영향: manifest.json usr_002 req/contract 필드 갱신, history 추가

## 2026-03-28 01:30 — cls_001 교과관리 + cls_002 강의실관리 req + contract 작성
- 유형: ✅ 자체 결정
- 내용: 교과관리(cls_001), 강의실관리(cls_002) req + contract 작성 완료. Figma get_design_context로 각 3개 프레임(목록, 등록, 수정) 분석 + 기존 BE 코드(CourseController 4 API, LectureRoomController 4 API) 및 FE 코드(SubjectPage, LectureRoomPage) 직접 확인하여 소급 문서화. 두 모듈 모두 1차에서 구현 완료 상태이며 신규 작업 없음. cls_001: tb_course(교과상태 155001/155002), 4개 API(GET/POST/PUT/PATCH), 3화면(목록+등록모달+수정모달). cls_002: tb_lecture_room(강의실구분 159001~159005, 강의실상태 163001/163002), 4개 API(GET/POST/PUT/PATCH), 3화면(목록+등록모달+수정모달). 2차 작업 범위는 Figma 대비 UI 정합성 검증 + TC 작성
- 사유: Figma 원본 + BE 코드 분석 기반 req/contract 재작성 작업 계속
- 영향: manifest.json cls_001/cls_002 req/contract 필드 갱신, history 추가
