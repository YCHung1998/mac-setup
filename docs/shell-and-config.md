# Shell、終端機與設定檔

盤點日期：2026-12-22

## Shell

- 預設互動 shell 為 **zsh**，`~/.zshrc`（含 PATH 與 alias）。
- 同時安裝 **fish** 4.7.1，`~/.config/fish` 存在（`env.fish` 等）。
- `~/.oh-my-zsh` **未安裝**，zsh 插件未透過 oh-my-zsh 管理。
- Prompt：**starship** 1.25.1。
- 指令替代品：`eza`（ls）、`ripgrep`（rg）、`git-delta`（diff）、`yazi`（檔案管理）、`ncdu`、`htop`。
- 版本管理：**mise**（主要）與 **asdf**（並存，`~/.asdf`）。

## 終端機與多工

| 工具 | 設定位置 | 說明 |
|---|---|---|
| WezTerm nightly | `~/.wezterm.lua` | 主要終端機 |
| iTerm2 | `~/.config/iterm2` | 有設定目錄 |
| tmux 3.6b | `~/.tmux.conf` | 多工 |
| 字型 | Cask `font-meslo-lg-nerd-font` | 終端機字型 |

## 編輯器設定

- Neovim：`~/.config/nvim`、`~/.vim`、`~/.vimrc`（neovim 0.13.0 未列在 leaves，屬依賴）
- VS Code：見 `docs/editors-and-apps.md`

## Git 與 GitHub

- `~/.config/git`、`~/.gitconfig`：**內含個人資訊，不放進本 repo**
- `gh` 2.94.0 已登入 `github.com`（keyring 儲存）
- `ghq` 管理 repo 目錄

## 其他設定目錄（`~/.config`）

codexbar、configstore、fish、gh、git、htop、iterm2、mise、notion、nvim、opencode、
openspec、raycast、rex、rexmod、terminal-browser、tokscale、uv、yazi

## 其他 Dotfiles（`~`，作為參考清單）

`.claude`、`.codex`、`.copilot`、`.cursor`、`.gemini`、`.grok`、`.factory`、`.openhands`、
`.docker`、`.ssh`、`.wrangler`、`.cargo`、`.rustup`、`.bun`、`.npm`、`.cache`、`.local`、`.omp`、
`.shioaji`、`.streamlit`、`.jupyter`、`.ipython`、`.swiftpm`、`.android`、`.orca`、`.rex`。

> `.ssh`、`.shioaji*`、`.atm-*`、`.gitconfig`、`.claude.json` 含敏感資訊，**絕對不要 commit**。
