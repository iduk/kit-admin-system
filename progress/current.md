# 현재 진행 상황

> 마지막 업데이트: 2026-03-26 (세션 6a247bed — 프로젝트 상태 종합 정리)

## 마지막 작업 (이번 세션)

### 프로젝트 현황 종합 정리 및 검증 (6a247bed)

**주요 작업 내용**
- **세션 목표**: 현재까지의 작업 내용을 정리하고 다음 단계 명시
- **Phase 2 BE API 개발 현황 최종 정리**:
  - ✓ 129개 endpoints 구현 완료 (20 Controllers)
  - ✓ 모든 spec → contract → implementation 완료
  - 27개 신규 테이블 DDL 생성 대기 (DBA 협력 필요)
- **manifest.json 상태 분포 최종 확정**:
  - **done**: 13개 항목 ✓
  - **in_progress**: 25개 항목 (BE API 완료, FE-BE 통합 대기)
  - **pending**: 4개 항목 (reg_001~003, sys_006)
- **문서 및 기록**:
  - progress/current.md 이번 세션 기록 추가
  - 마지막 어시스턴트 메시지: 현재 프로젝트 현황 및 다음 단계 제시

**세션 결과**
- ✓ Phase 2 BE 개발 현황 종합 검증 완료
- ✓ DBA 블로킹 이슈 식별 및 우선순위 명시
- ✓ 배포 목표까지 약 29일 남음 (2026-04-24)

---

## 마지막 작업 (이전 세션)

### 진행 현황 문서 상태 분포표 및 최종 요약 갱신 (f41f7554)

**주요 작업 내용**
- **Commit Message Generator 세션 (Stop Hook)**
  - 세션 ID: f41f7554-3f42-4106-a214-76a688cc4b0e
  - 트랜스크립트 분석: progress/current.md 차분 분석 및 커밋 메시지 생성
  - 마지막 어시스턴트 메시지: `WIP(progress): 진행 현황 문서 상태 분포표 및 최종 요약 갱신`
  - 작업 내용: manifest.json 상태 분포 테이블 추가 및 최종 요약 섹션 신규 작성

- **manifest.json 상태 분포 최종 확정** (2026-03-25)
  - **done**: 13개 항목 ✓
    - 1차 배포 5개: adm_001, pay_001, sys_001, portal_001, batch_001
    - 2차 완료 8개: usr_001~003, stu_001~003, cls_001~002
  - **in_progress**: 25개 항목 (BE API 129 endpoints 구현 완료 ✓)
    - **✓ Phase 2A (cls_003~011)**: 50 endpoints, 9 Controllers (신규 TB: 11개)
    - **✓ Phase 2B (grd_001~004)**: 13 endpoints, 2 Controllers (신규 TB: 2개)
    - **✓ Phase 2C (cns_001~007)**: 43 endpoints, 4 Controllers (신규 TB: 10개)
    - **✓ Phase 2D 부분 (doc_001)**: 11 endpoints, 1 Controller (기존 TB 활용)
    - **✓ Phase 2D 부분 (brd_001)**: 7 endpoints, 1 Controller (신규 TB: 2개)
    - **✓ Phase 2D 부분 (sys_004~005)**: 2 endpoints, 2 Controllers (신규 TB: 2개)
    - **✓ Phase 2D 부분 (home_001)**: 3 endpoints, 1 Controller (신규 TB 없음)
  - **pending**: 4개 항목 (reg_001~003, sys_006)
  - **총계**: 42개 항목

**manifest.json 상태 분포 최종 확정 (2026-03-25)**

| 상태 | 항목수 | 상세 |
|------|:---:|---|
| **done** | 13 | 1차 배포 5개 (adm, pay, sys_001, portal, batch) + 2차 완료 8개 (usr 3, stu 3, cls 1~2) |
| **in_progress** | 25 | **BE API 129 endpoints 구현 완료 ✓** (20 Controllers, 27개 신규 테이블 대기 중) |
| **pending** | 4 | reg_001~003 (등록관리 이월 3개) + sys_006 (푸시전송 1개) |
| **TOTAL** | **42** | — |

**현재 상태 분포 (42개 항목) — manifest.json 기준 (2026-03-25 확정)**

