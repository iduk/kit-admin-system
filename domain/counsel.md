# Domain: 상담/평가관리 (Counsel & Evaluation)

> 최종 수정: 2026-03-25 13:30

## 1. 테이블 구조

### 1.1 상담 관련

#### tb_counsel_standard (상담기준)
```sql
CREATE TABLE tb_counsel_standard (
    COUNSEL_STD_NO   INT AUTO_INCREMENT PRIMARY KEY COMMENT '상담기준번호',
    ATNLC_YEAR       VARCHAR(4)   NOT NULL COMMENT '수강연도',
    ATNLC_SEMSTR     VARCHAR(20)  NOT NULL COMMENT '수강학기코드',
    CNSL_ODR          INT          NOT NULL COMMENT '상담차수',
    CNSL_NM            VARCHAR(100) NOT NULL COMMENT '상담명',
    CNSL_BGN_DE       VARCHAR(14)  COMMENT '상담시작일시 (YYYYMMDDHHMMSS)',
    CNSL_END_DE       VARCHAR(14)  COMMENT '상담종료일시 (YYYYMMDDHHMMSS)',
    CNSL_MTHD_CD     VARCHAR(20)  COMMENT '상담방법코드',
    CNSL_STTUS_CD    VARCHAR(20)  NOT NULL DEFAULT '180001' COMMENT '상담상태코드 (180001:상담대기, 180002:상담종료)',
    REMARK            VARCHAR(500) COMMENT '비고',
    DEL_YN            CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID       VARCHAR(20)  COMMENT '등록자',
    REG_DTTM          DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID       VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM          DATETIME     DEFAULT NOW() COMMENT '수정일시',
    INDEX idx_counsel_std_year (ATNLC_YEAR, ATNLC_SEMSTR)
) COMMENT '상담기준';
```

#### tb_counsel_item (상담항목)
```sql
CREATE TABLE tb_counsel_item (
    ITEM_NO          INT AUTO_INCREMENT PRIMARY KEY COMMENT '항목번호',
    ITEM_NM          VARCHAR(200) NOT NULL COMMENT '항목명',
    ITEM_SCORE       INT          DEFAULT 0 COMMENT '배점',
    ITEM_TYPE_CD     VARCHAR(20)  COMMENT '항목유형코드',
    ITEM_DESC        VARCHAR(500) COMMENT '항목설명',
    DEL_YN           CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID      VARCHAR(20)  COMMENT '등록자',
    REG_DTTM         DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID      VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM         DATETIME     DEFAULT NOW() COMMENT '수정일시'
) COMMENT '상담항목';
```

#### tb_counsel_standard_item (상담기준-항목 매핑)
```sql
CREATE TABLE tb_counsel_standard_item (
    COUNSEL_STD_ITEM_NO INT AUTO_INCREMENT PRIMARY KEY COMMENT '상담기준항목번호',
    COUNSEL_STD_NO      INT NOT NULL COMMENT '상담기준번호 (FK)',
    ITEM_NO             INT NOT NULL COMMENT '항목번호 (FK)',
    SORT_ORDER          INT DEFAULT 0 COMMENT '정렬순서',
    DEL_YN              CHAR(1) NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    INDEX idx_csi_std (COUNSEL_STD_NO),
    INDEX idx_csi_item (ITEM_NO)
) COMMENT '상담기준-항목매핑';
```

#### tb_counsel_record (상담기록)
```sql
CREATE TABLE tb_counsel_record (
    COUNSEL_REC_NO   INT AUTO_INCREMENT PRIMARY KEY COMMENT '상담기록번호',
    COUNSEL_STD_NO   INT          NOT NULL COMMENT '상담기준번호 (FK)',
    STDNT_NO         VARCHAR(20)  NOT NULL COMMENT '학생번호',
    ENROLL_NO        INT          COMMENT '수강정보번호',
    CNSL_STTUS_CD    VARCHAR(20)  NOT NULL DEFAULT '181001' COMMENT '상담상태코드 (181001:미신청, 181002:신청, 181003:완료)',
    CNSLR_ID         VARCHAR(20)  COMMENT '상담자ID',
    CNSLR_NM         VARCHAR(100) COMMENT '상담자명',
    CNSL_DT          VARCHAR(8)   COMMENT '상담일 (YYYYMMDD)',
    CFM_YN           CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '확정여부',
    CFM_DT           VARCHAR(8)   COMMENT '확정일 (YYYYMMDD)',
    DEL_YN           CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID      VARCHAR(20)  COMMENT '등록자',
    REG_DTTM         DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID      VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM         DATETIME     DEFAULT NOW() COMMENT '수정일시',
    INDEX idx_cr_std (COUNSEL_STD_NO),
    INDEX idx_cr_stdnt (STDNT_NO)
) COMMENT '상담기록';
```

