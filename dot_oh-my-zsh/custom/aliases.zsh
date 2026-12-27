# Infrastructure Engineer - Custom Aliases and Functions
# Place this file at: ~/.oh-my-zsh/custom/aliases.zsh

# ============================================================================
# Directory Navigation
# ============================================================================

# Quick directory jumps
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'

# Desktop Projects
alias sd='cd ~/Desktop/shiva'
alias sk='cd ~/Desktop/kstore'
alias st='cd ~/Desktop/tso-server'
alias sn='cd ~/Desktop/nanoclaw'
alias sw='cd ~/Desktop/deepwiki'
alias sc='cd ~/Desktop/openclaw'
alias dd='cd ~/Desktop/dotfiles'

# Custom cd with project name completion
cd() {
  if [[ -z "$1" ]]; then
    builtin cd "$HOME"
    return
  fi

  case "$1" in
    s|shiva) builtin cd "$HOME/Desktop/shiva" ;;
    k|kstore) builtin cd "$HOME/Desktop/kstore" ;;
    t|tso|tso-server) builtin cd "$HOME/Desktop/tso-server" ;;
    n|nanoclaw) builtin cd "$HOME/Desktop/nanoclaw" ;;
    w|deepwiki) builtin cd "$HOME/Desktop/deepwiki" ;;
    c|openclaw) builtin cd "$HOME/Desktop/openclaw" ;;
    d|dotfiles) builtin cd "$HOME/Desktop/dotfiles" ;;
    *) builtin cd "$@" ;;
  esac
}

# Jump to last directory
alias cd-='cd -'

# ============================================================================
# File Operations
# ============================================================================

# Safe move (interactive)
alias mv='mv -i'

# Safe copy (interactive)
alias cp='cp -i'

# List with colors (prefer lsd, fallback to BSD ls)
if command -v lsd >/dev/null 2>&1; then
  alias ls='lsd --group-dirs=first --icon=auto'
  alias ll='lsd -la --group-dirs=first --icon=auto'
  alias la='lsd -a --group-dirs=first --icon=auto'
  alias lt='lsd -lt --group-dirs=first --icon=auto'  # Sort by time
  alias lr='lsd -lR --group-dirs=first --icon=auto'  # Recursive
else
  alias ls='ls -h'
  alias ll='ls -la'
  alias la='ls -a'
  alias lt='ls -lt'  # Sort by time
  alias lr='ls -lR'  # Recursive
fi

# cat -> bat（Rust：语法高亮+行号；管道时自动退化为纯 cat 行为，脚本安全）
if command -v bat >/dev/null 2>&1; then
  alias cat='bat --paging=never'
  alias catp='bat'                # 带分页看长文件
fi

# Disk usage（dust/duf 已装：Rust 替代，可视化更好）
alias df='duf'                  # 磁盘总览（原 df -h）
alias du='dust'                 # 目录占用树（原 du -h）
alias dc='dust -d 1'            # 当前目录一层
alias ds='dust -d 1'            # 同上

# Find files（fd/ripgrep 已装：Rust 替代，默认尊重 .gitignore、快一个量级）
alias ff='fd'                   # ff <pattern> 模糊找文件（原 find . -name）
alias fdf='fd --type f'          # 只找文件（原 fg 覆盖了 zsh 内建 fg，Ctrl-Z 后无法回前台）
alias grep='grep --color=auto'
alias rg='rg --smart-case'

# omarchy 同款：fzf 交互选文件（bat 预览）→ 用 $EDITOR 打开
alias eff='$EDITOR "$(fzf)"'
# omarchy 同款：压缩/解压
compress() { tar -czf "${1%/}.tar.gz" "${1%/}"; }
alias decompress='tar -xzf'
# omarchy 同款：opencode 快捷启动（你已有 oc，补 omarchy 的 c）
alias c='opencode'
# omarchy 同款：eza 树状列表（ls 系保留你的 lsd 偏好，树视图用 eza 补）
alias lt2='eza --tree --level=2 --long --icons --git'
alias dr='du -h | sort -h'      # Sort by size

# ============================================================================
# Git - Extended
# ============================================================================

# Basic git commands
alias g='git'
alias ga='git add'
alias gaa='git add --all'
alias gc='git commit'
alias gcam='git commit -am'
alias gp='git push'
alias gl='git pull'
alias gpo='git push origin'
alias gpl='git pull origin'

# Status and diff
alias gs='git status -sb'
alias gd='git diff'
alias gds='git diff --staged'
alias gdw='git diff --cached'

# Branches
alias gb='git branch'
alias gba='git branch -a'
alias gbc='git checkout -b'
alias gbd='git branch -d'
alias gbD='git branch -D'

