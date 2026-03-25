# Lesson 도메인 — DB 스키마 & 상태코드

> 마지막 업데이트: 2026-03-25

## 기존 테이블

### tb_course (교과)
```sql
-- 이미 존재
COURSE_NO       INT AUTO_INCREMENT PRIMARY KEY,
COURSE_NM       VARCHAR(20),
WEEK_ALLWNC     INT,              -- 주당시수
TOT_ALLWNC      INT,              -- 총시수
CPURSE_DC       VARCHAR(100),     -- 교과설명
COURSE_STTUS_CD VARCHAR(10),      -- 155001=사용, 155002=폐기
DSUSE_DE        VARCHAR(8),       -- 폐기일 (YYYYMMDD)
DEL_YN          CHAR(1) DEFAULT 'N',
REG_USER_ID, REG_DTTM, MOD_USER_ID, MOD_DTTM
```

### tb_lecture_room (강의실)
```sql
-- 이미 존재
LCTRUM_NO       INT AUTO_INCREMENT PRIMARY KEY,
LCTRUM_SE_CD    VARCHAR(10),      -- 강의실구분코드
BULD_NM         VARCHAR(50),      -- 건물명
LCTRUM_NM       VARCHAR(50),      -- 강의실명
ACEPTNC_NMPR    INT,              -- 수용인원
LCTRUM_DC       VARCHAR(100),     -- 강의실설명
LCTRUM_STTUS_CD VARCHAR(10),      -- 163001=사용, 163002=폐기
DSUSE_DE        VARCHAR(8),       -- 폐기일
DEL_YN          CHAR(1) DEFAULT 'N',
REG_USER_ID, REG_DTTM, MOD_USER_ID, MOD_DTTM
```

## 신규 테이블 DDL

### tb_class_cancel (휴강정보) — cls_003
```sql
CREATE TABLE tb_class_cancel (
    CLS_CANCEL_NO   INT AUTO_INCREMENT PRIMARY KEY COMMENT '휴강번호',
    CANCEL_YEAR     VARCHAR(4)   NOT NULL COMMENT '휴강연도',
    CANCEL_DT       VARCHAR(8)   NOT NULL COMMENT '휴강일자 (YYYYMMDD)',
    CANCEL_TYPE_CD  VARCHAR(10)  NOT NULL COMMENT '휴강구분코드',
    CANCEL_NM       VARCHAR(100) NOT NULL COMMENT '휴강명',
    REMARK          VARCHAR(500) COMMENT '비고',
    DEL_YN          CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID     VARCHAR(20)  COMMENT '등록자',
    REG_DTTM        DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID     VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM        DATETIME     DEFAULT NOW() COMMENT '수정일시'
) COMMENT '휴강정보';
```

### tb_lecture (강좌) — cls_004
```sql
CREATE TABLE tb_lecture (
    LECTURE_NO      INT AUTO_INCREMENT PRIMARY KEY COMMENT '강좌번호',
    ATNLC_YEAR      VARCHAR(4)   NOT NULL COMMENT '수강연도',
    ATNLC_SEMSTR    VARCHAR(10)  NOT NULL COMMENT '수강학기코드',
    COURSE_NO       INT          NOT NULL COMMENT '교과번호 (FK → tb_course)',
    LECTURE_NM      VARCHAR(100) COMMENT '강좌명 (자동생성)',
    ATNLC_PURPOSE   VARCHAR(10)  COMMENT '수강목적코드',
    ATNLC_GRD       VARCHAR(10)  COMMENT '수강급수코드',
    WEEK_ALLWNC     INT          COMMENT '주당시수',
    TOT_ALLWNC      INT          COMMENT '총시수',
    LECTURE_BGN_DE   VARCHAR(8)  COMMENT '강의시작일 (YYYYMMDD)',
    LECTURE_END_DE   VARCHAR(8)  COMMENT '강의종료일 (YYYYMMDD)',
    DAY_OF_WEEK     VARCHAR(20)  COMMENT '요일 (콤마구분: 월,화,수)',
    PERIOD          VARCHAR(30)  COMMENT '교시 (콤마구분: 1,2,3)',
    LECTURE_STTUS   VARCHAR(10)  COMMENT '강의상태코드',
    REMARK          VARCHAR(500) COMMENT '비고',
    DEL_YN          CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID     VARCHAR(20)  COMMENT '등록자',
    REG_DTTM        DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID     VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM        DATETIME     DEFAULT NOW() COMMENT '수정일시',
    INDEX idx_lecture_year_semstr (ATNLC_YEAR, ATNLC_SEMSTR),
    INDEX idx_lecture_course (COURSE_NO)
) COMMENT '강좌';
```