#### tb_counsel_record_item (상담기록-항목 답변)
```sql
CREATE TABLE tb_counsel_record_item (
    COUNSEL_REC_ITEM_NO INT AUTO_INCREMENT PRIMARY KEY COMMENT '상담기록항목번호',
    COUNSEL_REC_NO      INT NOT NULL COMMENT '상담기록번호 (FK)',
    ITEM_NO             INT NOT NULL COMMENT '항목번호 (FK)',
    ANSWER_TEXT         TEXT COMMENT '답변내용',
    DEL_YN              CHAR(1) NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    INDEX idx_cri_rec (COUNSEL_REC_NO)
) COMMENT '상담기록-항목답변';
```

### 1.2 평가 관련

#### tb_eval_standard (평가기준)
```sql
CREATE TABLE tb_eval_standard (
    EVAL_STD_NO      INT AUTO_INCREMENT PRIMARY KEY COMMENT '평가기준번호',
    ATNLC_YEAR       VARCHAR(4)   NOT NULL COMMENT '수강연도',
    ATNLC_SEMSTR     VARCHAR(20)  NOT NULL COMMENT '수강학기코드',
    EVAL_SE_CD       VARCHAR(20)  COMMENT '평가구분코드 (학사운영/입학납부/시스템/기타)',
    EVAL_NM          VARCHAR(100) NOT NULL COMMENT '평가명',
    EVAL_BGN_DE      VARCHAR(14)  COMMENT '평가시작일시',
    EVAL_END_DE      VARCHAR(14)  COMMENT '평가종료일시',
    EVAL_STTUS_CD    VARCHAR(20)  NOT NULL DEFAULT '182001' COMMENT '평가상태코드 (182001:평가대기, 182002:평가중, 182003:평가종료)',
    ENROLL_NO        INT          COMMENT '수강정보번호 (FK → tb_enrollment_info)',
    REMARK           VARCHAR(500) COMMENT '비고',
    DEL_YN           CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID      VARCHAR(20)  COMMENT '등록자',
    REG_DTTM         DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID      VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM         DATETIME     DEFAULT NOW() COMMENT '수정일시',
    INDEX idx_eval_std_year (ATNLC_YEAR, ATNLC_SEMSTR)
) COMMENT '평가기준';
```

#### tb_eval_item (평가항목)
```sql
CREATE TABLE tb_eval_item (
    ITEM_NO          INT AUTO_INCREMENT PRIMARY KEY COMMENT '항목번호',
    ITEM_NM          VARCHAR(200) NOT NULL COMMENT '항목명',
    ITEM_SCORE       INT          DEFAULT 0 COMMENT '배점',
    ITEM_TYPE_CD     VARCHAR(20)  COMMENT '항목유형코드',
    ITEM_CATEGORY_CD VARCHAR(20)  COMMENT '항목카테고리코드 (자가평가/강사평가/행정지원)',
    ITEM_DESC        VARCHAR(500) COMMENT '항목설명',
    DEL_YN           CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID      VARCHAR(20)  COMMENT '등록자',
    REG_DTTM         DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID      VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM         DATETIME     DEFAULT NOW() COMMENT '수정일시'
) COMMENT '평가항목';
```

#### tb_eval_standard_item (평가기준-항목 매핑)
```sql
CREATE TABLE tb_eval_standard_item (
    EVAL_STD_ITEM_NO INT AUTO_INCREMENT PRIMARY KEY COMMENT '평가기준항목번호',
    EVAL_STD_NO      INT NOT NULL COMMENT '평가기준번호 (FK)',
    ITEM_NO          INT NOT NULL COMMENT '항목번호 (FK)',
    SORT_ORDER       INT DEFAULT 0 COMMENT '정렬순서',
    DEL_YN           CHAR(1) NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    INDEX idx_esi_std (EVAL_STD_NO),
    INDEX idx_esi_item (ITEM_NO)
) COMMENT '평가기준-항목매핑';
```

