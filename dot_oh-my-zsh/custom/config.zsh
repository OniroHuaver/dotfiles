# Infrastructure Engineer - Custom Configuration
# Place this file at: ~/.oh-my-zsh/custom/config.zsh

# ============================================================================
# Environment Variables
# ============================================================================

# Editor settings
export EDITOR="hx"
export VISUAL="hx"
export GIT_EDITOR="hx"
export SUDO_EDITOR="$EDITOR"   # omarchy 同款：sudoedit 也用 hx

# bat 主题用终端 ANSI 色（omarchy 同款：跟终端主题走，三端一致）
export BAT_THEME=ansi

# man 页用 bat 着色（omarchy 同款，替代 colored-man-pages 的 less 方案，高亮更好）
# 注意：bat 检测管道会关色，MANPAGER 场景必须 --color=always（实测验证）
export MANROFFOPT="-c"
export MANPAGER="sh -c 'col -bx | bat -l man -p --color=always'"

# Language and locale
export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"

# Path configuration
export PATH="/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:$HOME/.local/bin:$PATH"

# ============================================================================
# History Configuration
# ============================================================================

export HISTSIZE=50000
export SAVEHIST=50000
export HISTFILE="$HOME/.zsh_history"

# History options
setopt INC_APPEND_HISTORY       # Save commands immediately
setopt HIST_IGNORE_DUPS         # Ignore consecutive duplicates
setopt HIST_IGNORE_ALL_DUPS     # Ignore all duplicates
setopt HIST_FIND_NO_DUPS        # Don't find duplicates in search
setopt HIST_SAVE_NO_DUPS        # Don't save duplicates
setopt HIST_REDUCE_BLANKS       # Remove superfluous blanks
setopt HIST_VERIFY              # Confirm before executing history command
setopt SHARE_HISTORY            # Share history between terminals

# ============================================================================
# Completion Configuration
# ============================================================================

setopt COMPLETE_IN_WORD         # Complete from anywhere in word
setopt ALWAYS_TO_END            # Move cursor to end if unique
setopt AUTO_LIST                # Automatically list choices
setopt AUTO_MENU                # Use menu completion automatically
setopt LIST_PACKED              # Completions in columns
setopt LIST_TYPES               # Show file type indicators

# ============================================================================
# Directory Navigation
# ============================================================================

setopt AUTO_CD                  # Auto change to directory
setopt CDABLE_VARS              # Enable cd to variables
setopt pushd_ignore_dups        # Don't push duplicate directories

# ============================================================================
# Prompt Configuration
# ============================================================================

# Enable prompt substitution
setopt prompt_subst

# ============================================================================
# Signal Handling
# ============================================================================

setopt NO_BEEP                  # No beep on error
setopt NO_HUP                   # Don't kill jobs on exit
setopt NO_CHECK_JOBS            # Don't report job status in prompt

# ============================================================================
# File Creation
# ============================================================================

umask 022

# ============================================================================
# Math Functions
# ============================================================================

# Calculator function
calc() {
  echo "$*" | bc -l
}

# Binary to decimal
bin2dec() {
  echo "$((2#$1))"
}

# Decimal to binary
dec2bin() {
  echo "obase=2;$1" | bc
}

# ============================================================================
# Color Output Helper
# ============================================================================

# Print colored text
cprint() {
  local color="$1"
  shift
  case "$color" in
    red) echo -e "\033[1;31m$*\033[0m" ;;
    green) echo -e "\033[1;32m$*\033[0m" ;;
    yellow) echo -e "\033[1;33m$*\033[0m" ;;
    blue) echo -e "\033[1;34m$*\033[0m" ;;
    purple) echo -e "\033[1;35m$*\033[0m" ;;
    cyan) echo -e "\033[1;36m$*\033[0m" ;;
    white) echo -e "\033[1;37m$*\033[0m" ;;
    *) echo "$*" ;;
  esac
}

# ============================================================================
# Project-Specific Paths
# ============================================================================

# Add personal bin if exists
if [[ -d "$HOME/.local/bin" ]]; then
  export PATH="$HOME/.local/bin:$PATH"
fi

# Add cargo bin if exists
if [[ -d "$HOME/.cargo/bin" ]]; then
  export PATH="$HOME/.cargo/bin:$PATH"
fi

# ============================================================================
# Aliases / Functions / Secrets 由 .zshrc 统一加载（此处不再重复 source，
# 原先双份加载：config.zsh 一次 + .zshrc 一次，纯浪费启动时间）
# ============================================================================