# Checkout
alias gco='git checkout'
alias gcod='git checkout develop'
alias gcom='git checkout main'
alias gcomaster='git checkout master'

# Log display
alias glog='git log --graph --pretty=format:"%C(auto)%h%d %s %C(black)%C(bold)%cr" --abbrev-commit'
alias gloga='git log --graph --pretty=format:"%C(auto)%h%d %s %C(black)%C(bold)%cr" --abbrev-commit --all'
alias gdash='git log --oneline --graph --decorate --all'
alias gstat='git log --pretty=format:"%h %an, %ar : %s"'

# Remote
alias grm='git remote -v'
alias grurl='git remote set-url'  # 原 grs 与下方 git rebase --skip 重名，改名 grurl
alias GRA='git remote add'

# Stash
alias gash='git stash push'
alias gao='git stash pop'
alias gashl='git stash list'
alias gashc='git stash clear'

# Rebase
alias gr='git rebase'
alias gri='git rebase -i'
alias grc='git rebase --continue'
alias grs='git rebase --skip'

# Amend
alias gcamend='git commit --amend'  # 原 gcam 重名（上方 commit -am），改名 gcamend
alias gcmm='git commit --amend --no-edit'

# Cleanup
alias gclean='git clean -fd'
alias gpristine='git reset --hard && git clean -df'

# ============================================================================
# Build System
# ============================================================================

# CMake build aliases
alias cb='cmake --build build'
alias cbc='cmake --build build --config Release'
alias cbi='cmake -S . -B build'
alias cbr='rm -rf build && cmake -S . -B build'

# Make build aliases
alias m='make'
alias mc='make clean'
alias mi='make install'
alias mt='make test'

# Python
alias py='python3'
alias pip='pip3'
alias pyc='python3 -m compileall'

# ============================================================================
# System Monitoring
# ============================================================================

# Process management（procs/bottom 已装：Rust 替代）
alias ps='procs'                # 进程树+彩色（原 ps aux）
alias psg='procs'               # procs 自带模糊过滤：psg <name>
alias topmem='procs --sortd rss'  # 按内存排
alias top='btm'                 # bottom：Rust 系统监视器

# Network
alias ports='netstat -tulanp 2>/dev/null || netstat -tuln'
alias openfiles='lsof -i'
alias port_used='lsof -i :'

# Disk
alias disk='df -h'
alias diskin='df -i'

# ============================================================================
# Zsh/Shell
# ============================================================================

# Reload zshrc
alias zrc='source ~/.zshrc'
alias srczsh='source ~/.zshrc'

# Edit zshrc
alias zedit='${EDITOR} ~/.zshrc'

# Show aliases
alias myalias='alias | grep -v "^[^=]*="'

# Time command execution
alias timex='time'

# ============================================================================
# Docker (if installed)
# ============================================================================

# Docker aliases (will work whether docker is installed or not)
if command -v docker &> /dev/null; then
  alias d='docker'
  alias dco='docker compose'   # 原 dc 与上方 dust -d 1 重名
  alias dps='docker ps'
  alias dpsa='docker ps -a'
  alias di='docker images'
  alias dstop='docker stop $(docker ps -q)'
  alias drm='docker rm $(docker ps -aq)'
  alias drmi='docker rmi $(docker images -q)'
fi

# ============================================================================
# Utilities
# ============================================================================

# Create directory and cd into it
function mkcd() {
  mkdir -p "$1" && cd "$1"
}

# Create a new file
function nf() {
  touch "$1" && ${EDITOR} "$1"
}

# Show PATH entries one per line
alias path='echo $PATH | tr : "\n"'

# Show environment variables
alias envs='env | sort'

# Quick man page viewer
function manq() {
  MANWIDTH=80 man "$1" | less
}

# IP addresses
alias myip='curl -s https://ipinfo.io/ip'
alias ips='ipconfig getifaddr en0 2>/dev/null || ifconfig en0 2>/dev/null | grep "inet " | awk "{print \$2}"'

# ============================================================================
# Database Tools
# ============================================================================

# MySQL (if available)
if command -v mysql &> /dev/null; then
  alias mysql-start='mysql.server start'
  alias mysql-stop='mysql.server stop'
  alias mysql-status='mysql.server status'
fi

# PostgreSQL (if available)
if command -v pg_ctl &> /dev/null; then
  alias pg-start='pg_ctl -D /usr/local/var/postgres start'
  alias pg-stop='pg_ctl -D /usr/local/var/postgres stop'
  alias pg-status='pg_ctl -D /usr/local/var/postgres status'
fi
