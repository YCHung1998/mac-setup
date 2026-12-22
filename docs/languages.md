# 語言與套件管理

盤點日期：2026-12-22

## Node.js

| 項目 | 版本 | 來源 |
|---|---|---|
| node | 26.15.0 | Homebrew |
| npm | 11.21.3 | npm 全域 |
| pnpm | 11.25.0 | npm 全域 |

### npm 全域套件

| 套件 | 版本 | 說明 |
|---|---|---|
| @fission-ai/openspec | 1.5.0 | OpenSpec（spec 驅動開發 CLI） |
| @google/gemini-cli | 0.71.1 | Gemini CLI |
| @higgsfield/cli | 1.1.9 | Higgsfield CLI |
| @openhands/agent-canvas | 1.4.0 | OpenHands Agent Canvas |
| @chipcode/octo-assembler | 0.2.2 | octo-assembler |
| octo-assembler | 0.1.4 | octo-assembler（舊版套件名） |
| nativefier | 52.0.0 | 網頁打包成桌面 App |
| ui-ux-pro-max-cli | 2.10.1 | UI/UX 工具 CLI |

## Python

Python 以 **uv** 管理（偏好 3.12–3.13 uv venv，不用系統 python3）。

| 項目 | 版本 |
|---|---|
| uv 管理的 Python | 3.14.6、3.12.13、3.10.20 |
| 系統 Python | 3.9.6（`/usr/bin/python3`，勿用於開發） |

### uv 工具（`uv tool install`）

| 套件 | 版本 | 指令 |
|---|---|---|
| freehand-ai | 0.1.5 | `freehand` |
| shioaji | 1.7.4 | `shioaji`（永豐金 API） |

## Rust

- Homebrew `rust` 1.98.0
- mise 管理的 `rust` 1.99.0（`~/.config/mise/config.toml`）
- `~/.rustup`、`~/.cargo` 存在

## mise 管理的工具

| 工具 | 版本 | 來源 |
|---|---|---|
| github:can1357/oh-my-pi | 18.6.0 | `~/.config/mise/config.toml`（`omp` 指令） |
| rust | 1.99.0 | `~/.config/mise/config.toml` |
| scarb | 2.20.1 | `~/.tool-versions`（目前顯示 missing，需 `mise install`） |

## Bun / Deno

- Bun 1.4.5（Homebrew，tap `oven-sh/bun`）；`~/.bun` 存在
- Deno 2.9.8（Homebrew）

## Ruby（系統 gem，低優先）

盤點到 nokogiri 1.13.8、sqlite3 1.3.13、libxml-ruby 3.2.1 等。多為系統 Ruby 依賴，
新機器上一般不需要特別還原。
