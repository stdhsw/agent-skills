# 추천 스킬 목록

이 저장소에 추가하면 좋을 스킬 후보를 정리한 문서입니다.
이 저장소에 있는 스킬(`git-commit`, `git-pr`, `skill-install`, `vscode-global`, `terminal-setup`)과 `~/.claude/skills`에 설치된 스킬(`nvim-helper`)을 기준으로 골랐습니다.
특정 언어에 묶인 스킬은 제외했습니다.

우선순위:
- **높음**: 지금 있는 스킬과 바로 연결되거나 자주 쓸 작업
- **보통**: 있으면 편하지만 급하지 않은 작업
- **낮음**: 필요해질 때 만들어도 되는 작업

---

## 만든 스킬

| 스킬 | 하는 일 | 상태 |
| --- | --- | --- |
| `git-commit` | Conventional Commits 형식의 한국어 제목, Why/What 본문, git 트레일러로 커밋 | 완성, 전역 설치됨 |
| `git-pr` | 한국어 PR 생성, 커밋 분석 기반 머지 방식 추천과 머지 (`github-pr-personal`을 대체) | 완성, 전역 설치됨 |
| `skill-install` | 이 저장소의 스킬을 `~/.claude/skills`에 심볼릭 링크로 설치·제거, 상태 확인 | 완성, 전역 설치됨 |
| `vscode-global` | VS Code 전역 설정: 마크다운 색상(편집 화면 + Preview, 도쿄 나이트)과 편집 설정, `cmd+alt+h` 개인 도움말 설치와 내용 관리, 직접 정한 단축키 7개 설치와 추가, 포매터가 설치된 언어(Go·Python·SQL·Shell·JSON·YAML)만 저장 시 자동 정렬 (`vscode-setup`과 `vscode-help`를 합침) | 완성, 전역 설치됨. 이 PC에 네 기능 모두 적용됨 |
| `terminal-setup` | macOS 터미널 환경: Homebrew·iTerm2 설치 확인, Oh My Zsh와 플러그인 4개(zsh-completions, fzf-tab, zsh-autosuggestions, zsh-syntax-highlighting), Starship(Gruvbox Rainbow + 실행 시간), JetBrains Mono Nerd Font, iTerm2 Gruvbox Dynamic Profile, VS Code 통합 터미널 글꼴, 적용 후 iTerm2 설정 안내 | 완성, 전역 설치됨. 새 맥북에서 실제로 실행해 보지는 않음 |

---

## 한눈에 보기

| 우선순위 | 스킬 이름 | 한 줄 설명 |
| --- | --- | --- |
| 높음 | `work-resume` | git 이력과 `Follow-up` 트레일러로 "어디까지 했는지" 정리 |
| 높음 | `vscode-project` | 프로젝트 `.vscode/` 설정: 창 색상, 제외 폴더, 추천 확장, 언어별 포맷터 |
| 보통 | `vscode-global` 확장 | 전역 편집기 공통 설정(끝 공백, 파일 끝 줄바꿈) 추가. 저장 시 정렬은 자동 정렬 기능으로 완료 |
| 보통 | `gitignore-init` | 언어와 도구를 감지해 `.gitignore` 생성·병합 |
| 보통 | `release-notes` | 커밋 이력으로 변경 내역과 릴리스 노트 작성 |
| 보통 | `readme-writer` | 프로젝트를 분석해 한국어 README 작성·갱신 |
| 낮음 | `makefile-init` | 빌드·테스트·린트 명령을 Makefile로 정리 |

---

## 높음

### `work-resume`

새 세션을 시작할 때 이전 작업 맥락을 빠르게 복원합니다.

- **하는 일**
  - 최근 커밋의 제목, `Why`, `What` 요약
  - `git log --grep '^Follow-up:'`로 남은 후속 작업 목록 추출
  - 커밋되지 않은 변경사항과 현재 브랜치 상태 정리
  - 다음에 할 일 제안
- **트리거 예시**: "어디까지 했지?", "이어서 작업하자", "지난번 작업 정리해줘", "남은 할 일 뭐야"
- **추천 이유**: 새 `git-commit` 스킬이 남기는 `Why`와 `Follow-up` 트레일러를 실제로 활용하는 짝꿍 스킬입니다. 커밋 형식을 정한 효과가 여기서 드러납니다.

### `vscode-project`