### tb_enrollment_info (수강정보) — cls_005
```sql
CREATE TABLE tb_enrollment_info (
    ENROLL_NO       INT AUTO_INCREMENT PRIMARY KEY COMMENT '수강정보번호',
    ATNLC_YEAR      VARCHAR(4)   NOT NULL COMMENT '수강연도',
    ATNLC_SEMSTR    VARCHAR(10)  NOT NULL COMMENT '수강학기코드',
    LECTURE_NO       INT          NOT NULL COMMENT '강좌번호 (FK → tb_lecture)',
    CLASS_NM         VARCHAR(50)  NOT NULL COMMENT '분반명',
    LCTRUM_NO        INT          COMMENT '강의실번호 (FK → tb_lecture_room)',
    TOT_ALLWNC       INT          COMMENT '총시수',
    ENROLL_STTUS_CD  VARCHAR(10)  NOT NULL DEFAULT '170001' COMMENT '수강상태코드 (170001=수강, 170002=폐강)',
    REMARK           VARCHAR(500) COMMENT '비고',
    DEL_YN           CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID      VARCHAR(20)  COMMENT '등록자',
    REG_DTTM         DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID      VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM         DATETIME     DEFAULT NOW() COMMENT '수정일시',
    INDEX idx_enroll_year_semstr (ATNLC_YEAR, ATNLC_SEMSTR),
    INDEX idx_enroll_lecture (LECTURE_NO)
) COMMENT '수강정보';
```

### tb_enrollment_schedule (수강시간) — cls_005
```sql
CREATE TABLE tb_enrollment_schedule (
    ENROLL_SCHED_NO  INT AUTO_INCREMENT PRIMARY KEY COMMENT '수강시간번호',
    ENROLL_NO        INT          NOT NULL COMMENT '수강정보번호 (FK → tb_enrollment_info)',
    DAY_OF_WEEK      VARCHAR(10)  NOT NULL COMMENT '요일코드',
    BGN_PERIOD       INT          NOT NULL COMMENT '시작교시',
    END_PERIOD       INT          NOT NULL COMMENT '종료교시',
    DEL_YN           CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID      VARCHAR(20)  COMMENT '등록자',
    REG_DTTM         DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID      VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM         DATETIME     DEFAULT NOW() COMMENT '수정일시',
    INDEX idx_sched_enroll (ENROLL_NO)
) COMMENT '수강시간';
```

### tb_instructor_assign (강사배정) — cls_006
```sql
CREATE TABLE tb_instructor_assign (
    INSTR_ASSGN_NO  INT AUTO_INCREMENT PRIMARY KEY COMMENT '강사배정번호',
    ENROLL_NO        INT          NOT NULL COMMENT '수강정보번호 (FK → tb_enrollment_info)',
    STF_NO           INT          NOT NULL COMMENT '강사번호 (FK → tb_staff)',
    ASSGN_ALLWNC     INT          COMMENT '배정시수',
    SORT_ORDER       INT          NOT NULL DEFAULT 1 COMMENT '정렬순서 (1~5)',
    DEL_YN           CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID      VARCHAR(20)  COMMENT '등록자',
    REG_DTTM         DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID      VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM         DATETIME     DEFAULT NOW() COMMENT '수정일시',
    INDEX idx_instr_assgn_enroll (ENROLL_NO),
    INDEX idx_instr_assgn_stf (STF_NO)
) COMMENT '강사배정';
```

