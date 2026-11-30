---
name: terminal-setup
description: >
  macOS 터미널 환경을 새 맥북에서도 똑같이 만드는 스킬. Homebrew와 iTerm2가 설치되어 있는지 먼저 확인하고(설치는 사용자가 한다),
  Oh My Zsh와 플러그인(zsh-completions, fzf-tab과 fzf, zsh-autosuggestions, zsh-syntax-highlighting), Starship 프롬프트(Gruvbox Rainbow 프리셋 + 명령 실행 시간),
  JetBrains Mono Nerd Font, iTerm2 Gruvbox Dark 프로필(Dynamic Profile)을 설치하고, 마지막으로 VS Code 통합 터미널 글꼴을 Nerd Font로 맞춘다. ~/.zshrc는 덮어쓰지 않고 테마·플러그인 관련 줄만 병합하며,
  끝나면 iTerm2에서 직접 해야 할 설정(기본 프로필 지정 등)을 안내한다.
  "새 맥북 터미널 설정해줘", "터미널 환경 세팅해줘", "새 PC에 터미널 설정 옮겨줘", "oh my zsh 설치해줘", "zsh 설정해줘",
  "starship 설치해줘", "zsh 플러그인 설치해줘", "fzf-tab 설정해줘", "자동완성 플러그인 넣어줘", "프롬프트 테마 적용해줘", "Gruvbox 테마 다시 적용해줘", "터미널 폰트 설정해줘", "iTerm2 색 테마 적용해줘", "vscode 터미널 아이콘이 깨져", "vscode 터미널에 starship이 안 보여",
  "터미널 설정 상태 확인해줘", "터미널 설정 다 되어 있는지 봐줘" 등을 요청할 때 사용하세요.
  셸·프롬프트·터미널 폰트·iTerm2 색 테마를 설치하거나 되살리는 맥락이면 적극적으로 사용하세요.
  별칭·PATH 같은 개인 셸 설정은 다루지 않고, VS Code 설정은 통합 터미널 글꼴 한 가지만 다루며 나머지는 vscode-global 스킬이 맡는다.
---

# Terminal Setup

macOS에서 쓰는 터미널 환경을 새 맥북에서도 한 번에 되살리는 스킬이다. 아래 구성이 기준이다.

| 구성 | 내용 |
| --- | --- |
| 터미널 | iTerm2 (사용자가 설치) |
| 패키지 관리자 | Homebrew (사용자가 설치) |
| 셸 | zsh + Oh My Zsh + zsh-completions, fzf-tab(fzf), zsh-autosuggestions, zsh-syntax-highlighting |
| 프롬프트 | Starship, Gruvbox Rainbow 프리셋 + 명령 실행 시간 |
| 폰트 | JetBrains Mono Nerd Font |
| 색·글꼴 프로필 | iTerm2 Dynamic Profile `Gruvbox` (Gruvbox Dark + JetBrainsMono Nerd Font Mono 12) |
| VS Code 터미널 | `terminal.integrated.fontFamily`를 같은 Nerd Font로 지정 |

## 한눈에 보기

| 기능 | 하는 일 | 상세 문서 | 템플릿 |
| --- | --- | --- | --- |
| 셸 | Oh My Zsh, fzf, 플러그인 네 개 설치, `~/.zshrc` 병합 | `references/zsh.md` | `assets/zsh/zshrc-snippet.zsh` |
| 프롬프트 | Starship과 Nerd Font 설치, `starship.toml` 복사, `starship init` 추가 | `references/prompt.md` | `assets/starship/starship.toml` |
| iTerm2 | Gruvbox Dynamic Profile 추가, 적용 후 직접 할 설정 안내 | `references/iterm.md` | `assets/iterm/gruvbox-profile.json` |
| VS Code 터미널 | 사용자 `settings.json`에 터미널 글꼴 병합 (VS Code가 있을 때만) | `references/vscode.md` | `assets/vscode/settings.json` |

## 작업 흐름

1. **사전 확인**: 아래 "사전 확인"의 두 가지를 본다. 하나라도 없으면 설치 방법을 안내하고 멈춘다.
2. **기능 고르기**: 요청한 기능만 다룬다. "새 맥북 터미널 설정해줘"처럼 범위를 말하지 않았으면 네 기능을 셸 → 프롬프트 → iTerm2 → VS Code 터미널 순서로 모두 진행한다. 이 순서를 지키는 이유가 있다. 프롬프트는 Oh My Zsh 설정(`ZSH_THEME=""`)에 기대고, iTerm2와 VS Code 터미널 글꼴은 프롬프트 단계에서 설치한 Nerd Font에 기댄다.
3. **상태 확인**: 기능마다 이미 설치된 것은 건너뛴다. "터미널 설정 상태 확인해줘"처럼 확인만 요청했으면 아무것도 바꾸지 않고 아래 "결과 보고" 표만 채워서 보여 준다.
4. **상세 문서대로 진행**: 해당 기능의 상세 문서를 읽고 그 절차를 따른다.
5. **결과 보고와 안내**: 아래 "결과 보고"를 보여 준다. 진행한 기능의 안내도 이어서 보여 준다. iTerm2는 `references/iterm.md`의 "스킬 적용 후 사용자에게 안내할 것", VS Code 터미널은 `references/vscode.md`의 "사용자에게 안내할 것"이다.

