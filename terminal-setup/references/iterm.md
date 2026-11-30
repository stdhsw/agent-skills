# iTerm2 프로필 (Gruvbox Dark + JetBrains Mono)

iTerm2의 **Dynamic Profile** 기능으로 Gruvbox Dark 색과 JetBrains Mono Nerd Font 글꼴이 든 `Gruvbox` 프로필을 추가한다. 이 스킬은 파일 하나를 넣는 데서 끝난다. 이 프로필을 기본값으로 지정하는 일은 사용자가 iTerm2에서 직접 하도록 마지막에 안내한다.

## 이 방식을 쓰는 이유

- iTerm2 설정 파일(`~/Library/Preferences/com.googlecode.iterm2.plist`)은 iTerm2가 실행 중일 때 메모리의 값으로 다시 덮어쓴다. 직접 고치면 바뀌지 않거나 다른 설정이 망가질 수 있다.
- Dynamic Profile은 iTerm2 공식 기능이다. 정해진 폴더에 JSON 파일을 넣으면 iTerm2가 실행 중에도 바로 읽어서 프로필 목록에 추가한다. 기존 프로필과 설정은 건드리지 않는다.
- 파일을 지우면 프로필도 사라져서 되돌리기 쉽다.

## 템플릿

`assets/iterm/gruvbox-profile.json`

| 키 | 값 |
| --- | --- |
| `Name` | `Gruvbox` |
| `Guid` | `terminal-setup-gruvbox-dark` (고정값. 다시 설치해도 프로필이 하나만 생긴다) |
| `Normal Font` | `JetBrainsMonoNFM-Regular 12` (JetBrains Mono Nerd Font Mono, 12pt) |
| `Use Non-ASCII Font` | `false` (아이콘도 Nerd Font로 그리게) |
| 색 27개 | [iTerm2-Color-Schemes](https://github.com/mbadolato/iTerm2-Color-Schemes)의 `Gruvbox Dark.itermcolors` 값을 소수 넷째 자리로 반올림 |

글꼴을 Mono 버전으로 고른 이유: 아이콘을 글자 한 칸 크기로 맞춰서 줄이 흐트러지지 않는다. 아이콘을 더 크게 보고 싶으면 사용자가 iTerm2에서 `JetBrainsMono Nerd Font`(Mono가 아닌 것)로 바꾸면 된다.

## 설치 절차

1. `~/Library/Application Support/iTerm2/DynamicProfiles/` 폴더가 없으면 만든다. 경로에 공백이 있으므로 따옴표로 감싼다.
2. 그 폴더에 `terminal-setup-gruvbox.json`이 있는지 확인한다.
   - 없으면 템플릿을 복사한다.
   - 있고 같으면 건너뛴다.
   - 있고 다르면 `diff`를 보여 주고 덮어쓸지 묻는다.
3. JSON이 올바른지 확인한다: `jq empty "<복사한 파일>"`. 종료 코드가 0이면 정상이다. 문법이 틀리면 iTerm2가 조용히 무시한다. macOS 15 이후에는 `/usr/bin/jq`가 기본으로 있다. 없으면 `brew install jq`로 설치한다. `plutil -lint`는 JSON을 검사하지 못하고, `plutil -convert`는 끝 쉼표 같은 오류를 통과시키므로 쓰지 않는다.
4. iTerm2가 실행 중이면 몇 초 안에 프로필 목록에 `Gruvbox`가 나타난다. 실행 중이 아니면 다음에 iTerm2를 열 때 읽는다.

```bash
mkdir -p "$HOME/Library/Application Support/iTerm2/DynamicProfiles"
```

```bash
cp assets/iterm/gruvbox-profile.json "$HOME/Library/Application Support/iTerm2/DynamicProfiles/terminal-setup-gruvbox.json"
```

## 스킬 적용 후 사용자에게 안내할 것

Dynamic Profile은 프로필을 **추가**만 한다. 새 창이 이 프로필로 열리게 하려면 사용자가 기본 프로필로 지정해야 한다. 스킬이 끝나면 아래 안내를 순서대로 보여 준다.

1. **iTerm2 설정 열기**: iTerm2에서 `Cmd + ,` → **Profiles** 탭으로 간다.
2. **기본 프로필로 지정**: 왼쪽 목록에서 **Gruvbox**를 고르고, 아래쪽 **Other Actions…** → **Set as Default**를 누른다. 목록에서 Gruvbox 앞에 별(★)이 붙으면 된 것이다.
3. **글꼴 확인 (선택)**: **Text** 탭의 **Font**가 `JetBrainsMono Nerd Font Mono`인지 본다. 아이콘을 더 크게 보고 싶으면 여기서 `JetBrainsMono Nerd Font`로 바꾼다. Dynamic Profile에서 온 값은 iTerm2 화면에서 바꾸면 그 PC에만 적용된다.
4. **새 창 열기**: 이미 열려 있는 창은 예전 프로필 그대로다. `Cmd + N`이나 `Cmd + T`로 새 창·탭을 열면 Gruvbox로 열린다.
5. **이전 프로필 정리 (선택)**: 새 맥북에 처음부터 있던 `Default` 프로필은 지워도 되고 남겨도 된다. 서버 접속용 프로필을 만들 때는 Gruvbox를 복제(**Other Actions… → Duplicate Profile**)하면 색과 글꼴이 그대로 따라온다.
6. **Claude Code 줄바꿈 (선택)**: iTerm2에서 Claude Code를 쓴다면 Claude Code 안에서 `/terminal-setup`을 한 번 실행한다. 그러면 `Shift + Enter`로 줄바꿈할 수 있다.

화면에 네모(□)나 물음표가 보이면 3번의 글꼴을 확인하라고 덧붙인다.

## 제거

```bash
rm "$HOME/Library/Application Support/iTerm2/DynamicProfiles/terminal-setup-gruvbox.json"
```

Gruvbox를 기본 프로필로 지정해 두었다면, 파일을 지우기 전에 다른 프로필을 기본값으로 바꾸라고 안내한다.

## 결과 보고

- 프로필 파일을 새로 넣었는지, 같아서 건너뛰었는지
- `jq empty` 결과
- 위 "스킬 적용 후 사용자에게 안내할 것" 전체
