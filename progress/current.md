# 현재 진행 상황

> 마지막 업데이트: 2026-03-25 03:20:50

## 마지막 작업 (이번 세션)

### 세션 작업 내역 반영 및 진행도 재정리

**작업 내용**
- 이번 세션 동안 수행한 모든 작업 내용을 progress/current.md에 반영
- manifest.json 상태 분포 재검증 (done 13, in_progress 25, pending 4, TOTAL 42개)
- BE API 누적 현황 정리 및 확인 (총 106 endpoints, 15 Controllers, 23개 신규 테이블)
- Phase 2A~2D 전체 진행도 요약 및 다음 단계 명시

**세션 누적 작업 내역**
- Phase 2A~2C 전체 BE API 구현 완료 (cls 50 + grd 13 + cns 43 = 106 endpoints)
- Phase 2D 기타 모듈 작업 항목 상세화 및 우선순위 정리
- doc_001, brd_001, sys_004~006, home_001 항목 분류 및 상세화
- manifest.json 기준 현황 재검증: BE 완료(20개) vs 미구현(5개) 항목 명확화

**완료 사항**
- ✓ Phase 2A (수업관리): cls_003~011 BE 완료 (50 endpoints, 9 Controllers, 11 신규 테이블)
- ✓ Phase 2B (성적관리): grd_001~004 BE 완료 (13 endpoints, 2 Controllers, 2 신규 테이블)
- ✓ Phase 2C (상담/평가관리): cns_001~007 BE 완료 (43 endpoints, 4 Controllers, 10 신규 테이블)
- ✓ manifest.json 상태 분포: **done 13 + in_progress 25 + pending 4 = 42개 총 항목**
  - done: 13개 (1차 5개 + 2차 소급 8개)
  - in_progress: 25개 → BE완료 20개 + BE미구현 5개 (doc_001, brd_001, sys_004~005, home_001)
  - pending: 4개 (reg_001~003, sys_006)
- ✓ BE API 누적 현황: **106 endpoints, 15 Controllers**
- ✓ 신규 테이블 누적: **23개 테이블** (cls 11 + grd 2 + cns 10)

**참고사항**
- Phase 2C (상담/평가관리) 3개 에이전트 병렬 구현으로 총 43 endpoints 완성
- Phase 2D 진행: contract 작성 → BE 구현 → FE 연동 순서 예상
- 배포 목표까지 약 30일 남음 (2026-04-24)
- 마지막 커밋: `WIP(progress): home_001 추가 및 총 작업 항목 수 42개로 갱신`

---

### cns_005~007 평가기준/관리/결과 BE API 구현 완료

| 항목 | 엔드포인트 수 | Controller |
|------|:---:|---|
| cns_005 평가기준관리 | 11 | EvalStandardController |
| cns_006 평가관리(행정) | 5 | EvalController |
| cns_007 평가결과 | 2 | EvalController |
| **합계** | **18** | 2개 Controller |

**구현 파일 목록**
- `lesson/eval/controller/EvalStandardController.java` — 11 endpoints
- `lesson/eval/controller/EvalController.java` — 7 endpoints
- `lesson/eval/service/EvalStandardService.java`
- `lesson/eval/service/EvalService.java`
- `lesson/eval/mapper/EvalStandardMapper.java`
- `lesson/eval/mapper/EvalMapper.java`
- `lesson/eval/dto/EvalStandardListRequest.java`
- `lesson/eval/dto/EvalStandardDTO.java`
- `lesson/eval/dto/EvalStandardDetailDTO.java`
- `lesson/eval/dto/EvalStandardListResponse.java`
- `lesson/eval/dto/EvalStandardSaveRequest.java`
- `lesson/eval/dto/EvalItemDTO.java`
- `lesson/eval/dto/EvalItemListResponse.java`
- `lesson/eval/dto/EvalItemSaveRequest.java`
- `lesson/eval/dto/EvalItemAddRequest.java`
- `lesson/eval/dto/EvalAdminListRequest.java`
- `lesson/eval/dto/EvalAdminListDTO.java`
- `lesson/eval/dto/EvalAdminListResponse.java`
- `lesson/eval/dto/EvalStudentListRequest.java`
- `lesson/eval/dto/EvalStudentDTO.java`
- `lesson/eval/dto/EvalStudentListResponse.java`
- `lesson/eval/dto/EvalRecordItemDTO.java`
- `lesson/eval/dto/EvalRecordDetailDTO.java`
- `lesson/eval/dto/EvalConfirmRequest.java`
- `lesson/eval/dto/EvalResultListRequest.java`
- `lesson/eval/dto/EvalResultListDTO.java`
- `lesson/eval/dto/EvalResultListResponse.java`
- `lesson/eval/dto/EvalResultOptionDTO.java`
- `lesson/eval/dto/EvalResultAnswerDTO.java`
- `lesson/eval/dto/EvalResultItemDTO.java`
- `lesson/eval/dto/EvalResultCategoryDTO.java`
- `lesson/eval/dto/EvalResultDetailDTO.java`
- `mapper/lesson/eval/EvalStandardMapper.xml`
- `mapper/lesson/eval/EvalMapper.xml`
- `common/exception/ErrorCode.java` — CNS_007~011 추가

