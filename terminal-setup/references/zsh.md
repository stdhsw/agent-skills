# Oh My Zsh와 플러그인

Oh My Zsh를 설치하고, 플러그인 네 개와 fzf를 받고, `~/.zshrc`에 Oh My Zsh 블록을 병합한다. 프롬프트 줄(`starship init`)은 `references/prompt.md`가 맡는다.

## 설치할 것

`$ZSH_CUSTOM`은 `${ZSH_CUSTOM:-~/.oh-my-zsh/custom}`을 줄인 표기다.

| 항목 | 설치 위치 | 불러오는 방법 | 확인 방법 |
| --- | --- | --- | --- |
| Oh My Zsh | `~/.oh-my-zsh/` | - | `[ -d ~/.oh-my-zsh ]` |
| fzf | Homebrew (`brew install fzf`) | fzf-tab이 실행 | `command -v fzf` |
| zsh-completions | `$ZSH_CUSTOM/plugins/zsh-completions` | `fpath`에 추가 (**plugins 목록에 넣지 않음**) | 폴더가 있는지 |
| fzf-tab | `$ZSH_CUSTOM/plugins/fzf-tab` | plugins 목록 | 폴더가 있는지 |
| zsh-autosuggestions | `$ZSH_CUSTOM/plugins/zsh-autosuggestions` | plugins 목록 | 폴더가 있는지 |
| zsh-syntax-highlighting | `$ZSH_CUSTOM/plugins/zsh-syntax-highlighting` | plugins 목록 | 폴더가 있는지 |

- **zsh-completions**: zsh에 기본으로 없는 명령의 `Tab` 자동완성 정의를 추가한다.
- **fzf-tab**: `Tab` 자동완성 목록을 fzf 검색 창으로 바꾼다. 후보를 글자로 좁히고 미리보기도 볼 수 있다. `fzf` 프로그램이 있어야 동작한다.
- **zsh-autosuggestions**: 이전에 입력한 명령을 회색으로 미리 보여 준다.
- **zsh-syntax-highlighting**: 입력 중인 명령에 색을 입힌다.
- 이미 있는 항목은 건너뛰고 "이미 설치됨"으로 보고한다.

## 설치 절차

### 1. 기본 셸 확인

```bash
echo $SHELL
```

macOS는 기본 셸이 zsh다. `/bin/zsh`가 아니면 `chsh -s /bin/zsh`를 안내만 한다. 비밀번호를 물어보는 명령이고 로그인 셸을 바꾸는 일이라 직접 실행하지 않는다.

