# Architecture Overview v1

> 작성일: 2026-03-27
> 대상: KIT 학사관리시스템 2차 개발 전체

---

## 1. 기술 스택

### Frontend (kit-frontend-admin)
| 항목 | 버전/도구 |
|------|----------|
| Framework | React 19.1 |
| Language | TypeScript |
| Build | Vite 7 |
| CSS | TailwindCSS 4 |
| UI | Radix UI |
| State | Zustand 5 |
| Router | React Router 7 |
| Data Fetching | TanStack Query 5 |
| Table | TanStack Table 8 |
| Form | react-hook-form + @hookform/resolvers |
| Architecture | FSD (Feature-Sliced Design) |

### Backend (kit-backend-admin)
| 항목 | 버전/도구 |
|------|----------|
| Framework | Spring Boot 3.2.3 |
| Language | Java 17 |
| ORM | MyBatis 3.0.3 |
| DB | MariaDB |
| Auth | Spring Security + JWT (jjwt 0.12.5) |
| Cache | Redis |
| API Docs | springdoc-openapi 2.3.0 |
| Excel | Apache POI 5.2.5 |
| PDF | Apache PDFBox 2.0.30 |
| Base Package | `com.kit.admin` |

---

## 2. 프로젝트 구조

### Backend 패키지 (com.kit.admin)

```
com.kit.admin/
├── common/                          ← 공통 (config, security, exception, util, dto)
│   └── api/ (account, code, file, menu, refundment, schoolExpenses, user)
├── auth/                            ← 인증/인가
├── admission/                       ← 입학관리 (1차)
├── payment/                         ← 등록/납부 (1차)
│   ├── account, deposit, refundInfo, refundRequest
│   ├── refundment, registration
│   └── schoolexpenses, schoolexpensesexception
├── users/                           ← 사용자 (1차 + 2차 확장)
│   ├── account/
│   └── staff/
├── student/                         ← 학생 (1차 일부 + 2차 확장)
│   ├── management/
│   ├── academicStatus/
│   └── account/
├── lesson/                          ← 수업 (1차 일부 + 2차 확장)
│   ├── course/
│   └── lectureroom/
├── system/                          ← 시스템 (1차 + 2차 확장)
│   ├── menuGroup/
│   ├── menuGroupAssignment/
│   └── userGroup/
│
│ ─── 이하 2차 신규 패키지 ───
│
├── dashboard/                       ← 홈/대시보드 (NEW)
├── lecture/                         ← 강좌관리 (NEW)
├── enrollment/                      ← 수강정보 (NEW)
├── cancellation/                    ← 휴강정보 (NEW)
├── instructorAssign/                ← 강사배정 (NEW)
├── timetable/                       ← 시간표 (NEW)
├── studentAssignment/               ← 수강생배정 (NEW)
├── attendance/                      ← 출결관리 (NEW)
├── instructorFee/                   ← 강사비 (NEW)
├── syllabus/                        ← 강의계획서 (NEW)
├── grade/                           ← 성적관리 (NEW)
├── counsel/                         ← 상담관리 (NEW)
├── evaluation/                      ← 평가관리 (NEW)
├── document/                        ← 출력물관리 (NEW)
├── board/                           ← 게시판 (NEW)
├── push/                            ← 푸시알림 (NEW)
└── myinfo/                          ← 내정보 (NEW)
```

### Frontend 페이지 (src/pages)

