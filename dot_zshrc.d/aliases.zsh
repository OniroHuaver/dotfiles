# Better ls (if exa is installed)
if command -v exa &> /dev/null; then
  alias ls="exa --icons"
  alias ll="exa -l --icons"
  alias la="exa -la --icons"
  alias lt="exa --tree --level=2 --icons"
fi

# Better cat (if bat is installed)
if command -v bat &> /dev/null; then
  alias cat="bat"
fi

# Quick config edit
alias zshconfig="$EDITOR ~/.zshrc"
alias helixconfig="$EDITOR ~/.config/helix/config.toml"
alias gitconfig="$EDITOR ~/.gitconfig"

# Update Oh My Zsh
alias update-omz="cd \$ZSH && git pull"

# Git clone with proxy (for China)
alias git-clone-gh="git clone https://ghproxy.cn/https://github.com"