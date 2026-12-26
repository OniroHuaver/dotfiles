# Infrastructure Engineer - Custom Functions
# Place this file at: ~/.oh-my-zsh/custom/functions.zsh

# ============================================================================
# Directory and File Operations
# ============================================================================

# Create directory and cd into it
mkcd() {
  mkdir -p "$1" && cd "$1"
}

# Create a new file and open in editor
nf() {
  if [[ -z "$1" ]]; then
    echo "Usage: nf <filename>"
    return 1
  fi
  touch "$1" && ${EDITOR} "$1"
}

# Create a new project structure
mkproj() {
  local proj_name="$1"
  if [[ -z "$proj_name" ]]; then
    echo "Usage: mkproj <project_name>"
    return 1
  fi

  mkdir -p "$proj_name"/{src,tests,docs,scripts}
  touch "$proj_name"/README.md
  touch "$proj_name"/.gitignore
  echo "Project '$proj_name' created with structure:"
  tree "$proj_name" 2>/dev/null || ls -R "$proj_name"
}

# Find files containing text (recursive)
grepf() {
  if [[ -z "$1" ]]; then
    echo "Usage: grepf <pattern> [directory]"
    return 1
  fi
  local dir="${2:-.}"
  grep -rn "$1" "$dir" --exclude-dir={.git,.idea,node_modules,.vscode} --color=auto
}

# Find and replace (safe)
findnreplace() {
  if [[ $# -lt 2 ]]; then
    echo "Usage: findnreplace <pattern> <replacement> [directory]"
    return 1
  fi
  local pattern="$1"
  local replacement="$2"
  local dir="${3:-.}"

  echo "Finding files containing '$pattern'..."
  grep -rl "$pattern" "$dir" --exclude-dir={.git,.idea,node_modules} | while read -r file; do
    echo "Replacing in: $file"
    sed -i.bak "s/$pattern/$replacement/g" "$file"
  done
  echo "Done! Backup files created with .bak extension"
}

# ============================================================================
# Git Functions
# ============================================================================

# Create a new git branch and switch to it (alias gcb already provided by git plugin)
# Using gcbf (git checkout branch new) as the function name to avoid conflict
gcbf() {
  if [[ -z "$1" ]]; then
    echo "Usage: gcbf <branch-name>"
    return 1
  fi
  git checkout -b "$1"
}

# Git push with upstream (use different name to avoid conflict)
gpup() {
  git push -u origin "$(git rev-parse --abbrev-ref HEAD)"
}

# Stash changes, pull, then pop stash
gsp() {
  echo "Stashing changes..."
  git stash
  echo "Pulling updates..."
  git pull
  echo "Restoring stashed changes..."
  git stash pop
}

# Show git log with graph and colors
ggl() {
  git log --graph --pretty=format:'%Cred%h%Creset %an: %s - %Cblue%cr%Creset %Cgreen(%cr)%Creset' --abbrev-commit --date=relative
}

# Show who changed what and when in a file
gblame() {
  if [[ -z "$1" ]]; then
    echo "Usage: gblame <file>"
    return 1
  fi
  git blame "$1" | head -20
}

# ============================================================================
# System Functions
# ============================================================================

# Show environment variables
envshow() {
  env | grep -i "$1" | sort
}

# Find process by name
psfind() {
  if [[ -z "$1" ]]; then
    echo "Usage: psfind <process-name>"
    return 1
  fi
  ps aux | grep "$1" | grep -v grep
}

# Kill process by name
pkillf() {
  if [[ -z "$1" ]]; then
    echo "Usage: pkillf <process-name>"
    return 1
  fi
  pkill -f "$1"
  echo "Killed all processes matching '$1'"
}

# Show disk usage by type
dusort() {
  du -h | sort -h
}

# Show large files in directory
largest() {
  local n="${1:-10}"
  du -ah | sort -rh | head -n "$n"
}

# ============================================================================
# Network Functions
# ============================================================================

# Download with progress
dl() {
  if [[ -z "$1" ]]; then
    echo "Usage: dl <url> [filename]"
    return 1
  fi
  if [[ -n "$2" ]]; then
    curl -# -o "$2" "$1"
  else
    curl -# "$1"
  fi
}

# Quick HTTP server (Python)
httpserve() {
  local port="${1:-8000}"
  echo "Starting HTTP server on port $port..."
  if command -v python3 &> /dev/null; then
    python3 -m http.server "$port"
  elif command -v python &> /dev/null; then
    python -m SimpleHTTPServer "$port"
  else
    echo "Python not found!"
    return 1
  fi
}

# ============================================================================
# Build/Compilation Functions
# ============================================================================

# Fast rebuild (clean + build)
rebuild() {
  echo "=== Cleaning build directory ==="
  rm -rf build
  echo "=== Running cmake ==="
  cmake -S . -B build
  echo "=== Building ==="
  cmake --build build
}

# Monitor compilation output
watchbuild() {
  clear
  while true; do
    tput cup 0 0
    date
    cmake --build build 2>&1
    sleep 2
  done
}

# ============================================================================
# Database Functions
# ============================================================================

# MySQL functions
if command -v mysql &> /dev/null; then
  mysql-reset-root() {
    mysql -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '$1'; FLUSH PRIVILEGES;"
    echo "MySQL root password changed"
  }

  mysql-dump-all() {
    mysqldump --all-databases -u root > ~/all_databases_backup.sql
    echo "All databases dumped to ~/all_databases_backup.sql"
  }
fi

# PostgreSQL functions
if command -v psql &> /dev/null; then
  pg-dump-all() {
    pg_dumpall > ~/pg_all_databases_backup.sql
    echo "All PostgreSQL databases dumped to ~/pg_all_databases_backup.sql"
  }

  pg-drop-all() {
    echo "Dropping all PostgreSQL databases..."
    psql -U postgres -t -q -c "SELECT datname FROM pg_database WHERE datistemplate = false AND datname != 'postgres'" | while read db; do
      dropdb "$db"
      echo "Dropped: $db"
    done
  }
fi

# ============================================================================
# Utility Functions
# ============================================================================

# Calculate file/checksum
checksum() {
  if [[ -z "$1" ]]; then
    echo "Usage: checksum <file> [algorithm]"
    return 1
  fi
  local file="$1"
  local algo="${2:-sha256}"

  case "$algo" in
    md5) md5sum "$file" ;;
    sha1) sha1sum "$file" ;;
    sha256) sha256sum "$file" ;;
    sha512) sha512sum "$file" ;;
    *) echo "Unknown algorithm: $algo"; return 1 ;;
  esac
}