### tb_grade_manager (급주임) — cls_006
```sql
CREATE TABLE tb_grade_manager (
    GRD_MNG_NO      INT AUTO_INCREMENT PRIMARY KEY COMMENT '급주임번호',
    ENROLL_NO        INT          NOT NULL COMMENT '수강정보번호 (FK → tb_enrollment_info)',
    STF_NO           INT          NOT NULL COMMENT '강사번호 (FK → tb_staff)',
    DEL_YN           CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID      VARCHAR(20)  COMMENT '등록자',
    REG_DTTM         DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID      VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM         DATETIME     DEFAULT NOW() COMMENT '수정일시',
    INDEX idx_grd_mng_enroll (ENROLL_NO)
) COMMENT '급주임';
```

### tb_student_enrollment (수강생배정) — cls_008
```sql
CREATE TABLE tb_student_enrollment (
    STU_ENROLL_NO    INT AUTO_INCREMENT PRIMARY KEY COMMENT '수강생배정번호',
    ENROLL_NO        INT          NOT NULL COMMENT '수강정보번호 (FK → tb_enrollment_info)',
    STDNT_NO         INT          NOT NULL COMMENT '학생번호 (FK → tb_student)',
    DEL_YN           CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID      VARCHAR(20)  COMMENT '등록자',
    REG_DTTM         DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID      VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM         DATETIME     DEFAULT NOW() COMMENT '수정일시',
    INDEX idx_stu_enroll_enroll (ENROLL_NO),
    INDEX idx_stu_enroll_stdnt (STDNT_NO),
    UNIQUE INDEX uq_enroll_stdnt (ENROLL_NO, STDNT_NO, DEL_YN)
) COMMENT '수강생배정';
```

### tb_attendance (출결) — cls_009
```sql
CREATE TABLE tb_attendance (
    ATTENDANCE_NO    INT AUTO_INCREMENT PRIMARY KEY COMMENT '출결번호',
    ENROLL_NO        INT          NOT NULL COMMENT '수강정보번호 (FK → tb_enrollment_info)',
    STDNT_NO         INT          NOT NULL COMMENT '학생번호 (FK → tb_student)',
    LECTURE_DT       VARCHAR(8)   NOT NULL COMMENT '강의일자 (YYYYMMDD)',
    PERIOD           INT          NOT NULL COMMENT '교시',
    ATTENDANCE_CD    VARCHAR(10)  NOT NULL COMMENT '출결코드 (출석/지각/결석/조퇴)',
    SUBMIT_TYPE_CD   VARCHAR(10)  COMMENT '제출구분코드',
    SUBMIT_DT        VARCHAR(8)   COMMENT '제출일 (YYYYMMDD)',
    CONFIRMED_YN     CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '확정여부',
    DEL_YN           CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID      VARCHAR(20)  COMMENT '등록자',
    REG_DTTM         DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID      VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM         DATETIME     DEFAULT NOW() COMMENT '수정일시',
    INDEX idx_attendance_enroll (ENROLL_NO),
    INDEX idx_attendance_stdnt (STDNT_NO),
    INDEX idx_attendance_dt (LECTURE_DT)
) COMMENT '출결';
```

### tb_instructor_fee_standard (강사료기준) — cls_010
```sql
CREATE TABLE tb_instructor_fee_standard (
    FEE_STD_NO       INT AUTO_INCREMENT PRIMARY KEY COMMENT '강사료기준번호',
    STANDARD_NM      VARCHAR(100) NOT NULL COMMENT '기준명',
    UNIT_PRICE       INT          NOT NULL COMMENT '단가 (원)',
    APPLY_SCOPE      VARCHAR(200) COMMENT '적용범위',
    FEE_STD_STTUS_CD VARCHAR(10)  NOT NULL DEFAULT '175001' COMMENT '상태코드 (175001=사용, 175002=폐기)',
    REMARK           VARCHAR(500) COMMENT '비고',
    DEL_YN           CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID      VARCHAR(20)  COMMENT '등록자',
    REG_DTTM         DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID      VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM         DATETIME     DEFAULT NOW() COMMENT '수정일시'
) COMMENT '강사료기준';
```