```
src/pages/
├── home/                ← 대시보드 (2차)
├── user/
│   ├── staff-list/      ← 교직원 (2차 수정)
│   ├── instructor-list/ ← 강사 (2차 확장)
│   └── account-list/    ← 계정관리
├── student/
│   ├── list/            ← 수강생 (2차)
│   ├── status/          ← 학적상태변경 (2차)
│   └── account/         ← 학생계정 (2차)
├── class/
│   ├── subject/         ← 교과 (2차)
│   ├── lecture-room/    ← 강의실 (2차)
│   ├── cancelled/       ← 휴강 (2차)
│   ├── lecture/         ← 강좌 (2차)
│   ├── enrollment/      ← 수강정보 (2차)
│   ├── instructor-assign/ ← 강사배정 (2차)
│   ├── schedule/        ← 시간표 표 (2차)
│   ├── schedule-calendar/ ← 시간표 달력 (2차)
│   ├── schedule-print/  ← 시간표 출력 (2차)
│   ├── schedule-instructor/ ← 강사별 시간표 (2차)
│   ├── student-assign/  ← 수강생배정 (2차)
│   ├── student-class/   ← 강좌별수강생 (2차)
│   ├── attendance-staff/ ← 출결 행정 (2차)
│   ├── attendance-instructor/ ← 출결 강사 (2차)
│   ├── attendance-print/ ← 출석부출력 (2차)
│   ├── instructor-pay-standard/ ← 강사료기준 (2차)
│   ├── instructor-pay/  ← 강사료지급 (2차)
│   └── syllabus/        ← 강의계획서 (2차)
├── grade/
│   ├── standard/        ← 성적기준 (2차)
│   ├── staff/           ← 성적처리 행정 (2차)
│   ├── instructor/      ← 성적처리 강사 (2차)
│   └── list/            ← 성적정보조회 (2차)
├── counsel/
│   ├── standard/        ← 상담기준 (2차)
│   ├── staff/           ← 상담관리 행정 (2차)
│   ├── instructor/      ← 상담작성 강사 (2차)
│   ├── info/            ← 상담정보조회 (2차)
│   ├── eval-standard/   ← 평가기준 (2차)
│   ├── eval-staff/      ← 평가관리 행정 (2차)
│   └── eval-result/     ← 평가결과 (2차)
├── print/
│   ├── request/         ← 출력물 신청 (2차)
│   ├── issue/           ← 출력물 발급 (2차)
│   └── history/         ← 발급내역 (2차)
├── board/
│   ├── notice-manage/   ← 공지사항관리 (2차)
│   └── notice/          ← 공지사항조회 (2차)
├── system/
│   ├── menu-group/      ← 메뉴그룹 (1차)
│   ├── assignment/      ← 메뉴그룹배정 (1차)
│   ├── user-group/      ← 사용자그룹 (1차)
│   ├── log/             ← 접속업무내역 (2차)
│   └── push/            ← 푸시전송 (2차)
└── myinfo/              ← 내정보 (2차, 위치 미정)
```

---

## 3. ERD 초안 — 신규 테이블

### 3.1 수업관리 (cls)

| 테이블명 | 설명 | 주요 컬럼 | FK |
|----------|------|----------|-----|
| tb_lecture | 강좌 | lecture_no(PK), course_no, year, semester, lecture_nm | → tb_course |
| tb_enrollment_info | 수강정보 (분반) | enrollment_no(PK), lecture_no, class_no, lctrum_no | → tb_lecture, tb_lecture_room |
| tb_enrollment_schedule | 수강 시간표 | schedule_no(PK), enrollment_no, day_of_week, period | → tb_enrollment_info |
| tb_class_cancel | 휴강정보 | cancel_no(PK), lecture_no, cancel_date, reason | → tb_lecture |
| tb_instructor_assign | 강사배정 | assign_no(PK), enrollment_no, stf_no, hours | → tb_enrollment_info, tb_staff |
| tb_grade_manager | 급주임 | manager_no(PK), enrollment_no, stf_no | → tb_enrollment_info, tb_staff |
| tb_student_enrollment | 수강생배정 | student_enroll_no(PK), enrollment_no, stdnt_no | → tb_enrollment_info, tb_student |
| tb_attendance | 출결 | attendance_no(PK), student_enroll_no, att_date, status | → tb_student_enrollment |
| tb_instructor_fee_standard | 강사료기준 | fee_std_no(PK), year, semester, fee_type, amount | - |
| tb_instructor_fee | 강사료지급 | fee_no(PK), assign_no, fee_std_no, status | → tb_instructor_assign, tb_instructor_fee_standard |
| tb_syllabus | 강의계획서 | syllabus_no(PK), lecture_no, file_no | → tb_lecture, tb_file |

### 3.2 성적관리 (grd)