| 상태 | 항목수 | 세부 내용 |
|------|--------|----------|
| **done** | 13 | 1차 배포 5개 (adm, pay, sys_001, portal, batch) + 2차 완료 8개 (usr_001~003, stu_001~003, cls_001~002) |
| **in_progress** | 25 | **BE API 129 endpoints 구현 완료 ✓**: cls_003~011 (9 모듈, 50 endpoints), grd_001~004 (4 모듈, 13 endpoints), cns_001~007 (7 모듈, 43 endpoints), doc_001 (11 endpoints), brd_001 (7 endpoints), sys_004~005 (2 endpoints), home_001 (3 endpoints) |
| **pending** | 4 | reg_001~003 (등록관리 이월 3개), sys_006 (푸시전송 1개) |
| **TOTAL** | **42** | — |

**BE API 누적 현황 (in_progress 25개 항목)**
- **엔드포인트**: 129개 (클래스/메서드 기준)
- **Controllers**: 20개
- **신규 테이블**: 27개 (DBA 생성 대기)
- **기존 테이블**: 기존 활용 또는 집계만 처리

**BE API 전체 누적 현황**
- **✓ Phase 2 BE 구현 100% 완료**
  - 129 endpoints, 20 Controllers, 27개 신규 테이블
  - 모든 specification → contract → implementation 완료

**구현 엔드포인트 (11개)**
| # | Method | URL | 설명 |
|---|--------|-----|------|
| 1 | GET | /v1/print/request/student/list | 수강생 신청 목록 |
| 2 | POST | /v1/print/request/student | 수강생 신청 등록 |
| 3 | GET | /v1/print/request/instructor/list | 강사 신청 목록 |
| 4 | POST | /v1/print/request/instructor | 강사 신청 등록 |
| 5 | GET | /v1/print/issue/student/list | 수강생 발급 목록 |
| 6 | PUT | /v1/print/issue/{docReqstNo} | 발급 처리 (승인/반려) |
| 7 | GET | /v1/print/issue/instructor/list | 강사 발급 목록 |
| 8 | GET | /v1/print/history/list | 발급내역 목록 |
| 9 | GET | /v1/print/history/{docReqstNo} | 발급내역 상세 |
| 10 | PUT | /v1/print/history/{docReqstNo}/accept | 접수확인 처리 |
| 11 | GET | /v1/print/template/{docSeCd}/{docReqstNo} | 출력 템플릿 데이터 |