### tb_instructor_fee (강사료지급) — cls_010
```sql
CREATE TABLE tb_instructor_fee (
    FEE_NO           INT AUTO_INCREMENT PRIMARY KEY COMMENT '강사료번호',
    STF_NO           INT          NOT NULL COMMENT '강사번호 (FK → tb_staff)',
    ATNLC_YEAR       VARCHAR(4)   NOT NULL COMMENT '수강연도',
    ATNLC_SEMSTR     VARCHAR(10)  NOT NULL COMMENT '수강학기코드',
    FEE_MONTH        VARCHAR(2)   NOT NULL COMMENT '지급월 (01~12)',
    MONTH_CLASS_HOURS INT         COMMENT '월 강의시수',
    FEE_STD_NO       INT          COMMENT '강사료기준번호 (FK)',
    BASE_AMOUNT      INT          DEFAULT 0 COMMENT '기준금액',
    INSTRUCTOR_FEE   INT          DEFAULT 0 COMMENT '강사료',
    OVER_FEE         INT          DEFAULT 0 COMMENT '초과강사료',
    FAMILY_ALLOWANCE INT          DEFAULT 0 COMMENT '직족수당',
    ADDITIONAL_PAY   INT          DEFAULT 0 COMMENT '추후수당',
    NIGHT_PAY        INT          DEFAULT 0 COMMENT '야간수당',
    CLASS_CHANGE_CNT INT          DEFAULT 0 COMMENT '분반변인원',
    ACTIVITY_PAY     INT          DEFAULT 0 COMMENT '활동수당',
    TOTAL_EXPENSE    INT          DEFAULT 0 COMMENT '총계비',
    MONTH_PAY_AMOUNT INT          DEFAULT 0 COMMENT '월 지급금액',
    PAY_STTUS_CD     VARCHAR(10)  COMMENT '지급상태코드',
    PAY_DT           VARCHAR(8)   COMMENT '지급일 (YYYYMMDD)',
    DEL_YN           CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID      VARCHAR(20)  COMMENT '등록자',
    REG_DTTM         DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID      VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM         DATETIME     DEFAULT NOW() COMMENT '수정일시',
    INDEX idx_fee_stf (STF_NO),
    INDEX idx_fee_year_month (ATNLC_YEAR, ATNLC_SEMSTR, FEE_MONTH)
) COMMENT '강사료지급';
```

### tb_syllabus (강의계획서) — cls_011
```sql
CREATE TABLE tb_syllabus (
    SYLLABUS_NO      INT AUTO_INCREMENT PRIMARY KEY COMMENT '강의계획서번호',
    ENROLL_NO        INT          NOT NULL COMMENT '수강정보번호 (FK → tb_enrollment_info)',
    FILE_NO          INT          COMMENT '파일번호 (FK → tb_file)',
    SUBMITTER_ID     VARCHAR(20)  COMMENT '제출자ID',
    SUBMIT_YN        CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '제출여부',
    SUBMIT_DT        VARCHAR(8)   COMMENT '제출일 (YYYYMMDD)',
    DEL_YN           CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID      VARCHAR(20)  COMMENT '등록자',
    REG_DTTM         DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID      VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM         DATETIME     DEFAULT NOW() COMMENT '수정일시',
    INDEX idx_syllabus_enroll (ENROLL_NO)
) COMMENT '강의계획서';
```

## 상태코드 매핑 (tb_code)

| UP_CD | CD | CD_NM | 용도 |
|-------|-----|-------|------|
| 155000 | 155001 | 사용 | 교과 상태 |
| 155000 | 155002 | 폐기 | 교과 상태 |
| 163000 | 163001 | 사용 | 강의실 상태 |
| 163000 | 163002 | 폐기 | 강의실 상태 |
| (확인필요) | | 공휴일/학사운영/기타 | 휴강구분 |
| (확인필요) | | 강의예정/강의중/강의종료 | 강좌상태 |
| (확인필요) | | 봄/여름/가을/겨울학기 | 수강학기 |
| 170000 | 170001 | 수강 | 수강정보 상태 |
| 170000 | 170002 | 폐강 | 수강정보 상태 |
| (확인필요) | | 출석/지각/결석/조퇴 | 출결코드 |
| 175000 | 175001 | 사용 | 강사료기준 상태 |
| 175000 | 175002 | 폐기 | 강사료기준 상태 |
| (확인필요) | | 미지급/지급완료 | 강사료 지급상태 |