**참고사항**
- 평가결과 상세(getResultDetail): 서비스 레이어에서 카테고리별 그룹핑 처리 (LinkedHashMap으로 순서 유지)
- 서술형 항목 판별: ITEM_TYPE_CD = '184002' → selectAnswerTexts, 그 외 → selectOptionCounts
- cfmYn 집계: tb_eval_record의 CFM_YN MIN() → 전체가 'Y'여야 확정 (MIN('N','Y')='N')
- 강사명: AES_DECRYPT + @Value("${db.encryption.key}") 패턴 (GradeService 동일)
- DBA에 tb_eval_standard, tb_eval_item, tb_eval_standard_item, tb_eval_record, tb_eval_record_item DDL 생성 요청 필요

---

### cns_002~004 상담관리/작성/조회 BE API 구현 완료

| 항목 | 엔드포인트 수 | Controller |
|------|:---:|---|
| cns_002 상담관리(행정) | 7 | CounselController |
| cns_003 상담작성(강사) | 4 | CounselController |
| cns_004 상담정보조회 | 3 | CounselController |
| **합계** | **14** | 1개 통합 Controller |

**구현 파일 목록**
- `lesson/counsel/controller/CounselController.java` — 14 endpoints
- `lesson/counsel/service/CounselService.java`
- `lesson/counsel/mapper/CounselMapper.java`
- `lesson/counsel/dto/CounselAdminStandardListRequest.java`
- `lesson/counsel/dto/CounselAdminStandardDTO.java`
- `lesson/counsel/dto/CounselAdminStandardListResponse.java`
- `lesson/counsel/dto/CounselStudentListRequest.java`
- `lesson/counsel/dto/CounselStudentDTO.java`
- `lesson/counsel/dto/CounselStudentListResponse.java`
- `lesson/counsel/dto/CounselRecordItemDTO.java`
- `lesson/counsel/dto/CounselRecordSaveRequest.java`
- `lesson/counsel/dto/CounselRecordDetailDTO.java`
- `lesson/counsel/dto/CounselConfirmRequest.java`
- `lesson/counsel/dto/CounselInstructorStudentListRequest.java`
- `lesson/counsel/dto/CounselInstructorStudentDTO.java`
- `lesson/counsel/dto/CounselInstructorStudentListResponse.java`
- `lesson/counsel/dto/CounselInfoStudentListRequest.java`
- `lesson/counsel/dto/CounselInfoStudentDTO.java`
- `lesson/counsel/dto/CounselInfoStudentListResponse.java`
- `lesson/counsel/dto/CounselHistoryDTO.java`
- `lesson/counsel/dto/CounselHistoryListResponse.java`
- `mapper/lesson/counsel/CounselMapper.xml`
- `common/exception/ErrorCode.java` — CNS_004, CNS_005, CNS_006 추가

**참고사항**
- insertCounselRecord 후 LAST_INSERT_ID()로 PK 조회 (다중 @Param으로 useGeneratedKeys 대신)
- 강사 권한 검증: counselRecNo → STDNT_NO → tb_instructor_assign.STF_NO 체인 검증
- tb_counsel_standard의 cfmYn은 tb_counsel_record의 CFM_YN 집계 (별도 컬럼 없음)
- DBA에 tb_counsel_record, tb_counsel_record_item DDL 생성 요청 필요