| 테이블명 | 설명 | 주요 컬럼 | FK |
|----------|------|----------|-----|
| tb_grade_standard | 성적기준 | grade_std_no(PK), lecture_no, att_rate, mid_rate, final_rate, task_rate, topic_rate | → tb_lecture |
| tb_student_grade | 학생성적 | grade_no(PK), student_enroll_no, grade_std_no, att_score, mid_score, final_score, task_score, topic_score, total, pass_yn | → tb_student_enrollment, tb_grade_standard |

### 3.3 상담/평가관리 (cns)

| 테이블명 | 설명 | 주요 컬럼 | FK |
|----------|------|----------|-----|
| tb_counsel_standard | 상담기준 | counsel_std_no(PK), std_nm, year, semester | - |
| tb_counsel_item | 상담항목 | counsel_item_no(PK), item_nm, item_type | - |
| tb_counsel_standard_item | 기준-항목 매핑 | mapping_no(PK), counsel_std_no, counsel_item_no | → 상위 2개 |
| tb_counsel_record | 상담기록 | counsel_no(PK), stdnt_no, counsel_std_no, stf_no, confirm_yn | → tb_student, tb_counsel_standard, tb_staff |
| tb_counsel_record_item | 상담기록 항목값 | record_item_no(PK), counsel_no, counsel_item_no, value | → tb_counsel_record, tb_counsel_item |
| tb_eval_standard | 평가기준 | eval_std_no(PK), std_nm, year, semester | - |
| tb_eval_item | 평가항목 | eval_item_no(PK), item_nm, item_type | - |
| tb_eval_standard_item | 평가기준-항목 매핑 | mapping_no(PK), eval_std_no, eval_item_no | → 상위 2개 |
| tb_eval_record | 평가기록 | eval_no(PK), stdnt_no, eval_std_no, stf_no, confirm_yn | → tb_student, tb_eval_standard, tb_staff |
| tb_eval_record_item | 평가기록 항목값 | record_item_no(PK), eval_no, eval_item_no, value | → tb_eval_record, tb_eval_item |

### 3.4 게시판 (brd)

| 테이블명 | 설명 | 주요 컬럼 | FK |
|----------|------|----------|-----|
| tb_notice | 공지사항 | notice_no(PK), title, content, status, start_dt, end_dt | - |
| tb_notice_file | 공지 첨부파일 | notice_file_no(PK), notice_no, file_no | → tb_notice, tb_file |

### 3.5 시스템 확장 (sys)

| 테이블명 | 설명 | 주요 컬럼 | FK |
|----------|------|----------|-----|
| tb_access_log | 접속/업무 로그 | log_no(PK), user_id, menu_nm, action_type, access_dt | - |
| tb_push_history | 푸시발송 내역 | push_no(PK), title, content, target_type, send_dt, status | - |

### 3.6 테이블 수 요약

| 구분 | 신규 | 기존 활용 | 합계 |
|------|:---:|:---:|:---:|
| cls (수업) | 11 | 2 (course, lecture_room) | 13 |
| grd (성적) | 2 | 0 | 2 |
| cns (상담/평가) | 10 | 0 | 10 |
| brd (게시판) | 2 | 0 | 2 |
| sys (시스템) | 2 | 0 | 2 |
| doc (출력물) | 0 | 1 (document_request) | 1 |
| home/usr/stu | 0~3 | 기존 staff/student 확장 | - |
| **합계** | **~30** | **3+** | |

> ※ usr_002 강사관리: 기존 staff 테이블 확장 + 신규 3개 (staff_certification, staff_education, staff_employment)
> ※ stu_001 수강생관리: 기존 student 테이블 확장 + 신규 ~8개 (address, education, employment, marriage, family, bank, insurance 등)

---

## 4. API 전체 목록

### 4.1 home (대시보드) — 3 API

| # | Method | URL | 설명 | 소유 |
|---|--------|-----|------|------|
| 1 | GET | /v1/dashboard/stats | 통계 카드 | dashboard |
| 2 | GET | /v1/dashboard/notice | 최근 공지 | dashboard |
| 3 | GET | /v1/dashboard/schedule | 오늘 일정 | dashboard |

### 4.2 usr (사용자) — 13 API (신규)