## 사전 확인

| 확인 대상 | 방법 | 없을 때 안내할 설치 방법 |
| --- | --- | --- |
| Homebrew | `command -v brew` | [brew.sh](https://brew.sh)의 설치 명령. 설치 후 안내에 나오는 `eval "$(/opt/homebrew/bin/brew shellenv)"`를 `~/.zprofile`에 넣는 단계까지 해야 한다 |
| iTerm2 | `[ -d /Applications/iTerm.app ]` | `brew install --cask iterm2` 또는 [iterm2.com](https://iterm2.com)에서 받기 |

이 두 가지는 사용자가 직접 설치하기로 정했다. 시스템 전체에 영향을 주고 비밀번호를 물어보기 때문에 스킬이 설치하지 않는다.

`brew`가 PATH에 없지만 `/opt/homebrew/bin/brew`(Apple Silicon)나 `/usr/local/bin/brew`(Intel)가 있으면, 설치는 됐고 `~/.zprofile` 설정만 빠진 것이다. 그 단계만 안내한다.

## 설정 파일을 고치는 방식

- `~/.zshrc`는 사용자가 쌓아 온 개인 설정(별칭, PATH, 도구별 자동완성)이 함께 들어 있는 파일이다. 덮어쓰지 않는다. Read로 읽고, 이 스킬이 맡은 줄(Oh My Zsh 블록, 테마, 플러그인, zsh-completions `fpath`, `starship init`)만 Edit 도구로 고친다. 스크립트로 파일을 다시 쓰면 무엇이 바뀌었는지 사용자가 검토할 수 없기 때문이다.
- 기존 값과 다르면 바꾸기 전에 묻는다. 예외는 `references/zsh.md`에 적은 경우(Oh My Zsh 설치 기본 테마 `robbyrussell`)뿐이다.
- VS Code 사용자 `settings.json`도 JSONC라서 같은 방식으로 Edit 도구로 `terminal.integrated.fontFamily` 한 키만 병합한다.
- `starship.toml`과 iTerm2 프로필 JSON은 저장소 파일을 **복사**한다. 이미 있는데 내용이 다르면 `diff`를 보여 주고 어느 쪽을 쓸지 묻는다.
- 바꾼 파일은 결과 보고에서 diff 형식으로 보여 주고 검토를 받는다.

## 결과 보고

| 항목 | 보고 내용 |
| --- | --- |
| 사전 확인 | Homebrew·iTerm2 경로 |
| 셸 | Oh My Zsh, fzf, 플러그인 네 개: 새로 설치 / 이미 있음 |
| 프롬프트 | Starship 버전, 폰트, `starship.toml`: 새로 설치 / 이미 있음 / 사용자 선택 |
| iTerm2 | Dynamic Profile: 새로 추가 / 이미 있음, `jq empty` 결과 |
| VS Code 터미널 | 글꼴: 새로 추가 / 이미 같음 / 사용자 선택 / VS Code 없어 건너뜀 |
| `~/.zshrc`, VS Code `settings.json` | 바꾼 줄 (diff) |
| 확인 | 새 셸에서 Starship이 켜지는지, 실행 시간 구간이 나오는지, 셸 시작 시간 |

이어서 알린다.

- 이미 열려 있는 터미널 창에는 `exec zsh`를 실행하거나 새 탭을 열어야 바뀐 설정이 반영된다.
- iTerm2 기능을 진행했으면 `references/iterm.md`의 안내 1~6번을 그대로 보여 준다. 기본 프로필 지정은 사용자가 해야 끝나는 단계라 빠뜨리지 않는다.

## 하지 않는 일

- Homebrew, iTerm2 설치 (사전 확인 후 안내만 한다)
- 기본 셸 변경(`chsh`), `sudo`가 필요한 작업 (안내만 한다)
- `~/.zshrc`를 템플릿으로 덮어쓰기, 개인 설정(별칭, PATH, 도구 자동완성) 추가·수정
- iTerm2 설정 파일(`com.googlecode.iterm2.plist`)을 직접 고치기 (iTerm2가 덮어써서 망가질 수 있다)
- 기본 프로필 지정 같은 iTerm2 화면 설정 (안내만 한다)
- VS Code의 터미널 글꼴 외 설정(편집기 글꼴, 색 테마 등) 바꾸기 (`vscode-global`의 몫), VS Code 설치 권하기
- `starship config` 실행 (편집기를 열어서 Claude Code 셸이 멈춘다)
