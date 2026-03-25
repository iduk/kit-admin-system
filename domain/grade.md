# Domain: 성적관리 (Grade)

> 최종 수정: 2026-03-25 13:00

## 1. 테이블 구조

### 1.1 tb_grade_standard (성적기준)

```sql
CREATE TABLE tb_grade_standard (
    GRADE_STANDARD_NO INT AUTO_INCREMENT PRIMARY KEY COMMENT '성적기준번호',
    ATNLC_YEAR       VARCHAR(4)   NOT NULL COMMENT '수강연도',
    ATNLC_SEMSTR     VARCHAR(20)  NOT NULL COMMENT '수강학기코드',
    LCTRE_LANG_CD    VARCHAR(20)  NOT NULL COMMENT '수강언어코드',
    LCTRE_PURP_CD    VARCHAR(20)  NOT NULL COMMENT '수강목적코드',
    LCTRE_GRADE_CD   VARCHAR(20)  NOT NULL COMMENT '수강급수코드',
    ATTNDNC_SCORE    INT          NOT NULL DEFAULT 0 COMMENT '출석 배점',
    MIDTERM_SCORE    INT          NOT NULL DEFAULT 0 COMMENT '중간고사 배점',
    FNLEXAM_SCORE    INT          NOT NULL DEFAULT 0 COMMENT '기말고사 배점',
    TASK_SCORE       INT          NOT NULL DEFAULT 0 COMMENT '과제및태도 배점',
    TOPIK_SCORE      INT          NOT NULL DEFAULT 0 COMMENT '모의토픽 배점',
    TOTAL_SCORE      INT          NOT NULL DEFAULT 0 COMMENT '총점 (5개 배점 합산)',
    PASS_ATTNDNC     INT          NOT NULL DEFAULT 0 COMMENT '통과기준출석 (%)',
    PASS_SCORE       INT          NOT NULL DEFAULT 0 COMMENT '통과기준점',
    DEL_YN           CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID      VARCHAR(20)  COMMENT '등록자',
    REG_DTTM         DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID      VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM         DATETIME     DEFAULT NOW() COMMENT '수정일시',
    UNIQUE INDEX idx_grade_std_unique (ATNLC_YEAR, ATNLC_SEMSTR, LCTRE_LANG_CD, LCTRE_PURP_CD, LCTRE_GRADE_CD, DEL_YN)
) COMMENT '성적기준';
```

### 1.2 tb_student_grade (학생성적)

```sql
CREATE TABLE tb_student_grade (
    STUDENT_GRADE_NO  INT AUTO_INCREMENT PRIMARY KEY COMMENT '학생성적번호',
    ENROLL_NO         INT          NOT NULL COMMENT '수강정보번호 (FK -> tb_enrollment_info)',
    STDNT_NO          VARCHAR(20)  NOT NULL COMMENT '학생번호',
    ATTNDNC_SCORE     INT          COMMENT '출석 점수',
    MIDTERM_SCORE     INT          COMMENT '중간고사 점수',
    FNLEXAM_SCORE     INT          COMMENT '기말고사 점수',
    TASK_SCORE        INT          COMMENT '과제및태도 점수',
    TOPIK_SCORE       INT          COMMENT '모의토픽 점수',
    TOTAL_SCORE       INT          COMMENT '총점 (5개 합산)',
    PASS_YN           CHAR(1)      COMMENT '통과여부 (Y/N)',
    DEL_YN            CHAR(1)      NOT NULL DEFAULT 'N' COMMENT '삭제여부',
    REG_USER_ID       VARCHAR(20)  COMMENT '등록자',
    REG_DTTM          DATETIME     DEFAULT NOW() COMMENT '등록일시',
    MOD_USER_ID       VARCHAR(20)  COMMENT '수정자',
    MOD_DTTM          DATETIME     DEFAULT NOW() COMMENT '수정일시',
    UNIQUE INDEX idx_student_grade_unique (ENROLL_NO, STDNT_NO, DEL_YN),
    INDEX idx_student_grade_enroll (ENROLL_NO),
    INDEX idx_student_grade_stdnt (STDNT_NO)
) COMMENT '학생성적';
```

## 2. 테이블 관계

```
tb_grade_standard
  └─ 연도+학기+언어+목적+급수 조합으로 기준 매칭

tb_student_grade
  ├─ ENROLL_NO → tb_enrollment_info.ENROLL_NO (수강정보)
  └─ STDNT_NO → tb_student.STDNT_NO (학생)

tb_enrollment_info
  └─ LECTURE_NO → tb_lecture (강좌) → COURSE_NO → tb_course (교과)
```

## 3. 비즈니스 규칙

### 3.1 성적기준 (tb_grade_standard)
- 연도+학기+언어+목적+급수 조합은 유일해야 함
- TOTAL_SCORE = ATTNDNC_SCORE + MIDTERM_SCORE + FNLEXAM_SCORE + TASK_SCORE + TOPIK_SCORE
- 사용 중인 기준(학생성적이 존재하는)은 삭제 불가

### 3.2 학생성적 (tb_student_grade)
- TOTAL_SCORE = ATTNDNC_SCORE + MIDTERM_SCORE + FNLEXAM_SCORE + TASK_SCORE + TOPIK_SCORE (NULL 제외)
- PASS_YN 판정 로직:
  - 통과: (학생출석률 >= 통과기준출석) AND (총점 >= 통과기준점)
  - 미통과: 위 조건 불충족
  - 미입력 항목이 있으면 PASS_YN = NULL

### 3.3 권한
- 성적기준관리: 행정 담당자
- 성적처리(행정): 행정 담당자 — 모든 강좌/분반 접근
- 성적처리(강사): 강사 — 본인 담당 강좌/분반만
- 성적정보조회: 행정 담당자 (읽기 전용)

## 4. 상태코드

| 분류 | 코드 | 값 | 설명 |
|------|------|------|------|
| 통과여부 | PASS_YN | Y | 통과 |
| 통과여부 | PASS_YN | N | 미통과 |
