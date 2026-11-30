# VS Code 통합 터미널 글꼴

VS Code 통합 터미널도 같은 `~/.zshrc`를 읽어서 Oh My Zsh, 플러그인, Starship이 그대로 켜진다. 하지만 글꼴은 iTerm2 프로필이 아니라 **VS Code 자체 설정**을 쓴다. Nerd Font를 지정하지 않으면 Starship의 아이콘과 구간 화살표가 네모(□)로 깨진다. 그래서 프롬프트가 적용되지 않은 것처럼 보인다.

이 기능은 사용자 `settings.json`에 터미널 글꼴 한 줄만 넣는다. 마지막 단계로 진행하는 이유는 폰트가 프롬프트 단계에서 설치되기 때문이다.

## 범위

| 맡는 것 | 맡지 않는 것 |
| --- | --- |
| `terminal.integrated.fontFamily` 한 키 | 편집기 글꼴, 색 테마, 마크다운·단축키·자동 정렬 같은 다른 VS Code 설정 (`vscode-global`의 몫) |

터미널 프롬프트를 제대로 보이게 하는 일이라 이 스킬이 맡는다. VS Code 편집 환경 전체는 `vscode-global`이 맡는다.

## 템플릿

`assets/vscode/settings.json`

```jsonc
{
  // 통합 터미널: Starship 아이콘을 그리려면 Nerd Font가 필요 (iTerm2와 같은 글꼴)
  "terminal.integrated.fontFamily": "JetBrainsMono Nerd Font Mono"
}
```

값은 iTerm2 Dynamic Profile(`assets/iterm/gruvbox-profile.json`)과 같은 글꼴이다. 여기에는 글꼴 패밀리 이름을 쓴다. iTerm2 프로필에는 PostScript 이름(`JetBrainsMonoNFM-Regular`)을 쓴다.

## 설치 절차

1. **VS Code 확인**: 사용자 설정 폴더 `~/Library/Application Support/Code/User/`가 있는지 본다.
   - 없으면 VS Code를 쓰지 않거나 한 번도 실행하지 않은 것이다. 이 단계는 건너뛰고 "VS Code가 없어 건너뜀"으로 보고한다. 설치하라고 권하지 않는다.
   - `Code - Insiders` 폴더도 있으면 어느 쪽에 넣을지 묻는다.
2. **설정 파일 읽기**: `settings.json`을 Read로 읽는다. 파일이 없으면 템플릿 내용으로 Write해서 새로 만든다.
3. **병합**: 아래 규칙대로 Edit 도구로 고친다. 이 파일은 JSONC(주석과 끝 쉼표 허용)다. 일반 JSON 도구로 읽고 다시 쓰면 사용자가 넣은 주석이 사라지므로 스크립트로 고치지 않는다.
4. **확인**: 주석 줄을 뺀 뒤 `jq`로 값을 읽어 본다.

```bash
sed -E 's#^[[:space:]]*//.*##' "$HOME/Library/Application Support/Code/User/settings.json" | jq -e '."terminal.integrated.fontFamily"'
```

줄 중간의 주석이나 끝 쉼표가 있는 파일은 이 확인이 실패할 수 있다. 실패하면 오류 줄을 보고, 그 줄이 이번에 고친 곳인지 원래 있던 JSONC 문법인지 구분해서 알린다.

## 병합 규칙

| 기존 파일 상태 | 처리 |
| --- | --- |
| 키가 없음 | 마지막 항목 뒤에 쉼표를 붙이고 주석과 키를 추가한다 |
| 같은 값이 있음 | 건너뛴다 |
| 다른 글꼴이 있음 | 기존 값을 보여 주고 바꿀지 묻는다. 기존 값 뒤에 Nerd Font를 대체 글꼴로 이어 붙이는 방법(`"기존 글꼴, JetBrainsMono Nerd Font Mono"`)도 함께 제안한다. 기존 글꼴로 글자를 그리고, 없는 아이콘만 Nerd Font로 그린다 |

## 사용자에게 안내할 것

- 열려 있는 VS Code 터미널은 닫고 새로 연다(`` Ctrl + ` ``). 그러면 바뀐 글꼴이 확실히 적용된다.
- 터미널 배경과 ANSI 색은 VS Code 색 테마를 따른다. 그래서 iTerm2의 Gruvbox Dark와 다르게 보인다. Starship 프롬프트의 색 띠는 Starship이 직접 색을 정해서 그대로 나온다.

## 결과 보고

- 설정 폴더가 있었는지, 건너뛰었는지
- `settings.json`에서 바꾼 줄 (diff)
- 위 확인 명령 결과
