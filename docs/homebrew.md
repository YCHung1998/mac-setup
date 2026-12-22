# Homebrew

盤點日期：2026-12-22　·　完整版本快照見 `snapshots/2026-12-22.md`

Homebrew 版本：7.0.21

## Taps

| Tap | 用途 |
|---|---|
| `alpcanaydin/rexmod` | rexmod |
| `babarot/tap` | rex-workspaces |
| `nanako0129/tokenbar` | TokenBar |
| `oven-sh/bun` | Bun（官方 tap） |
| `steipete/tap` | 第三方 tap |

## Formulae（brew leaves）

| 套件 | 版本 | 說明 |
|---|---|---|
| actionlint | 1.7.12 | GitHub Actions workflow 檢查 |
| rexmod | 0.1.18 | Rex 編輯器 / Changes 面板 |
| rex-workspaces | 0.1.0 | Rex workspace 工具 |
| binaryen | 133 | WebAssembly 工具鏈 |
| cmake | 4.4.5 | 建置系統 |
| deno | 2.9.8 | JS/TS runtime |
| bun | 1.4.5 | JS runtime / package manager |
| eza | 0.23.4 | `ls` 替代品 |
| ffmpeg | 9.0.1_1 | 影音處理 |
| fish | 4.7.1 | Shell |
| gh | 2.94.0 | GitHub CLI |
| ghq | 1.12.0 | Git repo 管理 |
| git-delta | 0.19.2 | Git diff 分頁器 |
| grafana | 13.2.1 | 監控儀表板 |
| highway | 1.4.0 | SIMD 函式庫 |
| htop | 3.5.1 | 系統監控 |
| icu4c@78 | 78.3 | ICU 函式庫 |
| libomp | 22.1.7 | OpenMP |
| luarocks | 3.13.0_1 | Lua 套件管理 |
| mise | 2026.6.9 | 多語言版本管理 |
| ncdu | 2.9.2 | 磁碟用量分析 |
| ninja | 1.13.2 | 建置工具 |
| ripgrep | 15.1.0 | 快速搜尋（`rg`） |
| rust | 1.98.0 | Rust 工具鏈 |
| starship | 1.25.1 | Shell prompt |
| tmux | 3.6b | 終端多工 |
| yazi | 26.5.6 | 終端檔案管理器 |
| zola | 0.23.6 | 靜態網站產生器 |

### 依賴帶入、非 leaves 但有安裝

neovim 0.13.0、fzf 0.73.1（以 `brew list --versions` 可見）。
`~/.config/nvim` 存在，neovim 屬於有在用的工具，建議在 Brewfile 中手動加入 `brew "neovim"`。

## Casks（GUI 應用程式）

| Cask | 版本 | 說明 |
|---|---|---|
| antigravity-cli | 1.5.32 | Antigravity CLI |
| codexbar | 0.86.0 | Codex 相關工具列 |
| crest-browser | 0.11.0 | 瀏覽器 |
| font-meslo-lg-nerd-font | 3.4.0 | MesloLGS Nerd Font（終端機字型） |
| ngrok | 3.39.9 | 本機服務對外通道 |
| osaurus | 0.22.6 | — |
| raycast | 1.104.23 | 啟動器 |
| stats | 3.0.23 | 選單列系統狀態 |
| tailscale-app | 1.98.8 | VPN / 內網 |
| tokenbar | 1.7.0 | 選單列 token 用量 |
| wezterm@nightly | latest | 終端機（nightly 版） |

## 已知問題

- 本機 `libgit2` 與 `llhttp` 版本不符（`libllhttp.9.4.dylib` 找不到），
  導致 `brew bundle dump` 與 `cargo` 會崩潰。修復方式：`brew reinstall libgit2 llhttp`，
  或 `brew upgrade` 後再 `brew doctor`。
  因此本 repo 的 `Brewfile` 是由 `scripts/snapshot.sh` 直接用 `brew leaves` 產生。