---

### cns_001 상담기준관리 BE API 구현 완료

| 항목 | 엔드포인트 수 | Controller | 신규 테이블 |
|------|:---:|---|---|
| cns_001 상담기준관리 | 11 | CounselStandardController | tb_counsel_standard, tb_counsel_item, tb_counsel_standard_item |

**구현 파일 목록**
- `lesson/counsel/controller/CounselStandardController.java`
- `lesson/counsel/service/CounselStandardService.java`
- `lesson/counsel/mapper/CounselStandardMapper.java`
- `lesson/counsel/dto/CounselStandardDTO.java`
- `lesson/counsel/dto/CounselStandardDetailDTO.java`
- `lesson/counsel/dto/CounselStandardSaveRequest.java`
- `lesson/counsel/dto/CounselStandardListRequest.java`
- `lesson/counsel/dto/CounselStandardListResponse.java`
- `lesson/counsel/dto/CounselItemDTO.java`
- `lesson/counsel/dto/CounselItemSaveRequest.java`
- `lesson/counsel/dto/CounselItemListResponse.java`
- `lesson/counsel/dto/CounselItemAddRequest.java`
- `mapper/lesson/counsel/CounselStandardMapper.xml`
- `common/exception/ErrorCode.java` — CNS_001, CNS_002, CNS_003 추가

**참고사항**
- 상담기준 등록 시 CNSL_STTUS_CD 기본값 '180001'(상담대기) 하드코딩
- tb_counsel_standard_item 매핑 추가 시 중복 항목은 건너뜀 (오류 없이 처리)
- DBA에 tb_counsel_standard, tb_counsel_item, tb_counsel_standard_item DDL 생성 요청 필요

---

### cns 모듈 BE API 구현 시작 (3개 에이전트 병렬 실행)

**상담/평가관리 모듈 전체 BE API 구현 전략**

3개 에이전트가 병렬로 구현 중:

| 에이전트 | 담당 범위 | 예상 엔드포인트 | 신규 테이블 | 상태 |
|----------|----------|:---:|:---:|---|
| Agent 1 | cns_001 상담기준관리 | 11 | 3 (counsel_standard, counsel_item, counsel_standard_item) | 진행 중 |
| Agent 2 | cns_002~004 상담관리/작성/조회 | 14 | 2 (counsel_record, counsel_record_item) | 진행 중 |
| Agent 3 | cns_005~007 평가기준/관리/결과 | 18 | 5 (eval_standard, eval_item, eval_standard_item, eval_record, eval_record_item) | 진행 중 |

**총계**: 43 endpoints, 10개 신규 테이블

---

### grd_002~004 성적처리/성적조회 BE API 구현 완료

| 항목 | 엔드포인트 수 | Controller | 신규 파일 |
|------|:---:|---|---|
| grd_002 성적처리(행정) | 3 | GradeController | GradeController, GradeService, GradeMapper |
| grd_003 성적처리(강사) | 3 | GradeController (통합) | — (공통 사용) |
| grd_004 성적정보조회 | 3 | GradeController (통합) | GradeDetailDTO |

**구현 파일 목록**
- `lesson/grade/controller/GradeController.java` — 9 endpoints
- `lesson/grade/service/GradeService.java`
- `lesson/grade/mapper/GradeMapper.java`
- `lesson/grade/dto/GradeCourseDTO.java`
- `lesson/grade/dto/GradeCourseListRequest.java`
- `lesson/grade/dto/GradeCourseListResponse.java`
- `lesson/grade/dto/GradeScoreListRequest.java`
- `lesson/grade/dto/GradeScoreListResponse.java`
- `lesson/grade/dto/GradeScoreSaveRequest.java`
- `lesson/grade/dto/GradeDetailDTO.java`
- `lesson/grade/dto/GradeDetailRequest.java`
- `mapper/lesson/grade/GradeMapper.xml`
- `common/exception/ErrorCode.java` — GRD_004~007 추가