| # | Method | URL | 설명 | 소유 |
|---|--------|-----|------|------|
| 1 | GET | /v1/staff/{stfNo}/certifications | 자격증 목록 | users.staff |
| 2 | POST | /v1/staff/{stfNo}/certifications | 자격증 등록 | users.staff |
| 3 | PUT | /v1/staff/{stfNo}/certifications/{certNo} | 자격증 수정 | users.staff |
| 4 | DELETE | /v1/staff/{stfNo}/certifications/{certNo} | 자격증 삭제 | users.staff |
| 5 | GET | /v1/staff/{stfNo}/educations | 학력 목록 | users.staff |
| 6 | POST | /v1/staff/{stfNo}/educations | 학력 등록 | users.staff |
| 7 | PUT | /v1/staff/{stfNo}/educations/{eduNo} | 학력 수정 | users.staff |
| 8 | DELETE | /v1/staff/{stfNo}/educations/{eduNo} | 학력 삭제 | users.staff |
| 9 | GET | /v1/staff/{stfNo}/employments | 경력 목록 | users.staff |
| 10 | POST | /v1/staff/{stfNo}/employments | 경력 등록 | users.staff |
| 11 | PUT | /v1/staff/{stfNo}/employments/{empNo} | 경력 수정 | users.staff |
| 12 | DELETE | /v1/staff/{stfNo}/employments/{empNo} | 경력 삭제 | users.staff |
| 13 | GET | /v1/staff/{stfNo}/class-info | 수업정보 | users.staff |

### 4.3 stu (학생) — 38 API (신규)

