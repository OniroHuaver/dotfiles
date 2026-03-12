# Zsh Functions

# Create directory and cd into it
mkcd() {
  mkdir -p "$1" && cd "$1"
}

# Extract various archive formats
extract() {
  if [ -f "$1" ]; then
    case "$1" in
      *.tar.bz2) tar xjf "$1" ;;
      *.tar.gz)  tar xzf "$1" ;;
      *.tar.xz)  tar xJf "$1" ;;
      *.bz2)     bunzip2 "$1" ;;
      *.rar)     unrar x "$1" ;;
      *.gz)      gunzip "$1" ;;
      *.tar)     tar xf "$1" ;;
      *.tbz2)    tar xjf "$1" ;;
      *.tgz)     tar xzf "$1" ;;
      *.zip)     unzip "$1" ;;
      *.Z)       uncompress "$1" ;;
      *.7z)      7z x "$1" ;;
      *)         echo "Unknown archive format: $1" ;;
    esac
  else
    echo "File not found: $1"
  fi
}

# Find file by name
ff() {
  find . -type f -name "*$1*"
}

# Find directory by name
fd() {
  find . -type d -name "*$1*"
}

# Quick backup
backup() {
  cp "$1" "$1.bak.$(date +%Y%m%d_%H%M%S)"
}