#### tb_eval_record (평가기록)
```sql
CREATE TABLE tb_eval_record (
    EVAL_REC_NO      INT AUTO_INCREMENT PRIMARY KEY COMMENT '평가기록번호',
    EVAL_STD_NO      INT          NOT NULL COMMENT '평가기준번호 (FK)',
    ENROLL_NO        INT          NOT NULL COMMENT '수강정보번호 (FK)',
    STDNT_NO         VARCHAR(20)  NOT NULL COMMENT '학생번호',
    EVAL_STTUS_CD    VARCHAR(20)  NOT NULL DEFAULT '183001' COMMENT '평가상태 (183001:대기, 183002:완료)',
    EVAL_DT          VARCHAR(8)   COMMENT '평가일 (YYYYMMDD)',
    CFM_YN           CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '확정여부',
    DEL_YN           CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID      VARCHAR(20)  COMMENT '등록자',
    REG_DTTM         DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID      VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM         DATETIME     DEFAULT NOW() COMMENT '수정일시',
    INDEX idx_er_std (EVAL_STD_NO),
    INDEX idx_er_enroll (ENROLL_NO),
    INDEX idx_er_stdnt (STDNT_NO)
) COMMENT '평가기록';
```

#### tb_eval_record_item (평가기록-항목 답변)
```sql
CREATE TABLE tb_eval_record_item (
    EVAL_REC_ITEM_NO INT AUTO_INCREMENT PRIMARY KEY COMMENT '평가기록항목번호',
    EVAL_REC_NO      INT NOT NULL COMMENT '평가기록번호 (FK)',
    ITEM_NO          INT NOT NULL COMMENT '항목번호 (FK)',
    ANSWER_TEXT      TEXT COMMENT '답변내용 (서술형)',
    ANSWER_OPTION_CD VARCHAR(20) COMMENT '답변옵션코드 (선택형)',
    DEL_YN           CHAR(1) NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    INDEX idx_eri_rec (EVAL_REC_NO)
) COMMENT '평가기록-항목답변';
```

## 2. 테이블 관계

```
[상담]
tb_counsel_standard
  ├── tb_counsel_standard_item → tb_counsel_item
  └── tb_counsel_record → tb_counsel_record_item
        └── STDNT_NO → tb_student_information

[평가]
tb_eval_standard
  ├── ENROLL_NO → tb_enrollment_info → tb_lecture → tb_course
  ├── tb_eval_standard_item → tb_eval_item
  └── tb_eval_record → tb_eval_record_item
        └── STDNT_NO → tb_student_information
```

## 3. 상태코드

| 분류 | 코드그룹 | 코드 | 값 | 설명 |
|------|----------|------|------|------|
| 상담기준상태 | 180 | 180001 | 상담대기 | 기간 내 |
| 상담기준상태 | 180 | 180002 | 상담종료 | 완료/기간종료 |
| 상담수강생상태 | 181 | 181001 | 상담미신청 | 미신청 |
| 상담수강생상태 | 181 | 181002 | 상담신청 | 신청완료 |
| 상담수강생상태 | 181 | 181003 | 상담완료 | 상담작성완료 |
| 평가기준상태 | 182 | 182001 | 평가대기 | — |
| 평가기준상태 | 182 | 182002 | 평가중 | — |
| 평가기준상태 | 182 | 182003 | 평가종료 | — |
| 평가수강생상태 | 183 | 183001 | 평가대기 | — |
| 평가수강생상태 | 183 | 183002 | 평가완료 | — |

## 4. 비즈니스 규칙

### 4.1 상담
- 상담기준 등록 시 대상 수강생은 해당 연도+학기 수강생 전체 자동 연결
- 상담작성 시 CNSL_STTUS_CD: 181002(신청) → 181003(완료) 전환
- 확정(CFM_YN='Y')된 상담은 수정 불가
- 강사는 본인 담당 수강생만 접근 가능

### 4.2 평가
- 평가기준은 enrollment(수강정보)와 연결
- 대상 수강생은 해당 enrollment의 수강생배정(tb_student_enrollment) 기반
- 평가결과 집계: 항목별 선택형 옵션 카운트 + 서술형 답변 목록
- 확정된 평가는 수정 불가