| # | Method | URL | 설명 | 소유 |
|---|--------|-----|------|------|
| 1 | GET | /v1/student | 수강생 목록 | student.management |
| 2 | GET | /v1/student/{stdntNo} | 상세 조회 | student.management |
| 3 | PUT | /v1/student/{stdntNo} | 정보 수정 | student.management |
| 4 | PATCH | /v1/student/{stdntNo}/status | 학적상태 변경 | student.management |
| 5 | GET | /v1/student/{stdntNo}/enrollment | 수강이력 | student.management |
| 6 | GET | /v1/student/{stdntNo}/registration | 등록이력 | student.management |
| 7 | GET | /v1/student/{stdntNo}/refund | 환불이력 | student.management |
| 8 | GET | /v1/student/{stdntNo}/contact | 연락처 | student.management |
| 9-11 | CRUD | /v1/student/{stdntNo}/address/* | 주소 CRUD | student.management |
| 12-14 | CRUD | /v1/student/{stdntNo}/education/* | 학력 CRUD | student.management |
| 15-17 | CRUD | /v1/student/{stdntNo}/employment/* | 경력 CRUD | student.management |
| 18-19 | GET/PUT | /v1/student/{stdntNo}/marriage | 혼인 R/U | student.management |
| 20-22 | CRUD | /v1/student/{stdntNo}/family/* | 가족 CRUD | student.management |
| 23-24 | GET/PUT | /v1/student/{stdntNo}/bank | 은행 R/U | student.management |
| 25 | GET | /v1/student/{stdntNo}/insurance | 보험 조회 | student.management |
| 26 | POST | /v1/student/student-no/template | 학번 템플릿 DL | student.management |
| 27 | POST | /v1/student/student-no/upload | 학번 엑셀 UL | student.management |
| 28 | GET | /v1/student/visa/template | 비자 템플릿 DL | student.management |
| 29 | POST | /v1/student/visa/upload | 비자 엑셀 UL | student.management |
| 30 | POST | /v1/student/export/excel | 엑셀 내보내기 | student.management |
| 31 | GET | /v1/students/academic-status | 학적상태변경 대상 | student.academicStatus |
| 32 | PATCH | /v1/students/academic-status | 일괄 학적변경 | student.academicStatus |
| 33 | GET | /v1/student-accounts | 학생계정 목록 | student.account |
| 34 | PATCH | /v1/student-accounts/reset-password | 일괄 PW 리셋 | student.account |

### 4.4 cls (수업) — 60 API (8 기존 + 52 신규)

| # | Method | URL | 설명 | 소유 | 상태 |
|---|--------|-----|------|------|------|
| 1-4 | CRUD | /v1/courses/* | 교과 CRUD | lesson.course | 기존 |
| 5-8 | CRUD | /v1/lecture-rooms/* | 강의실 CRUD | lesson.lectureroom | 기존 |
| 9-12 | CRUD | /v1/class-cancellations/* | 휴강 CRUD | cancellation | 신규 |
| 13-16 | CRUD | /v1/lectures/* | 강좌 CRUD | lecture | 신규 |
| 17-21 | CRUD+ | /v1/enrollments/* | 수강정보 | enrollment | 신규 |
| 22-25 | CRUD | /v1/instructor-assignments/* | 강사배정 | instructorAssign | 신규 |
| 26-32 | CRUD+ | /v1/timetables/* | 시간표 + 출력 | timetable | 신규 |
| 33-39 | CRUD+ | /v1/student-assignments/*, /v1/course-students/* | 수강생배정 | studentAssignment | 신규 |
| 40-47 | CRUD+ | /v1/attendances/* | 출결 + 출력 | attendance | 신규 |
| 48-54 | CRUD+ | /v1/instructor-fee-standards/*, /v1/instructor-payments/* | 강사비 | instructorFee | 신규 |
| 55-58 | CRUD | /v1/syllabuses/* | 강의계획서 | syllabus | 신규 |

### 4.5 grd (성적) — 13 API (모두 신규)

| # | Method | URL | 설명 | 소유 |
|---|--------|-----|------|------|
| 1-4 | CRUD | /v1/grade/standards/* | 성적기준 CRUD | grade |
| 5-7 | R/R/W | /v1/grade/admin/* | 성적처리 행정 | grade |
| 8-10 | R/R/W | /v1/grade/instructor/* | 성적처리 강사 | grade |
| 11-13 | R | /v1/grade/list/*, /v1/grade/{gradeNo} | 성적정보조회 | grade |

### 4.6 cns (상담/평가) — ~30 API (모두 신규)

| # | Method | URL | 설명 | 소유 |
|---|--------|-----|------|------|
| 1-8 | CRUD+ | /v1/counsel/standards/*, /v1/counsel/items/* | 상담기준+항목 | counsel |
| 9-15 | CRUD+ | /v1/counsel/staff/*, /v1/counsel/* | 상담관리 행정 | counsel |
| 16-18 | R/W | /v1/counsel/instructor/* | 상담작성 강사 | counsel |
| 19-21 | R | /v1/counsel/info/* | 상담정보조회 | counsel |
| 22-29 | CRUD+ | /v1/eval/standards/*, /v1/eval/items/* | 평가기준+항목 | evaluation |
| 30-34 | R+ | /v1/eval/staff/*, /v1/eval/confirm/* | 평가관리 행정 | evaluation |
| 35-36 | R | /v1/eval/result/* | 평가결과 | evaluation |

### 4.7 doc (출력물) — 6 API (모두 신규)

| # | Method | URL | 설명 | 소유 |
|---|--------|-----|------|------|
| 1-2 | POST/GET | /v1/print/request | 신청 등록/목록 | document |
| 3-4 | GET/PUT | /v1/print/issue/* | 발급 목록/처리 | document |
| 5 | GET | /v1/print/history | 발급내역 | document |
| 6 | GET | /v1/print/template/{type}/{id} | 템플릿 데이터 | document |

### 4.8 brd (게시판) — 5 API (모두 신규)

| # | Method | URL | 설명 | 소유 |
|---|--------|-----|------|------|
| 1-5 | CRUD | /v1/board/notice/* | 공지사항 CRUD | board |

### 4.9 sys (시스템 확장) — 8 API (모두 신규)

| # | Method | URL | 설명 | 소유 |
|---|--------|-----|------|------|
| 1 | GET | /v1/system/access-log | 접속로그 | system |
| 2 | GET | /v1/system/push/history | 푸시내역 | push |
| 3 | POST | /v1/system/push/send | 푸시전송 | push |
| 4-5 | GET/PUT | /v1/my-info/staff | 내정보 교직원 | myinfo |
| 6-7 | GET/PUT | /v1/my-info/instructor | 내정보 강사 | myinfo |

### 4.10 API 수 요약

| 모듈 | 기존 | 신규 | 합계 |
|------|:---:|:---:|:---:|
| home | 0 | 3 | 3 |
| usr | 0 | 13 | 13 |
| stu | 0 | 34 | 34 |
| cls | 8 | 52 | 60 |
| grd | 0 | 13 | 13 |
| cns | 0 | ~30 | ~30 |
| doc | 0 | 6 | 6 |
| brd | 0 | 5 | 5 |
| sys | 0 | 8 | 8 |
| **합계** | **8** | **~164** | **~172** |

---

## 5. 화면 IA (Information Architecture)

### 사이드바 메뉴 구조

```
홈
├── 대시보드                          home_001

사용자관리
├── 교직원관리                        usr_001
├── 강사관리                          usr_002
└── 계정관리                          usr_003

학생관리
├── 수강생관리                        stu_001
├── 학적상태변경                      stu_002
└── 학생계정관리                      stu_003

수업관리
├── 교과관리                          cls_001
├── 강의실관리                        cls_002
├── 강좌관리                          cls_004
├── 수강정보관리                      cls_005
├── 강사배정                          cls_006
├── 시간표관리 (표)                   cls_007
├── 시간표관리 (달력)                 cls_007
├── 강사별시간표                      cls_007
├── 수강생배정                        cls_008
├── 강좌별수강생조회                  cls_008
├── 출결관리 (행정)                   cls_009
├── 출결관리 (강사)                   cls_009
├── 출석부출력                        cls_009
├── 휴강정보관리                      cls_003
├── 강사비기준관리                    cls_010
├── 강사비지급관리                    cls_010
└── 강의계획서관리                    cls_011

성적관리
├── 성적기준관리                      grd_001
├── 성적처리 (행정)                   grd_002
├── 성적처리 (강사)                   grd_003
└── 성적정보조회                      grd_004

상담/평가관리
├── 상담기준관리                      cns_001
├── 상담관리 (행정)                   cns_002
├── 상담작성 (강사)                   cns_003
├── 상담정보조회                      cns_004
├── 평가기준관리                      cns_005
├── 평가관리 (행정)                   cns_006
└── 평가결과                          cns_007

출력물관리
├── 출력물 신청                       doc_001
├── 출력물 발급 (수강생)              doc_001
├── 출력물 발급 (강사)                doc_001
└── 발급내역                          doc_001

게시판관리
├── 공지사항관리                      brd_001
└── 공지사항조회                      brd_001

시스템관리
├── 메뉴그룹관리                      sys_001 (1차)
├── 메뉴그룹배정관리                  sys_001 (1차)
├── 사용자그룹관리                    sys_001 (1차)
├── 접속업무내역                      sys_004
├── 푸시알림내역                      sys_005
└── 푸시전송                          sys_006

내정보                                sys_007
```

### 화면 수 요약

| 모듈 | 화면(페이지+모달) |
|------|:---:|
| home | 1 |
| usr | ~10 |
| stu | ~24 |
| cls | ~46 |
| grd | ~9 |
| cns | ~33 |
| doc | ~18 |
| brd | ~5 |
| sys | ~5 |
| **합계** | **~151** |

---

## 6. 공유 타입 및 패턴

### 6.1 공통 타입 (shared/types)

```typescript
// 페이지네이션
interface PageRequest { page: number; size: number; sort?: string; }
interface PageResponse<T> { content: T[]; totalElements: number; totalPages: number; }

// 검색 필터
interface YearSemesterFilter { year: string; semester: string; }
interface DateRangeFilter { startDate: string; endDate: string; }

// 공통 응답
interface ApiResponse<T> { success: boolean; data: T; message?: string; }

// 파일
interface FileInfo { fileNo: number; fileName: string; fileSize: number; fileUrl: string; }

// 코드
interface CodeItem { code: string; codeName: string; }
```

### 6.2 반복 패턴

| 패턴 | 사용처 | 설명 |
|------|--------|------|
| **CRUD 목록+모달** | cls_001~004, grd_001, cns_001, cns_005, brd_001 | 목록 조회 + 등록/수정 모달 |
| **행정/강사 분리** | grd_002/003, cns_002/003, cls_009 | 동일 데이터, 권한 필터링으로 분기 |
| **기준-항목 매핑 (3-table)** | cns_001, cns_005 | 기준 + 항목 + 매핑 테이블 |
| **확정/취소 워크플로우** | cns_002, cns_006, cls_009 | confirm → cancel 상태 전이 |
| **인라인 편집** | grd_002/003, cls_009 | 테이블 내 직접 입력 |
| **Excel import/export** | stu_001, sys_004, sys_005 | POI 기반 |
| **상세 패널 (탭)** | stu_001 (8탭), usr_002 (4탭) | 마스터-디테일 |

### 6.3 신규 공통 컴포넌트 (Frontend)

| 컴포넌트 | 사용처 | 설명 |
|----------|--------|------|
| RichTextEditor | brd_001 | 리치텍스트 에디터 (공지사항) |
| TimeGrid | cls_007 | 주간 시간표 그리드 (요일×교시) |
| CalendarView | cls_007 | 월간 달력 뷰 |
| PrintLayout | cls_007, cls_009, grd_004, doc_001 | 인쇄 레이아웃 |
| InlineEditTable | grd_002/003, cls_009 | 인라인 편집 가능 테이블 |
| ExcelUploadModal | stu_001 | 엑셀 업로드 공통 모달 |
| ConfirmWorkflow | cns_002/006, cls_009 | 확정/취소 버튼 그룹 |

---

## 7. 모듈 의존성 그래프

```
[기초 데이터 — 의존 없음]
  cls_001 (교과)
  cls_002 (강의실)
  cns_001 (상담기준)
  cns_005 (평가기준)
  brd_001 (게시판)
  sys_004 (접속로그)
  sys_005 (푸시내역)

[1단계 — 기초 참조]
  cls_004 (강좌) ← cls_001
  sys_006 (푸시전송) ← sys_005
  usr_001 (교직원) ← 독립
  usr_002 (강사) ← 독립

[2단계 — 수업 핵심]
  cls_005 (수강정보) ← cls_004, cls_002
  cls_003 (휴강) ← cls_004
  cls_011 (강의계획서) ← cls_004

[3단계 — 수업 운영]
  cls_006 (강사배정) ← cls_005
  cls_008 (수강생배정) ← cls_005, stu_001
  stu_001 (수강생) ← 독립

[4단계 — 수업 실행]
  cls_007 (시간표) ← cls_005, cls_006
  cls_009 (출결) ← cls_008
  cls_010 (강사비) ← cls_006
  grd_001 (성적기준) ← cls_004

[5단계 — 평가/성적]
  grd_002 (성적처리 행정) ← grd_001, cls_008
  grd_003 (성적처리 강사) ← grd_001, grd_002
  grd_004 (성적조회) ← grd_002
  cns_002 (상담관리 행정) ← cns_001
  cns_006 (평가관리 행정) ← cns_005

[6단계 — 조회/이력]
  cns_003 (상담 강사) ← cns_002
  cns_004 (상담정보조회) ← cns_002
  cns_007 (평가결과) ← cns_006

[7단계 — 크로스모듈]
  doc_001 (출력물) ← stu_001, usr_002
  home_001 (대시보드) ← brd_001, cls_007
  sys_007 (내정보) ← usr_001, usr_002

[독립]
  stu_002 (학적상태변경)
  stu_003 (학생계정)
  usr_003 (계정관리)
```

---

## 8. 구현 순서 제안 (Critical Path)

### Phase A: 기초 데이터 (병렬 가능)
- cls_001, cls_002, cns_001, cns_005, brd_001, sys_004~006
- usr_001 (FE만), stu_002, stu_003

### Phase B: 핵심 엔진
- cls_004 → cls_005 → cls_006 (수업 핵심 체인)
- usr_002 (강사관리 확장)
- stu_001 (수강생관리 — 가장 큰 단일 모듈)

### Phase C: 수업 운영
- cls_007 (시간표), cls_008 (수강생배정), cls_009 (출결)
- cls_003 (휴강), cls_010 (강사비), cls_011 (강의계획서)

### Phase D: 성적/상담/평가
- grd_001~004
- cns_002~004, cns_006~007

### Phase E: 크로스모듈
- doc_001, home_001, sys_007

> ※ Critical Path: cls_004 → cls_005 → cls_008 → cls_009 / grd_002
> 이 체인이 전체 일정을 결정한다.