특정 프로젝트에만 적용하거나 팀과 공유할 설정을 프로젝트 `.vscode/`에 넣습니다. 전역 설정은 `vscode-global`이 맡습니다.

- **넣을 기능**
  - **창 색상**: 프로젝트마다 타이틀바와 상태바 색을 다르게 해서 창 여러 개를 구분 (프로젝트마다 달라야 하므로 전역이 아니라 이쪽)
  - **제외 폴더**: `files.exclude`, `search.exclude`로 `vendor`, `node_modules`, `dist` 숨기기
  - **추천 확장**: `.vscode/extensions.json` 생성
  - **언어 감지**: `package.json`, `pyproject.toml` 등을 보고 언어별 포맷터와 디버그 설정 추가
- **구조**: `vscode-global`과 같은 `references/<기능>.md` + `assets/<기능>/` 형식으로 만듭니다.
- **주의**: 마크다운 색상을 프로젝트에도 넣게 되면 팔레트를 `vscode-global`과 각자 복사본으로 두고, `CLAUDE.md`의 "함께 고치기" 목록에 추가합니다.

### `vscode-global` 확장

- **추가할 기능**: 끝 공백 제거, 파일 끝 줄바꿈 같은 편집기 공통 설정을 사용자 `settings.json`에 넣습니다. 저장 시 정렬은 자동 정렬 기능(`references/format.md`)으로 만들었습니다.
- **주의**: 마크다운은 줄 끝 공백 두 칸이 줄바꿈이므로 `[markdown]`에서는 끝 공백 제거를 끕니다.
- **추천 이유**: 혼자 쓰는 습관이라 모든 프로젝트에 같게 적용하는 편이 맞습니다.

---

## 보통

### `gitignore-init`

- **하는 일**: `package.json`, `pyproject.toml` 등을 보고 언어·OS·편집기에 맞는 `.gitignore`를 만들거나 기존 파일에 빠진 항목만 추가
- **트리거 예시**: "gitignore 만들어줘", "gitignore 정리", "이 파일 왜 커밋에 올라가?"
- **추천 이유**: 이 저장소에서도 직접 항목을 골라 만들었던 작업입니다. 섹션별로 고르는 방식을 그대로 스킬로 만들 수 있습니다.

### `release-notes`

- **하는 일**: 마지막 태그 이후 커밋을 type별로 묶어 변경 내역 작성. 다음 버전 번호(semver)를 제안하고, 승인하면 태그 생성
- **트리거 예시**: "릴리스 노트 써줘", "CHANGELOG 갱신", "다음 버전 뭐로 하지?"
- **추천 이유**: Conventional Commits 제목과 `Breaking-Change` 트레일러가 있으면 버전 판단(major/minor/patch)을 거의 자동으로 할 수 있습니다.

### `readme-writer`

- **하는 일**: 프로젝트 구조, 실행 방법, 설정 항목을 분석해 한국어 README 작성. 코드가 바뀐 뒤 README에서 어긋난 부분 찾기
- **트리거 예시**: "README 써줘", "README 최신화", "문서랑 코드 안 맞는 부분 찾아줘"
- **추천 이유**: 이 저장소의 README도 아직 한 줄뿐이라 스킬 목록과 설치 방법을 채울 때 바로 쓸 수 있습니다. 처음 계획했던 `skill-install`의 "README 스킬 목록 자동 갱신" 기능은 넣지 않았으므로, 이 스킬이 그 역할을 맡을 수 있습니다.

---

## 낮음

### `makefile-init`

- **하는 일**: `build`, `test`, `lint`, `run`, `clean` 타깃을 갖춘 Makefile 생성. 기존 스크립트 명령을 읽어 정리
- **트리거 예시**: "Makefile 만들어줘", "자주 쓰는 명령 정리해줘"

---

## 만들 때 공통으로 지킬 점

- **이름 규칙**: `<도구 또는 언어>-<동작 또는 범위>` 형식으로 짓습니다(`git-commit`, `vscode-global`).
- **구조**: 기능이 여러 개면 `SKILL.md`에는 흐름만 두고, 기능별 내용은 `references/`, 템플릿은 `assets/`에 둡니다.
- **역할 분리**: description에 겹치는 스킬과의 역할 구분을 적습니다. 예: "PR은 git-pr이 담당".
- **파일 수정 방식**: 기존 설정 파일은 덮어쓰지 않고 병합합니다. 수정은 Edit 도구로 해서 검토할 수 있게 합니다.
