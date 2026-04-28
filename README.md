# dotfiles — wangAlpha

macOS / Linux 开发环境一键同步，基于 [chezmoi](https://chezmoi.io)。

## 快速开始

```bash
# 新机器一键安装
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply wangAlpha
```

## Ubuntu 24.10

`chezmoi apply` 后会自动触发：

- `~/.local/bin/install-clash-verge-rev-ubuntu`：单独安装并初始化 Clash Verge Rev
- `~/.local/bin/install-ubuntu24-apps`：安装开发工具、编辑器、常用桌面应用

出于安全原因，Clash 的真实订阅、节点、日志和备份文件不会提交到本仓库。Ubuntu 首次启动后，请在 Clash Verge Rev 中手工导入订阅或私有配置。

## 管理的配置文件

| 文件 | 说明 |
|------|------|
| `~/.zshrc` | Zsh 主配置 (Oh My Zsh + plugins) |
| `~/.zshrc.d/aliases.zsh` | 常用别名 (exa, bat, git 等) |
| `~/.zshrc.d/functions.zsh` | Shell 工具函数 (mkcd, extract 等) |
| `~/.zshrc.d/settings.zsh` | Zsh 选项 (history, completion 等) |
| `~/.gitconfig` | Git 全局配置 + aliases |
| `~/.gitignore_global` | 全局 gitignore |
| `~/.config/helix/` | Helix 编辑器配置 |
| `~/.config/zed/` | Zed 编辑器配置 (settings, keymap, tasks) |
| `~/.config/gh/` | GitHub CLI 配置 |
| `~/.claude/settings.json` | Claude Code 设置 |
| `~/.claude.json` | Claude 个人配置 |
| `Library/Application Support/Code/User/` | VS Code settings & keybindings |
| `.config/packages/` | 包列表 (brew, cargo, apt) |

## 自动化脚本

- `run_once_install-packages.sh` — 安装 Homebrew 包 / apt 包 / cargo 工具，并在 Ubuntu 上串联安装脚本
- `run_once_macos-defaults.sh` — 应用 macOS 系统偏好设置

## 包列表

| 文件 | 说明 |
|------|------|
| `brew-formula.txt` | Homebrew formulae |
| `brew-cask.txt` | Homebrew casks (GUI 应用) |
| `cargo-install.txt` | Rust 工具链 (ripgrep, fd, bat 等) |
| `linux-packages.txt` | apt 包 (Linux 用) |

## 常用命令

```bash
chezmoi status          # 查看哪些文件有变更
chezmoi diff            # 查看具体差异
chezmoi apply           # 应用变更到家目录
chezmoi add <file>      # 新增文件到管理
chezmoi edit <file>     # 编辑已管理文件
chezmoi update          # 从 git 拉取最新并应用
chezmoi cd              # 进入 source 目录
```

## 多端同步

```bash
# 保存当前环境改动
chezmoi cd
git add -A && git commit -m "sync: update dotfiles"
git push

# 另一台机器同步
chezmoi update
```
