# decisions.md — 결정 로그

> append-only. 삭제하지 않는다.

## 2026-03-25 23:00 — Phase 2D 기타 모듈 BE API 전체 구현 완료
- 유형: ✅ 자체 결정
- 내용: doc_001(11ep) + brd_001(7ep) + sys_004(1ep) + sys_005(1ep) + home_001(3ep) = 23 endpoints 구현 완료
- 사유: Phase 2C 완료 후 남은 BE 미구현 모듈 일괄 처리
- 영향: doc_001, brd_001, sys_004, sys_005, home_001
- 구현물:
  - PrintController (11 endpoints) — 기존 tb_document_request 활용
  - NoticeController (7 endpoints) — tb_notice, tb_notice_file 신규
  - AccessLogController (1 endpoint) — tb_access_log 신규
  - PushHistoryController (1 endpoint) — tb_push_history 신규
  - DashboardController (3 endpoints) — 기존 테이블 집계, 신규 테이블 없음
  - ErrorCode: DOC_001~003, BRD_001~002 추가
- 기술 결정:
  - 출력물관리: 기존 DocumentPrintMapper/tb_document_request 패턴 위에 새 Controller/Service 구축
  - 공지상태: NTC_BGN/END_DTTM 기반 CASE WHEN 동적 계산 (DB 코드값은 참고용)
  - 대시보드 공지: tb_notice 미존재 시 try-catch로 빈 배열 반환
  - 대시보드 학기 자동 판정: 월 기반 (3~5봄, 6~8여름, 9~11가을, 12~2겨울)
- 결과: **2차 개발 BE API 전체 완료** (총 129 endpoints, 20개 Controller)

## 2026-03-25 22:00 — cns_005~007 평가기준/관리/결과 BE API 구현 완료
- 유형: ✅ 자체 결정
- 내용: EvalStandardController (11 endpoints) + EvalController (7 endpoints), EvalStandardService, EvalService, EvalStandardMapper, EvalMapper + XML 2개 + DTO 26개 파일 구현 완료
- 사유: contract cns_005~007 기반, GradeController/CounselController 동일 패턴 적용
- 영향: cns_005, cns_006, cns_007 / ErrorCode CNS_007~011 추가
- 기술 결정:
  - 평가결과 집계(getResultDetail): Java 서비스 레이어에서 카테고리 그룹핑 처리 (LinkedHashMap 순서 유지)
  - 서술형/선택형 분기: ITEM_TYPE_CD = '184002' → selectAnswerTexts, 그 외 → selectOptionCounts
  - cfmYn 집계: MIN(CFM_YN) 서브쿼리 — 전체가 'Y'여야 확정 표시 (COALESCE 기본값 'N')
  - 강사명 복호화: @Value("${db.encryption.key}") + AES_DECRYPT 패턴 (GradeService/CounselService 동일)
  - EvalService에서 EvalStandardMapper도 의존 (standardInfo 구성 위해)

## 2026-03-25 21:00 — cns_002~004 상담관리/작성/조회 BE API 구현 완료
- 유형: ✅ 자체 결정
- 내용: CounselController (14 endpoints), CounselService, CounselMapper, CounselMapper.xml + DTO 21개 파일 구현 완료
- 사유: contract cns_002~004 기반으로 행정/강사/조회 3개 모듈을 단일 CounselController에 통합 (GradeController 패턴 동일 적용)
- 영향: cns_002, cns_003, cns_004 / ErrorCode CNS_004~006 추가
- 기술 결정:
  - insertCounselRecord 후 LAST_INSERT_ID()로 PK 조회 (다중 @Param 환경에서 useGeneratedKeys keyProperty 미적용)
  - tb_counsel_standard의 cfmYn은 tb_counsel_record.CFM_YN 서브쿼리 집계 (기준 테이블에 별도 컬럼 없음)
  - 강사 권한 검증: counselRecNo → STDNT_NO → tb_instructor_assign.STF_NO 체인

## 2026-03-24 — kit-workspace 초기 세팅
- 유형: ✅ 자체 결정
- 내용: kit-workspace 구조 생성 (Project 환경 기반)
- 사유: 5개 레포 통합 관리, 2차 개발 작업 상태 추적
- 영향: 전체 프로젝트