**참고사항**
- 기존 테이블 활용 (tb_document_request, tb_staff_document) — 신규 테이블 없음
- 발급처리(DOC_STTUS_002/004) 시 PRT_DE = CURRENT_DATE 자동 설정
- 반려(DOC_STTUS_003) 시 rejectReason 필수 검증
- 강사명 AES_DECRYPT(UNHEX(USER_NM_ENC), #{encryptionKey}) 패턴 적용
- FE 연동 대기

## 다음 할 일

**현재 상태 (2026-03-26 기준 — 세션 c1e0d129 완료)**
- **BE API 개발**: ✓ 100% 완료 (129 endpoints, 20 Controllers 구현됨)
- **DBA 테이블**: ⚠️ 생성 대기 중 (27개 신규 테이블 DDL 생성 필요)
- **FE-BE 통합**: ⏳ 미시작 (DBA 테이블 생성 후 진행 예정)
- **Pending 항목**: ⏳ 4개 (reg_001~003, sys_006) 준비 중
- **문서 정리**: ✓ 완료 (CLAUDE.md/README.md 재구조화, 레거시 req 파일 정리)

**manifest.json 현재 상태 분포 (2026-03-26 확정)**

| 상태 | 항목수 | 세부 내용 | 진행률 |
|------|:---:|----------|:---:|
| **done** | 13 | 1차 배포 5개 (adm, pay, sys_001, portal, batch) + 2차 완료 8개 (usr_001~003, stu_001~003, cls_001~002) | ✓ 100% |
| **in_progress** | 25 | **BE API 129 endpoints 완료 ✓** (20 Controllers) — DBA 테이블 생성 대기 중 (27개) | ⚠️ 90% |
| **pending** | 4 | reg_001~003 (등록관리 이월 3개) + sys_006 (푸시전송 1개) | ⏳ 대기 |
| **TOTAL** | **42** | — | — |

### 1단계: DBA 테이블 생성 (긴급 - 우선순위 최상) ⚠️

**상태: 블로킹 - DDL 스크립트 배포 대기 (진행 없음)**

27개 신규 테이블 DDL 생성 및 배포 필요 (domain/lesson.md 참고)
- **현재 상태**: BE API 구현 완료 (129 endpoints) → DBA 테이블 생성 대기 중
- **블로킹 원인**: FE-BE 통합 테스트가 신규 테이블 생성에 의존
- **예상 완료 시간**: DBA 팀 협력 시 당일 완료 가능

| 모듈 | 테이블 수 | 테이블 목록 |
|------|:---:|---|
| **cls_003~011** | 11 | class_cancel, lecture, enrollment_info, enrollment_schedule, instructor_assign, grade_manager, student_enrollment, attendance, instructor_fee_standard, instructor_fee, syllabus |
| **grd_001~004** | 2 | grade_standard, student_grade |
| **cns_001~007** | 10 | counsel_standard, counsel_item, counsel_standard_item, counsel_record, counsel_record_item, eval_standard, eval_item, eval_standard_item, eval_record, eval_record_item |
| **brd_001** | 2 | notice, notice_file |
| **sys_004~005** | 2 | access_log, push_history |
| **doc_001** | 0 | (기존 테이블 활용) |
| **home_001** | 0 | (신규 테이블 없음) |
| **합계** | **27** | — |

### 2단계: FE 페이지 BE 연동 (DBA 완료 후)
25개 in_progress 항목 FE-BE 통합 테스트

| 모듈 | 항목수 | 엔드포인트 | 설명 |
|------|:---:|:---:|---|
| **cls_003~011** | 9 | 50 | 수업관리 9개 모듈 FE 페이지 ↔ BE API 연동 |
| **grd_001~004** | 4 | 13 | 성적관리 4개 모듈 FE 페이지 ↔ BE API 연동 |
| **cns_001~007** | 7 | 43 | 상담/평가관리 7개 모듈 FE 페이지 ↔ BE API 연동 |
| **doc_001** | 1 | 11 | 문서 발급 관리 FE ↔ BE 연동 |
| **brd_001** | 1 | 7 | 공지사항 관리 FE ↔ BE 연동 |
| **sys_004~005** | 2 | 2 | 시스템 관리 FE ↔ BE 연동 |
| **home_001** | 1 | 3 | 홈 화면 FE ↔ BE 연동 |
| **합계** | **25** | **129** | — |

### 3단계: Pending 항목 처리 (2차 이월)
- **reg_001~003**: 등록관리 3개 항목 (1차 미완료, 요구사항 재검토 필요)
- **sys_006**: 푸시전송 (기획 → 구현 단계)

---

### Phase 2A~2D 누적 진행 상황 최종 검증 및 확인

**작업 내용**
- 트랜스크립트 기반 세션 작업 내용 검증 및 정리
- manifest.json 상태 분포 최종 확인 및 검증
- Phase 2A~2C BE 완료 상태 누적 현황 재확인
- Phase 2D 미구현 항목 분류 및 다음 단계 명시

**세션 누적 검증 사항**
- Phase 2A~2C BE API 구현 완료 최종 확인: 106 endpoints, 15 Controllers
- manifest.json 상태 분포 재검증:
  - **done**: 13개 항목 (1차 5개: adm, pay, sys_001, portal, batch + 2차 8개: usr 3, stu 3, cls 1~2)
  - **in_progress**: 25개 항목
    - BE 완료 20개: cls_003~011 (9), grd_001~004 (4), cns_001~007 (7)
    - BE 미구현 5개: doc_001 (1), brd_001 (1), sys_004~005 (2), home_001 (1)
  - **pending**: 4개 항목 (reg_001~003 3개 + sys_006 1개)

**완료 사항**
- ✓ Phase 2A (수업관리): cls_003~011 BE 완료 (50 endpoints, 9 Controllers, 11 신규 테이블)
- ✓ Phase 2B (성적관리): grd_001~004 BE 완료 (13 endpoints, 2 Controllers, 2 신규 테이블)
- ✓ Phase 2C (상담/평가관리): cns_001~007 BE 완료 (43 endpoints, 4 Controllers, 10 신규 테이블)
- ✓ BE API 누적 현황: **106 endpoints, 15 Controllers, 23 신규 테이블**
- ✓ manifest.json 상태 분포: **done 13 + in_progress 25 + pending 4 = 42개 총 항목**

**참고사항**
- Phase 2C (상담/평가관리) 3개 에이전트 병렬 구현으로 43 endpoints 완성
- Phase 2D 진행 계획: contract 작성 → BE 구현 → DBA 테이블 생성 → FE 연동
- 배포 목표까지 약 30일 남음 (2026-04-24)
- 마지막 커밋: `WIP(progress): 세션 완료 및 Phase 2A~2D 누적 진행 상황 정리`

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

## 현재 진행도 요약 (2026-03-25)

| 상태 | 항목수 | 세부 내용 |
|------|--------|----------|
| **done** | 13 | 1차 5개 (adm, pay, sys_001, portal, batch) + 2차 8개 (usr_001~003, stu_001~003, cls_001, cls_002) |
| **in_progress (BE 작업 중/완료)** | 25 | cls_003~011 (9) + grd_001~004 (4) + cns_001~007 (7) + doc_001 (1) + brd_001 (1) + sys_004~005 (2) + home_001 (1) |
| **pending** | 4 | reg_001~003 (등록관리 이월 3개) + sys_006 (푸시전송 1개) |
| **TOTAL** | **42** | - |

### BE API 누적 현황 (2차 개발 전체)

| 모듈 | 항목수 | 엔드포인트 | Controller | 신규 테이블 |
|------|:---:|:---:|:---:|:---:|
| cls_003~011 | 9 | 50 | 9 | 11 |
| grd_001~004 | 4 | 13 | 2 | 2 |
| cns_001~007 | 7 | 43 | 4 | 10 |
| doc_001 | 1 | 11 | 1 | 0 (기존 활용) |
| brd_001 | 1 | 7 | 1 | 2 |
| sys_004~005 | 2 | 2 | 2 | 2 |
| home_001 | 1 | 3 | 1 | 0 (집계) |
| **합계** | **25** | **129** | **20** | **27** |

---

## 다음 할 일 (우선순위)

### 1단계: DBA 테이블 생성 (긴급)
27개 신규 테이블 DDL 생성 필요 (Domain/lesson.md 참고)
- **cls_003~011** (11개): class_cancel, lecture, enrollment_info, enrollment_schedule, instructor_assign, grade_manager, student_enrollment, attendance, instructor_fee_standard, instructor_fee, syllabus
- **grd_001~004** (2개): grade_standard, student_grade
- **cns_001~007** (10개): counsel_standard, counsel_item, counsel_standard_item, counsel_record, counsel_record_item, eval_standard, eval_item, eval_standard_item, eval_record, eval_record_item
- **doc_001**: 기존 테이블 활용 (신규 없음)
- **brd_001** (2개): notice, notice_file
- **sys_004~005** (2개): access_log, push_history

### 2단계: FE 페이지 BE 연동 (DBA 완료 후)
- **cls_003~011**: 9개 모듈 FE 페이지 ↔ BE API 연동
- **grd_001~004**: 4개 모듈 FE 페이지 ↔ BE API 연동
- **cns_001~007**: 7개 모듈 FE 페이지 ↔ BE API 연동
- **doc_001, brd_001**: 각 2개/2개 화면 FE 연동
- **sys_004~005, home_001**: 각 1개 화면 FE 연동

### 3단계: Pending 항목 처리
- **reg_001~003**: 등록관리 이월 항목 (1차 미완료)
- **sys_006**: 푸시전송 기획 → 구현

### Phase 2 BE — 전체 완료 ✓
- [x] cls_003~011 (50 endpoints) → 신규 테이블 11개 대기
- [x] grd_001~004 (13 endpoints) → 신규 테이블 2개 대기
- [x] cns_001~007 (43 endpoints) → 신규 테이블 10개 대기
- [x] doc_001 (11 endpoints) → 기존 테이블 활용
- [x] brd_001 (7 endpoints) → 신규 테이블 2개 대기
- [x] sys_004~005 (2 endpoints) → 신규 테이블 2개 대기
- [x] home_001 (3 endpoints) → 신규 테이블 없음

## 현황 요약 (2026-03-25 최종)

### 완료된 작업
- ✓ **Phase 2 BE API 전체 완료** (129 endpoints, 20 Controllers)
  - cls_003~011: 50 endpoints, 9 Controllers, 11개 테이블 설계
  - grd_001~004: 13 endpoints, 2 Controllers, 2개 테이블 설계
  - cns_001~007: 43 endpoints, 4 Controllers, 10개 테이블 설계
  - doc_001, brd_001, sys_004~005, home_001: 23 endpoints, 5 Controllers, 4개 테이블 설계

### 현재 상태
- ⚠️ **27개 신규 테이블 DDL 생성 대기** (DBA 팀과 협력 필요)
- ⏳ **FE 통합 테스트** (DBA 테이블 생성 후 착수)
- ⏳ **4개 pending 항목** (reg_001~003, sys_006) 준비 중

### 일정 및 목표
- **배포 목표**: 2026-04-24 (약 30일 남음)
- **현황**: 2차 개발 BE API 전체 완료 (129 endpoints) → DBA 테이블 생성 → FE 구현 단계
- **전략**: DBA 테이블 생성 (당일) → FE 구현 (20일) → 통합 테스트 & 버그 수정 (10일)

### 기술 스택
- **BE**: Spring Boot 3.2 + MyBatis + MariaDB
- **FE**: React 19 + TypeScript + TailwindCSS + Radix UI (admin)