### 2. Oh My Zsh 설치

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended --keep-zshrc
```

- `--unattended`: 기본 셸 변경 질문을 하지 않고, 설치가 끝나도 새 zsh를 띄우지 않는다. 띄우면 Claude Code의 셸이 멈춘다.
- `--keep-zshrc`: 기존 `~/.zshrc`를 덮어쓰지 않는다. 사용자가 쌓아 온 설정을 지키려는 옵션이다. 파일이 없으면 Oh My Zsh 템플릿으로 새로 만든다.
- 공식 저장소(`ohmyzsh/ohmyzsh`)의 스크립트만 쓴다. 다른 곳에서 받은 설치 스크립트는 실행하지 않는다.

### 3. fzf 설치

```bash
brew install fzf
```

fzf-tab은 fzf를 불러서 목록을 보여 준다. fzf가 없으면 `Tab`을 눌러도 아무 목록이 나오지 않는다.

### 4. 플러그인 받기

```bash
git clone --depth 1 https://github.com/zsh-users/zsh-completions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-completions
```

```bash
git clone --depth 1 https://github.com/Aloxaf/fzf-tab ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/fzf-tab
```

```bash
git clone --depth 1 https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
```

```bash
git clone --depth 1 https://github.com/zsh-users/zsh-syntax-highlighting ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
```

`--depth 1`은 최신 커밋만 받아서 빠르다. 나중에 업데이트하려면 해당 폴더에서 `git pull`을 실행한다.

## `~/.zshrc` 병합 규칙

템플릿은 `assets/zsh/zshrc-snippet.zsh`다. 이 파일을 통째로 붙이지 않는다. `~/.zshrc`를 Read로 읽은 뒤 아래 항목별로 Edit 도구로 고친다. 스크립트로 파일을 다시 쓰면 사용자가 무엇이 바뀌었는지 검토할 수 없기 때문이다.

| 항목 | 원하는 값 | 기존 파일에 없을 때 | 기존 파일에 다른 값이 있을 때 |
| --- | --- | --- | --- |
| `export ZSH=` | `"$HOME/.oh-my-zsh"` | `source $ZSH/oh-my-zsh.sh` 위에 추가 | 경로가 다르면 묻는다 |
| `ZSH_THEME=` | `""` | `export ZSH` 아래에 추가 | `robbyrussell`(설치 기본값)은 바로 바꾼다. 그 밖의 테마는 바꿔도 되는지 묻는다 |
| `plugins=(...)` | `git`, `fzf-tab`, `zsh-autosuggestions`, `zsh-syntax-highlighting` 포함 | `source` 위에 추가 | 빠진 플러그인만 추가하고, 사용자가 넣은 다른 플러그인은 그대로 둔다. 순서가 아래 규칙과 다르면 바꿔도 되는지 묻는다 |
| `fpath+=.../zsh-completions/src` | 한 번만 | `plugins=(...)` 아래, `source` 위에 추가 | 이미 있으면 건너뛴다 |
| `source $ZSH/oh-my-zsh.sh` | 한 번만 | 위 줄들 아래에 추가 | 두 번 있으면 알리고 묻는다 |

- **플러그인 순서**: `git fzf-tab zsh-autosuggestions zsh-syntax-highlighting` 순서로 둔다.
  - `fzf-tab`은 `compinit` 다음에, 위젯을 감싸는 플러그인(zsh-autosuggestions 등)보다 앞에 불러와야 한다고 공식 문서가 안내한다. Oh My Zsh는 `compinit`을 실행한 뒤 plugins 목록을 불러오므로, 목록에서 autosuggestions보다 앞에 두면 된다.
  - `zsh-syntax-highlighting`은 목록 맨 끝에 둔다. 다른 플러그인이 등록한 위젯까지 색을 입히려면 마지막에 불러와야 한다고 공식 문서가 권장한다.
- **zsh-completions는 plugins 목록에 넣지 않는다**: 공식 문서는 Oh My Zsh 플러그인으로 넣으면 자동완성 캐시(`.zcompdump`)가 불필요하게 다시 만들어지는 문제가 있다고 안내한다. 대신 `source $ZSH/oh-my-zsh.sh` **앞에서** `fpath`에 `src` 폴더를 더한다. 공식 문서 예시에는 `autoload -U compinit && compinit` 줄도 있다. 하지만 Oh My Zsh가 `source` 안에서 `compinit`을 직접 실행하므로 이 줄은 넣지 않는다. 넣으면 `compinit`이 두 번 실행되어 셸이 느리게 열린다.
- **자동완성 캐시**: Oh My Zsh는 `fpath`가 바뀐 것을 감지하면 자동완성 캐시(`~/.zcompdump-<호스트>-<zsh 버전>`)를 스스로 다시 만든다. 그래서 보통은 따로 할 일이 없다. 이미 쓰던 PC에 넣었을 때 실제로 그렇게 동작하는 것을 확인했다. 새 셸에서도 새 자동완성이 나오지 않을 때만 `rm -f ~/.zcompdump*`를 사용자에게 안내한다. Claude Code의 안전 검사가 홈 폴더에서 와일드카드로 지우는 명령을 막을 수 있어서, 직접 실행하지 않고 안내만 한다.
- **설치 확인**: 새 셸에서 `bindkey '^I'`가 `fzf-tab-complete`를 가리키면 fzf-tab이 켜진 것이다. `${_comps[age]}`처럼 zsh-completions에만 있는 명령의 자동완성이 등록되어 있으면 `fpath` 설정이 동작하는 것이다.
- **개인 설정은 건드리지 않는다**: 별칭, PATH, 도구별 자동완성(kubectl, direnv 등)은 이 스킬의 범위가 아니다. 그대로 둔다.
- **이전 프롬프트의 흔적**: Powerlevel10k의 Instant Prompt 블록(`p10k-instant-prompt`)이나 `source ~/.p10k.zsh`가 있으면 Starship과 충돌한다. 발견하면 위치를 보여 주고 지워도 되는지 묻는다.

## 결과 보고

- Oh My Zsh, fzf, 플러그인 네 개: 새로 설치했는지, 이미 있었는지
- `~/.zshrc`에서 바꾼 줄 (diff 형식)
- 기본 셸이 zsh가 아니어서 안내만 했다면 그 내용
