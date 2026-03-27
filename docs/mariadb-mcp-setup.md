# MariaDB MCP 설치 및 설정 가이드

> Claude Code에서 개발 DB에 직접 접근하기 위한 MariaDB MCP 설정 방법

---

## 사전 준비

- Claude Code 설치 완료
- 개발 DB 접속 정보 (호스트, 포트, 계정, 비밀번호, DB명)

---

## 설치 원칙

| MCP | 설치 방식 | 이유 |
|-----|---------|------|
| Figma MCP | `--scope user` (전역) | 모든 프로젝트에서 공통 사용 |
| MariaDB MCP | 프로젝트 폴더에서 실행 | 프로젝트별 DB가 다를 수 있음 |

---

## 설치 명령어

해당 프로젝트 폴더로 이동 후 터미널에서 실행합니다.

```bash
cd /Users/duki/Documents/WORK/repo/kit-backend-admin

claude mcp add mariadb \
  -e MYSQL_HOST="개발DB주소" \
  -e MYSQL_PORT="3306" \
  -e MYSQL_USER="DB계정" \
  -e MYSQL_PASS="DB비밀번호" \
  -e MYSQL_DB="DB이름" \
  -e ALLOW_INSERT_OPERATION="false" \
  -e ALLOW_UPDATE_OPERATION="false" \
  -e ALLOW_DELETE_OPERATION="false" \
  -- npx -y @benborla29/mcp-server-mysql
```

> ⚠️ INSERT / UPDATE / DELETE는 모두 `false` — **조회(SELECT)만 가능하게 설정합니다.**

---

## KIT 프로젝트 기준

kit-admin-system은 kit-backend-admin 단일 DB를 사용합니다.

```bash
cd /Users/duki/Documents/WORK/repo/kit-backend-admin
claude mcp add mariadb -e MYSQL_HOST="..." ...
```

---

## 설치 확인

```bash
cd /Users/duki/Documents/WORK/repo/kit-backend-admin
claude

# 세션 안에서 확인
/mcp
```

아래처럼 표시되면 완료입니다.

```
mariadb · ✅ connected
```

---

## 설정 변경 시

```bash
# 기존 삭제
claude mcp remove mariadb

# 새 정보로 다시 추가
claude mcp add mariadb \
  -e MYSQL_HOST="새주소" \
  ...
  -- npx -y @benborla29/mcp-server-mysql
```

또는 프로젝트 폴더의 `.mcp.json` 파일을 직접 편집해도 됩니다.

---

## 주의사항

- MCP 설정은 `~/.claude.json`에 저장되므로 브랜치 변경에 영향받지 않습니다.
- `.mcp.json` 파일에 DB 접속 정보가 포함될 수 있으므로 `.gitignore`에 추가를 권장합니다.
  ```
  .mcp.json
  ```
- scope 미지정 시 기본값은 `local` (해당 프로젝트에서만 적용)
- Claude Code는 READ ONLY로 설정되어 있어 실수로 데이터를 변경할 수 없습니다.
