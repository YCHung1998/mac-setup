# 編輯器與 App

盤點日期：2026-12-22

## VS Code 擴充套件

來源：`~/.vscode/extensions`（注意：本機 `code` CLI 未在 PATH，清單是從目錄直接讀取）。
同一擴充套件有多個舊版本殘留，下表只列最新版。完整 ID 清單見 `vscode-extensions.txt`。

| 擴充套件 | 版本 | 用途 |
|---|---|---|
| anthropic.claude-code | 2.1.353 | Claude Code for VS Code |
| george-alisson.html-preview-vscode | 0.2.5 | HTML 預覽 |
| mhutchie.git-graph | 1.30.0 | Git 圖形化 |
| ms-python.python | 2026.14.0 | Python |
| ms-python.vscode-pylance | 2026.4.1 | Pylance |
| ms-python.vscode-python-envs | 1.46.0 | Python 環境管理 |
| ms-python.debugpy | 2026.6.0 | Python 除錯 |
| ms-python.pylint | 2026.8.0 | Pylint |
| ms-vscode-remote.remote-ssh | 0.128.0 | SSH 遠端開發 |
| ms-vscode-remote.remote-ssh-edit | 0.87.0 | SSH 遠端編輯 |
| ms-vscode.remote-explorer | 0.5.0 | 遠端總管 |
| ms-vscode.makefile-tools | 0.12.17 | Makefile 支援 |
| qwtel.sqlite-viewer | 26.9.1 | SQLite 檢視 |
| radhakantaroy.vs-color-preview | 1.2.2 | 顏色預覽 |
| repreng.csv | 1.5.2 | CSV 檢視 |
| rust-lang.rust-analyzer | 0.3.3162 | Rust LSP |
| vscode-ext.sync-rsync | 0.36.0 | rsync 同步 |

## 其他 App（非 Homebrew）

| App | 說明 |
|---|---|
| Tern.app | `tern` / `omp` 相關（`~/Library/Application Support/Tern`） |
| Rex | 終端機 / 工作區管理（`~/.rex`、`~/.config/rex`） |
| Claude 桌面版 | 本次盤點未確認版本 |

## 未透過 Homebrew 安裝的 CLI（位於 `~/.local/bin` 或自家目錄）

| 指令 | 來源 / 說明 |
|---|---|
| claude | Claude Code 官方安裝（2.1.354） |
| codex | OpenAI Codex CLI（`~/.codex`） |
| grok / agent | `~/.grok/bin` |
| ntn | Notion CLI |
| rtk | RTK（指令輸出壓縮） |
| leaf | — |
| bzip | 本機壓縮工具（Bun.Archive，見 `~/.local/bin/bzip`） |
| uv / uvx | Astral uv |
| asdf | asdf 版本管理（與 mise 並存） |
| hbot | Hummingbot 相關（`~/Documents/github/hummingbot`） |
| opencode | `~/.opencode/bin` |