**참고사항**
- 성적기준 매칭: tb_lecture에 LCTRE_LANG_CD 없으므로 연도+학기+목적+급수 4개 조건만 (GradeStandardMapper.xml 동일 패턴)
- 학생이름: tb_student_information.KOR_NM (암호화 없음)
- 강사명: USER_NM_ENC AES_DECRYPT + @Value("${db.encryption.key}")
- DBA에 tb_student_grade 테이블 DDL 생성 요청 필요

---

### grd_001 성적기준관리 BE API 구현 완료

| 항목 | 엔드포인트 수 | Controller | 신규 테이블 |
|------|:---:|---|---|
| grd_001 성적기준관리 | 4 | GradeStandardController | tb_grade_standard |

**구현 파일 목록**
- `lesson/grade/controller/GradeStandardController.java`
- `lesson/grade/service/GradeStandardService.java`
- `lesson/grade/mapper/GradeStandardMapper.java`
- `lesson/grade/dto/GradeStandardDTO.java`
- `lesson/grade/dto/GradeStandardSaveRequest.java`
- `lesson/grade/dto/GradeStandardListRequest.java`
- `lesson/grade/dto/GradeStandardListResponse.java`
- `mapper/lesson/grade/GradeStandardMapper.xml`
- `common/exception/ErrorCode.java` — GRD_001, GRD_002, GRD_003 추가

**참고사항**
- `countStudentGradeByStandard` 쿼리: tb_lecture에 언어코드 컬럼 없어 연도+학기+목적+급수 조합으로 매칭 (언어 제외)
- DBA에 tb_grade_standard 테이블 DDL 생성 요청 필요

---

### cls 모듈 BE API 전체 완료 (cls_003~011)

| 항목 | 엔드포인트 수 | Controller | 신규 테이블 |
|------|:---:|---|---|
| cls_003 휴강정보관리 | 4 | ClassCancellationController | tb_class_cancel |
| cls_004 강좌관리 | 4 | LectureController | tb_lecture |
| cls_005 수강정보관리 | 7 | EnrollmentController | tb_enrollment_info, tb_enrollment_schedule |
| cls_006 강사배정 | 5 | InstructorAssignController | tb_instructor_assign, tb_grade_manager |
| cls_007 시간표관리 | 4 | TimetableController | (없음 — 조회만) |
| cls_008 수강생배정 | 7 | StudentAssignController | tb_student_enrollment |
| cls_009 출결관리 | 8 | AttendanceController | tb_attendance |
| cls_010 강사비관리 | 8 | InstructorFeeController | tb_instructor_fee_standard, tb_instructor_fee |
| cls_011 강의계획서 | 3 | SyllabusController | tb_syllabus |
| **합계** | **50** | **9개 Controller** | **11개 테이블** |

### DBA 전달 필요 사항
- domain/lesson.md에 11개 테이블 DDL 스크립트 포함
- 상태코드 확정 필요 (tb_code): 수강상태, 출결코드, 강사료기준상태, 지급상태 등

## 현재 진행도 요약

| 상태 | 항목수 | 세부 내용 |
|------|--------|----------|
| **done** | 13 | 1차 5개 (adm, pay, sys_001, portal, batch) + 2차 8개 (usr 3, stu 3, cls 2) |
| **in_progress (BE 완료)** | 20 | cls_003~011 (9) + grd_001~004 (4) + cns_001~007 (7) — BE API 완료, DB+FE 대기 |
| **in_progress (BE 미구현)** | 5 | doc_001 (1) + brd_001 (1) + sys_004~005 (2) + home_001 (1) |
| **pending** | 4 | reg_001~003 (등록관리 이월 3개) + sys_006 (푸시전송 1개) |
| **TOTAL** | **42** | - |

### BE API 누적 현황

| 모듈 | 항목수 | 엔드포인트 | Controller | 신규 테이블 |
|------|:---:|:---:|:---:|:---:|
| cls_003~011 | 9 | 50 | 9 | 11 |
| grd_001~004 | 4 | 13 | 2 | 2 |
| cns_001~007 | 7 | 43 | 4 | 10 |
| **합계** | **20** | **106** | **15** | **23** |

