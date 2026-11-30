# Starship 프롬프트와 폰트

Starship과 Nerd Font를 Homebrew로 설치한다. 저장소의 `starship.toml`을 `~/.config/`에 복사하고, `~/.zshrc` 맨 끝에 `starship init`을 넣는다.

## 설치할 것

| 항목 | 설치 명령 | 확인 방법 |
| --- | --- | --- |
| Starship | `brew install starship` | `command -v starship` |
| JetBrains Mono Nerd Font | `brew install --cask font-jetbrains-mono-nerd-font` | `brew list --cask font-jetbrains-mono-nerd-font` |
| 설정 파일 | `assets/starship/starship.toml` → `~/.config/starship.toml` 복사 | 파일이 있는지, 저장소 파일과 같은지 (`cmp`) |

Gruvbox Rainbow의 구간 화살표와 OS·git·언어 아이콘은 Nerd Font 전용 문자라서 폰트가 꼭 필요하다. 폰트가 없으면 네모(□)로 보인다.

## 설정 파일 (`starship.toml`)

공식 프리셋 `gruvbox-rainbow`에 한 가지를 더했다.

| 바꾼 곳 | 내용 | 이유 |
| --- | --- | --- |
| `format`의 `$time\` 앞 | `$cmd_duration\` 추가 | 프리셋에는 명령 실행 시간이 없다 |
| `[line_break]` 앞 | `[cmd_duration]` 섹션 추가 (2초 이상, `took 3s`처럼 노란 글자, 시간 구간과 같은 배경) | 빌드·테스트처럼 오래 걸린 명령의 시간을 보려고 |

### 복사 규칙

- `~/.config/starship.toml`이 없으면 `mkdir -p ~/.config` 후 복사한다.
- 있는데 저장소 파일과 같으면 건너뛴다.
- 있는데 내용이 다르면 `diff`로 차이를 보여 주고 어느 쪽을 쓸지 묻는다. 사용자가 이 PC에서 직접 고친 내용일 수 있다. 이 PC에서 고친 내용을 앞으로도 쓰려면 저장소 파일에도 반영하자고 제안한다.
- 링크가 아니라 복사다. 저장소 파일을 고친 뒤 다른 PC에 반영하려면 이 스킬을 다시 실행한다.

### 이 파일을 고칠 때 주의할 점

구간 화살표(U+E0B0, U+E0B4, U+E0B6)와 아이콘은 Nerd Font 전용 문자(Private Use Area)다. 화면에서는 보이지 않거나 다른 글자로 보일 수 있다. 이 문자가 들어간 줄을 Edit의 `old_string`에 넣으면 일치하지 않아서 실패한다. `$time\`, `[line_break]`처럼 ASCII로만 된 줄을 기준으로 고친다.

## `~/.zshrc`에 넣을 줄

`assets/zsh/zshrc-snippet.zsh`의 "Starship 블록"을 `~/.zshrc` **맨 끝**에 Edit 도구로 추가한다. 이미 `starship init zsh`가 있으면 건너뛴다.

맨 끝에 두는 이유가 있다. 다른 도구의 설정(예: 가상환경 도구)이 프롬프트 변수(`PROMPT`, `precmd`)를 바꾸면 Starship 프롬프트가 덮어써진다. 마지막에 두면 Starship이 프롬프트를 최종적으로 정한다. `ZSH_THEME=""`도 함께 필요하다(`references/zsh.md`). Oh My Zsh 테마가 남아 있으면 두 프롬프트가 겹친다.

## 확인

```bash
zsh -i -c 'echo "STARSHIP_SHELL=$STARSHIP_SHELL"'
```

```bash
starship prompt --cmd-duration 3500 | grep -o 'took [0-9a-z]*'
```

```bash
time zsh -i -c exit
```

- **첫 번째 명령**: `zsh`가 나오면 Starship이 켜진 것이다.
- **두 번째 명령**: `took 3s`가 나오면 실행 시간 구간이 동작하는 것이다.
- **세 번째 명령**: 셸 시작 시간이다. 이 구성을 만든 PC에서는 0.18초였다.

`starship config`는 설정 파일을 편집기로 여는 명령이다. Claude Code에서 실행하면 편집기가 입력을 기다리다 멈추므로 확인용으로 쓰지 않는다.

## 결과 보고

- Starship 버전 (`starship --version`의 첫 줄)
- 폰트를 새로 설치했는지, 이미 있었는지
- `starship.toml`을 새로 복사했는지, 같아서 건너뛰었는지, 달라서 사용자가 골랐는지
- 위 확인 결과 세 가지