## 2026-03-25 09:00 — 기존 코드베이스 소급 문서화
- 유형: 🧑 사람 결정
- 내용: 5개 레포 전체 분석 후 기존 구현 기능을 소급하여 req/contract/manifest 작성
- 사유: CLAUDE.md 파일 체계에 맞게 기존 기능 추적 체계 구축
- 영향: 전체 프로젝트

### 소급 결과 요약

**1차 완료 (done) — 5개 모듈**
| 모듈 | 항목수 | 화면수 | 설명 |
|------|--------|--------|------|
| adm | 1 | 6 | 입학관리 전체 |
| pay | 1 | 8 | 등록/납부관리 전체 |
| sys | 1 | 3 | 시스템관리 기본 (권한) |
| portal | 1 | 3 라우트 | 학생포털 전체 (FE-web + BE-api) |
| batch | 1 | 4 잡 | 배치처리 전체 |

**2차 완료 (done) — 3개 모듈, 8개 항목**
| 모듈 | 항목 | 설명 |
|------|------|------|
| usr | usr_001~003 | 교직원/강사/계정관리 (FE+BE 완료) |
| stu | stu_001~003 | 수강생관리/학적상태변경/학생계정관리 (FE+BE 완료) |
| cls | cls_001~002 | 교과관리/강의실관리 (FE+BE 완료) |

**2차 진행중 (in_progress) — 7개 모듈, 20개 항목**
- cls_003~011: 수업관리 나머지 16개 화면 (FE 존재, BE 미구현)
- grd_001~004: 성적관리 4개 화면
- cns_001~007: 상담/평가관리 7개 화면
- doc_001: 출력물관리 3개 화면
- brd_001: 게시판관리 2개 화면
- sys_004~005: 접속업무내역, 푸시알림내역
- home_001: 대시보드

**대기 (pending) — 4개 항목**
- reg_001~003: 등록관리 이월 (1차 이월)
- sys_006: 푸시전송

## 2026-03-25 10:00 — 수업관리 BE API 구현 시작 (cls_003, cls_004)
- 유형: ✅ 자체 결정
- 내용: 기획 우선순위에 따라 휴강정보관리(cls_003) + 강좌관리(cls_004) BE API 구현
- 사유: 교과/강의실(done) 다음 선행 항목, 이후 수강정보/강사배정/시간표 등의 전제조건
- 영향: cls 모듈 전체
- 구현물:
  - ClassCancellationController/Service/Mapper/DTO (4개 엔드포인트)
  - LectureController/Service/Mapper/DTO (4개 엔드포인트)
  - ErrorCode에 CLASS_CANCEL_NOT_FOUND, LECTURE_NOT_FOUND 추가
- 잔여 작업: DB 테이블 생성(tb_class_cancel, tb_lecture), FE 연동, 상태코드 확정

## 2026-03-25 11:00 — 수강정보관리(cls_005) + 강사배정(cls_006) BE API 구현
- 유형: ✅ 자체 결정
- 내용: 의존성 순서에 따라 수강정보관리 + 강사배정 BE API 구현
- 사유: 강좌(cls_004) 다음 선행 항목, 시간표/수강생배정/출결 등의 전제조건
- 영향: cls 모듈 전체
- 구현물:
  - EnrollmentController/Service/Mapper/DTO (7개 엔드포인트: CRUD+강의실배정+시간표저장+충돌검사)
  - InstructorAssignController/Service/Mapper/DTO (5개 엔드포인트: 목록+강사배정+시수수정+급주임+강사검색)
  - ErrorCode에 ENROLLMENT_NOT_FOUND, ENROLLMENT_SCHEDULE_CONFLICT, INSTRUCTOR_ASSIGN_NOT_FOUND, INSTRUCTOR_ASSIGN_MAX_EXCEEDED 추가
  - domain/lesson.md에 4개 신규 테이블 DDL 추가 (tb_enrollment_info, tb_enrollment_schedule, tb_instructor_assign, tb_grade_manager)
- 잔여 작업: DB 테이블 생성(4개), FE 연동, 상태코드 확정(수강상태 170001/170002)