## 현재 상태 분석 (manifest.json 기준 2026-03-25 03:02)

| 상태 | 항목수 | 모듈 |
|------|:---:|---|
| **done** | 13 | adm_001, pay_001, sys_001, portal_001, batch_001 + usr_001~003, stu_001~003, cls_001~002 |
| **in_progress** | 25 | cls_003~011 (9), grd_001~004 (4), cns_001~007 (7), doc_001 (1), brd_001 (1), home_001 (1), sys_004~005 (2) |
| **pending** | 4 | reg_001~003 (등록관리 이월) + sys_006 (푸시전송) |
| **TOTAL** | **42** | - |

**BE API 완료 현황 (in_progress 중)**
- cls_003~011: 50 endpoints, 9 Controllers, 11 신규 테이블 ✓
- grd_001~004: 13 endpoints, 2 Controllers, 2 신규 테이블 ✓
- cns_001~007: 43 endpoints, 4 Controllers, 10 신규 테이블 ✓
- **소계**: 106 endpoints, 15 Controllers, 23 신규 테이블

**미구현 항목**
- doc_001: contract 미작성, BE 미구현 (3 endpoints)
- brd_001: contract 미작성, BE 미구현 (추정 4~5 endpoints)
- sys_004~005: contract 미작성, BE 미구현 (추정 4~6 endpoints)
- home_001: contract 미작성, BE 미구현 (대시보드)

---

## 다음 할 일 (우선순위)

### Phase 2A: 수업관리 (cls) — BE 완료 ✓
- [x] cls_003~011 BE API 전체 구현 완료 (50 endpoints)
- [ ] DB 테이블 생성: 11개 (DBA 요청 필요)
- [ ] FE 페이지 구현 및 BE 연동

### Phase 2B: 성적관리 (grd) — BE 완료 ✓
- [x] grd_001 성적기준관리 BE API 구현 완료 (4 endpoints)
- [x] grd_002~004 성적처리/성적조회 BE API 구현 완료 (9 endpoints)
- [ ] DB 테이블 생성: tb_grade_standard, tb_student_grade (DBA 요청 필요)
- [ ] FE 페이지 구현 및 BE 연동

### Phase 2C: 상담/평가관리 (cns) — BE 완료 ✓
- [x] cns_001 상담기준관리 BE API 구현 완료 (11 endpoints)
- [x] cns_002~004 상담관리/작성/조회 BE API 구현 완료 (14 endpoints)
- [x] cns_005~007 평가기준/관리/결과 BE API 구현 완료 (18 endpoints)
- [ ] DB 테이블 생성: 10개 (상담 5 + 평가 5) (DBA 요청 필요)
- [ ] FE 페이지 구현 및 BE 연동

### Phase 2D: 기타 — 우선 순서
1. **출력물관리(doc_001)**: 3개 화면 (서류신청, 서류발급, 발급이력)
   - [ ] contract 작성 필요
   - [ ] BE API 구현 필요 (예상 3~4 endpoints)

2. **게시판관리(brd_001)**: 2개 화면 (공지사항관리, 공지사항조회)
   - [ ] contract 작성 필요
   - [ ] BE API 구현 필요 (예상 4~5 endpoints)

3. **시스템관리 확장(sys_004~006)**: 로그/푸시 기능
   - sys_004: 접속업무내역 (FE 존재, contract 필요)
   - sys_005: 푸시알림내역 (FE 존재, contract 필요)
   - sys_006: 푸시전송 (pending)
   - [ ] 3개 항목 모두 contract 작성 필요

4. **대시보드(home_001)**: 1개 화면 (관리자 홈)
   - [ ] contract 작성 필요
   - [ ] BE API 구현 필요

## 메모
- **배포 목표**: 2026-04-24 (약 30일 남음)
- **현황**: cls+grd+cns BE 완료 → Phase 2D 기타 모듈 BE 진행 필요
- **전략**: contract → BE 구현 → DBA 테이블 생성 → FE 구현
- **기술 스택**:
  - BE: Spring Boot 3.2 + MyBatis + MariaDB
  - FE: React 19 + TypeScript + TailwindCSS + Radix UI (admin)
