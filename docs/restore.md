# 新 Mac 還原步驟

以下假設是 Apple Silicon Mac，並已登入 Apple ID。順序大致如下。

## 1. 基礎工具

```bash
xcode-select --install
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

## 2. Clone 這個 repo 並安裝 Homebrew 套件

```bash
git clone https://github.com/YCHung1998/mac-setup.git ~/Desktop/mac-setup
cd ~/Desktop/mac-setup
brew bundle --file=Brewfile
```

> 若 `brew bundle` 中某個 tap 或 cask 安裝失敗，可單獨重跑該行。
> `neovim` 目前不在 Brewfile 中，如需要請手動 `brew install neovim`。

## 3. GitHub 登入

```bash
gh auth login
```

## 4. Node 與 npm 全域套件

```bash
npm i -g @fission-ai/openspec@1.5.0 @google/gemini-cli@0.71.1 @higgsfield/cli@1.1.9 \
  @openhands/agent-canvas@1.4.0 @chipcode/octo-assembler@0.2.2 nativefier@52.0.0 \
  ui-ux-pro-max-cli@2.10.1
```

## 5. Python（uv）

```bash
uv python install 3.12 3.13 3.14
uv tool install freehand-ai==0.1.5
uv tool install shioaji==1.7.4
```

## 6. mise 工具

```bash
mise use -g rust@1.99.0
mise use -g github:can1357/oh-my-pi@18.6.0
mise install   # 讀取 ~/.tool-versions（scarb 2.20.1）
```

## 7. VS Code 擴充套件

```bash
xargs -n1 code --install-extension < vscode-extensions.txt
```

（需先在 VS Code 中執行 `Shell Command: Install 'code' command in PATH`。）

## 8. Claude Code

1. 依官方方式安裝 Claude Code（本次盤點的版本為 2.1.354）。
2. 在 Claude Code 內執行 `docs/claude-code.md` 的 `/plugin ...` 指令。
3. 執行 `claude mcp add ...` 設定 MCP，並完成 ticktick 的 OAuth 授權。

## 9. Shell 與設定檔

- 把 `.zshrc`、`.wezterm.lua`、`.tmux.conf`、`~/.config/*` 等從舊機器或私人備份還原（不在本 repo 中）。
- 若要切到 fish：`chsh -s $(which fish)`。
- 安裝 starship 設定（`~/.config/starship.toml`，若有）。

## 10. 手動安裝的 App

- Claude 桌面版、Rex、Tern 等不在 Homebrew 的 App，需自行下載。
- Raycast、Tailscale、Stats 等已由 Cask 安裝，首次開啟時需授權權限（輔助使用、螢幕錄製等）。

## 11. 驗證

```bash
brew doctor
node -v && npm ls -g --depth=0
uv tool list
claude --version
gh auth status
```
