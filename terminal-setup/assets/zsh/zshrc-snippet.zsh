# terminal-setup 스킬이 ~/.zshrc에 병합하는 블록
# 이 파일을 통째로 붙이지 않는다. references/zsh.md의 병합 규칙대로 항목별로 Edit 한다.

# ----- 1. Oh My Zsh 블록 (source $ZSH/oh-my-zsh.sh 보다 위) -----
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""    # 프롬프트는 Starship이 담당 (파일 맨 아래 starship init)
# fzf-tab은 autosuggestions보다 앞에, syntax-highlighting은 맨 끝에 둔다
plugins=(git fzf-tab zsh-autosuggestions zsh-syntax-highlighting)

# zsh-completions는 plugins에 넣지 않고 fpath에 더한다 (compinit은 oh-my-zsh가 실행)
fpath+=${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/zsh-completions/src

source $ZSH/oh-my-zsh.sh

# ----- 2. Starship 블록 (파일 맨 끝) -----
#################################################
# Starship 프롬프트 (설정: ~/.config/starship.toml)
# 다른 설정이 프롬프트를 덮어쓰지 않도록 맨 마지막에 둔다
#################################################
eval "$(starship init zsh)"
