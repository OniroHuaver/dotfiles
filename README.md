# dotfiles — wangAlpha

macOS / Linux 开发环境一键同步，基于 [chezmoi](https://chezmoi.io)。

## 快速开始

```bash
# 新机器一键安装
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply wangAlpha
```

## Ubuntu / Multipass

`chezmoi apply` 后会自动触发：

- `run_once_before_05-ubuntu-24-mirror.sh`：在 Ubuntu 24.04 上将 `apt` 主仓替换为清华镜像，`security` 保留官方源
- `run_onchange_after_30-install-oh-my-zsh.sh`：安装 Oh My Zsh 及常用插件
- `~/.local/bin/install-clash-verge-rev-ubuntu`：单独安装并初始化 Clash Verge Rev
- `~/.local/bin/install-ubuntu24-apps`：安装开发工具、编辑器、常用桌面应用

推荐在 Multipass 内部直接执行：

```bash
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply wangAlpha
```

如果只想先完成源替换和 shell/bootstrap，再逐步装桌面工具，可以先排除脚本：

```bash
chezmoi apply --exclude=scripts
chezmoi execute-template < ~/.local/share/chezmoi/.chezmoiscripts/run_once_before_05-ubuntu-24-mirror.sh.tmpl | bash
```

默认只有在图形会话下，或显式设置 `CHEZMOI_ENABLE_DESKTOP_BOOTSTRAP=1` 时，才会自动执行 Clash / VS Code / Chrome / Flatpak 这类桌面安装脚本，避免在 Multipass 里误装 GUI 组件。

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
| `~/.config/zed/` | Zed 编辑器配置由独立仓库 `OniroHuaver/zed-config` 管理（`~/Desktop/zed-config`，由 `~/.config/zed` 软链指向） |
| `~/.config/gh/` | GitHub CLI 配置 |
| `~/.claude/settings.json` | Claude Code 设置（不含私有 token） |
| `~/.codex/config.toml` | Codex CLI 共享配置 |
| `~/.claude.json` | Claude 个人配置 |
| `Library/Application Support/Code/User/` | VS Code settings & keybindings |
| `.config/packages/` | 包列表 (brew, cargo, apt) |

## 自动化脚本

- `run_once_install-packages.sh` — 安装 Homebrew 包 / apt 包 / cargo 工具，并在 Ubuntu 上串联安装脚本
- `run_once_macos-defaults.sh` — 应用 macOS 系统偏好设置
- `run_after_40-sysstack-sync.py` — 若本机有 `~/.agents/sysstack` 则运行其 `sync.py`；若 `~/Desktop/zed-config` 存在且 `~/.config/zed/settings.json` 不是软链，则把 `settings.json`/`keymap.json`/`tasks.json`/`themes` 软链过去（已有普通文件先备份到 `~/.agents/tmp/zed-link-backup-<timestamp>/`）

## 外部仓库引导

`.chezmoiexternal.toml.tmpl` 只在新机器上（目标目录不存在时）通过 `git-repo` external 克隆：

- `~/.agents/sysstack` ← `git@github.com:OniroHuaver/sysstack.git`
- `~/Desktop/zed-config` ← `git@github.com:OniroHuaver/zed-config.git`

已存在这两个目录的机器（包括本机）不会声明 external，chezmoi 不会干预其现有 git 工作流。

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