## 2026-03-25 11:30 — 시간표관리(cls_007) + 수강생배정(cls_008) BE API 구현
- 유형: ✅ 자체 결정
- 내용: cls_007 시간표관리(4개 화면 조회API) + cls_008 수강생배정+강좌별수강생(7 endpoints) 구현
- 사유: cls_005/006 완료 후 의존성 순서대로 진행
- 영향: cls 모듈
- 구현물:
  - TimetableController (4 GET endpoints: weekly+calendar+by-instructor+print)
  - StudentAssignController (7 endpoints: 배정현황+배정수강생+배정저장+미배정검색+강좌별목록+분반상세+분반변경)
  - ErrorCode에 STUDENT_ASSIGN_NOT_FOUND, STUDENT_ASSIGN_DUPLICATE, STUDENT_ASSIGN_DIFFERENT_LECTURE 추가
- 잔여: DB 테이블 생성(tb_student_enrollment)

## 2026-03-25 12:00 — 출결관리(cls_009) + 강사비관리(cls_010) + 강의계획서(cls_011) BE API 구현
- 유형: ✅ 자체 결정
- 내용: cls 모듈 나머지 3개 항목 BE API 일괄 구현
- 사유: cls 모듈 BE 전체 완료 목표
- 영향: cls 모듈 BE 완료
- 구현물:
  - AttendanceController (8 endpoints: 목록+입력+저장+제출+회수+확정+확정취소+출력)
  - InstructorFeeController (8 endpoints: 기준CRUD+상태변경 + 지급목록+상태변경+편집)
  - SyllabusController (3 endpoints: 목록+업로드+다운로드)
  - ErrorCode 추가: ATTENDANCE_NOT_FOUND, ATTENDANCE_ALREADY_CONFIRMED, FEE_STANDARD_NOT_FOUND, INSTRUCTOR_FEE_NOT_FOUND, SYLLABUS_NOT_FOUND
  - domain/lesson.md에 4개 테이블 DDL 추가 (tb_attendance, tb_instructor_fee_standard, tb_instructor_fee, tb_syllabus)
- 결과: **cls 모듈 BE API 전체 완료** (cls_003~011, 총 9개 항목, 51개 엔드포인트)

## 2026-03-25 15:00 — grd_001 성적기준관리 BE API 구현 완료
- 유형: ✅ 자체 결정
- 내용: GradeStandardController 등 8개 파일 + ErrorCode 3개 항목 추가
- 사유: contract/grd_001_20260325_1300.md 기반 CRUD 4 endpoints 구현
- 영향: grd_001 — contract 연결 완료, DB 생성 및 FE 연동 대기
- 자체 결정 사항:
  - countStudentGradeByStandard 쿼리에서 언어코드(LCTRE_LANG_CD) 조건 제외: tb_lecture 테이블에 해당 컬럼 없음. 연도+학기+목적+급수 조합으로 매칭 (domain/grade.md 의도와 차이 있음 — 추후 tb_lecture에 언어코드 컬럼 추가 여부 DBA 확인 필요)

## 2026-03-25 13:00 — grd_002~004 성적처리/성적조회 BE API 구현 완료
- 유형: ✅ 자체 결정
- 내용: GradeController + GradeService + GradeMapper 신규 생성, ErrorCode GRD_004~007 추가
- 사유: contract/grd_002~004_20260325_1300.md 기반 9 endpoints 구현
- 영향: grd 모듈 BE API 전체 완료
- 구현물:
  - GradeController (9 endpoints): admin 3 + instructor 3 + list 3
  - GradeService: 행정/강사/조회 분리 메서드, totalScore 자동 계산, passYn 자동 판정
  - GradeMapper.xml: 강좌 목록/성적 목록/성적 저장/상세 조회 쿼리
  - DTO 8개: GradeCourseDTO, StudentGradeDTO, GradeDetailDTO 등
- 자체 결정 사항:
  - 성적기준 매칭에서 언어코드 제외 (tb_lecture에 LCTRE_LANG_CD 없음, grd_001과 동일)
  - 학생 이름: tb_student_information.KOR_NM 사용 (StudentAssignMapper 패턴)
  - 강사명: AES_DECRYPT 패턴 적용 (InstructorAssignMapper 패턴)
- 결과: **grd 모듈 BE API 전체 완료** (grd_001~004, 총 4개 항목, 13개 엔드포인트)