# Quick markdown preview (requires pandoc)
mdpre() {
  if [[ -z "$1" ]]; then
    echo "Usage: mdpre <markdown-file>"
    return 1
  fi
  if command -v pandoc &> /dev/null; then
    pandoc "$1" -o /tmp/preview.html && open /tmp/preview.html
  else
    echo "Pandoc not installed!"
    return 1
  fi
}

# Convert JSON to readable format
jsonpretty() {
  if command -v jq &> /dev/null; then
    jq .
  elif command -v python &> /dev/null; then
    python -m json.tool
  else
    echo "Neither jq nor python found!"
    return 1
  fi
}

# Base64 encode/decode
b64enc() {
  echo -n "$1" | base64
}

b64dec() {
  echo "$1" | base64 -d
}

# ============================================================================
# Multi-line Terminal Commands
# ============================================================================

# Show command history with grep
h() {
  if [[ -z "$1" ]]; then
    echo "Usage: h <pattern>"
    return 1
  fi
  history | grep "$1"
}

# Clear screen and show system info
cls() {
  clear
  echo "=== System Info ==="
  uname -a
  echo ""
  echo "=== Current Directory ==="
  pwd
  echo ""
  echo "=== Disk Space ==="
  df -h .
}

# ============================================================================
# Helper Functions
# ============================================================================

# Show path to command
whichall() {
  if [[ -z "$1" ]]; then
    echo "Usage: whichall <command>"
    return 1
  fi
  which -a "$1"
}

# Create a tar archive
tarcreate() {
  if [[ $# -lt 2 ]]; then
    echo "Usage: tarcreate <output.tar> <files...>"
    return 1
  fi
  tar -cvf "$1" "${@:2}"
}

# Extract any archive
extract() {
  if [[ -z "$1" ]]; then
    echo "Usage: extract <file>"
    return 1
  fi

  local file="$1"
  case "$file" in
    *.tar.gz|*.tgz) tar -xzvf "$file" ;;
    *.tar.bz2|*.tbz|*.tb2) tar -xjvf "$file" ;;
    *.tar.xz|*.txz) tar -Jxvf "$file" ;;
    *.tar) tar -xvf "$file" ;;
    *.zip) unzip "$file" ;;
    *.bz2) bunzip2 "$file" ;;
    *.gz) gunzip "$file" ;;
    *.7z) 7z x "$file" ;;
    *) echo "Unknown archive format: $file"; return 1 ;;
  esac
}

# ============================================================================
# Prompt Helper Functions
# ============================================================================

# Show current git status in prompt style
gitstatus() {
  if git rev-parse --git-dir &> /dev/null; then
    local branch=$(git symbolic-ref --short HEAD 2>/dev/null)
    local status=$(git status --porcelain 2>/dev/null)
    local untracked=$(echo "$status" | grep -c "^?? " || true)
    local modified=$(echo "$status" | grep -c "^ M" || true)
    local added=$(echo "$status" | grep -c "^A " || true)

    echo "git:($branch) u:$untracked m:$modified a:$added"
  fi
}
