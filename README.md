# agent-skills
Claude Code와 AI 에이전트를 위한 재사용 가능한 스킬 모음

## 스킬 목록

| 스킬 | 기능 | 이렇게 요청하면 실행 |
| --- | --- | --- |
| `git-commit` | staged 변경을 분석해 한국어 커밋 메시지로 커밋. 의도가 다른 변경이 섞여 있으면 나누자고 제안 | "커밋해줘", "커밋 나눠서 해줘" |
| `git-pr` | 한국어 PR 생성, 커밋 이력에 맞는 머지 방식 추천과 머지, `gh` 설치·로그인 안내 | "PR 올려줘", "머지해줘" |
| `skill-install` | 이 저장소의 스킬을 `~/.claude/skills`에 심볼릭 링크로 설치·제거, 상태 확인 | "스킬 설치해줘", "스킬 설치 상태 보여줘" |
| `vscode-global` | VS Code 전역 설정: 마크다운 색상, 개인 도움말(`cmd+alt+h`), 단축키, 저장 시 자동 정렬 | "vscode 전역 설정해줘", "저장할 때 자동 정렬" |
| `terminal-setup` | macOS 터미널 환경: Oh My Zsh와 플러그인, Starship 프롬프트, Nerd Font, iTerm2 색 프로필, VS Code 터미널 글꼴 | "새 맥북 터미널 설정해줘", "터미널 설정 상태 확인해줘" |

## 스킬별 사용법

### git-commit

- 커밋할 파일을 `git add`로 올린 뒤 "커밋해줘"라고 요청합니다. staged 파일이 없으면 무엇을 올릴지 먼저 묻습니다.
- 메시지 형식은 다음과 같습니다.
  - 제목: `type(scope): 한국어 설명` 형식
  - 본문: `Why:`(변경 이유)와 `What:`(변경 내용)
  - 트레일러: `Refs`, `Follow-up` 등
- 나중에 `git log`만 봐도 변경 이유와 남은 작업을 알 수 있도록 이렇게 씁니다.

### git-pr

- 작업 브랜치에서 "PR 올려줘"라고 하면 push하고, 한국어 제목과 본문으로 PR을 만듭니다.
- "머지해줘"라고 하면 충돌과 CI를 확인합니다. 그다음 일반·스쿼시·리베이스 중 하나를 추천하고, 고른 방식으로 머지합니다.
- `gh`가 없거나 로그인되지 않았으면 설치·로그인 방법을 안내합니다.

### skill-install

- 이 저장소에서 "스킬 설치해줘"라고 하면 모든 스킬을 `~/.claude/skills`에 링크합니다. 스킬 하나만 설치할 수도 있습니다("vscode-global만 설치해줘").
- 복사가 아니라 링크라서 저장소에서 고친 내용이 바로 반영됩니다. 스킬을 새로 만들거나 이름을 바꿨을 때만 다시 설치합니다.
- 같은 이름의 기존 스킬이 있으면 확인을 받은 뒤 백업하고 바꿉니다.

### vscode-global

이 PC의 모든 VS Code 프로젝트에 적용되는 사용자 설정을 관리합니다. 기능만 골라서 요청할 수 있습니다.

| 기능 | 하는 일 | 요청 예시 |
| --- | --- | --- |
| 마크다운 | 제목·강조 색상(편집 화면 + Preview)과 마크다운 편집 설정 | "마크다운 색상 설정해줘" |
| 도움말 | `cmd+alt+h`로 여는 개인 도움말 설치, 단축키·명령어 추가 | "이 단축키 도움말에 적어줘" |
| 단축키 | 직접 정한 단축키 설치와 추가 | "이 단축키 전역에 추가해줘" |
| 자동 정렬 | 포매터 확장이 설치된 언어만 저장 시 정렬 | "format on save 설정해줘" |

기존 `settings.json`은 덮어쓰지 않고 필요한 키만 병합합니다. 기존 값과 다르면 바꾸기 전에 묻습니다.

### terminal-setup

- 새 맥북에서 "새 맥북 터미널 설정해줘"라고 하면 다음 순서로 설치합니다.
  1. 셸: Oh My Zsh, 플러그인 4개(zsh-completions, fzf-tab, zsh-autosuggestions, zsh-syntax-highlighting)
  2. 프롬프트: Starship(Gruvbox Rainbow + 명령 실행 시간), JetBrains Mono Nerd Font
  3. iTerm2: Gruvbox Dark 프로필
  4. VS Code 터미널: 글꼴 설정
- Homebrew와 iTerm2는 직접 설치해 두어야 합니다. 스킬은 설치되어 있는지만 확인합니다.
- `~/.zshrc`의 별칭·PATH 같은 개인 설정은 건드리지 않습니다. 테마·플러그인 관련 줄만 병합합니다.
- 끝나면 iTerm2에서 직접 해야 할 설정을 안내합니다. 예를 들어 Gruvbox 프로필을 기본 프로필로 지정하는 일입니다.

## 설치

```bash
git clone git@github.com:stdhsw/agent-skills.git
cd agent-skills
claude
```

Claude Code에서 "스킬 설치해줘"라고 요청합니다. `skill-install`은 이 저장소 안에서 바로 쓸 수 있어서, 설치하면 모든 스킬이 `~/.claude/skills`에 링크됩니다. 설치 후 새로 시작한 세션부터 어느 프로젝트에서든 쓸 수 있습니다.
