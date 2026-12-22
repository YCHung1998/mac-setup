# mac-setup

記錄這台 MacBook（Apple Silicon）上用到的工具、插件與 MCP，包含版本，
方便日後在新 Mac 上快速重建環境。

## 結構

| 路徑 | 內容 |
|---|---|
| [docs/homebrew.md](docs/homebrew.md) | Homebrew formulae、casks、taps |
| [docs/languages.md](docs/languages.md) | Node / Python / Rust / Bun / mise 等語言與套件 |
| [docs/editors-and-apps.md](docs/editors-and-apps.md) | VS Code 擴充套件、終端機與其他 App |
| [docs/claude-code.md](docs/claude-code.md) | Claude Code 插件、marketplace、MCP 伺服器 |
| [docs/shell-and-config.md](docs/shell-and-config.md) | Shell、終端機、設定檔目錄 |
| [docs/restore.md](docs/restore.md) | 新 Mac 的還原步驟 |
| `Brewfile` | 由腳本產生，可直接 `brew bundle --file=Brewfile` |
| `vscode-extensions.txt` | 由腳本產生，VS Code 擴充套件 ID 清單 |
| `snapshots/YYYY-MM-DD.md` | 每次盤點的完整版本快照 |
| `scripts/snapshot.sh` | 重新盤點，更新上面的產生檔 |

## 更新流程

```bash
cd ~/Desktop/mac-setup
./scripts/snapshot.sh          # 產生 Brewfile / vscode-extensions.txt / 當日快照
git diff --stat                # 看看有哪些變動
```

手動整理的 `docs/*.md` 若有新增或移除工具，請一併更新，然後：

```bash
git add -A && git commit -m "chore: 更新工具清單 $(date +%F)" && git push
```

版本歷史可透過 `git log` 與 `snapshots/` 目錄追蹤。

## 注意事項

- 本 repo **不含任何 token、API key 或私人設定內容**。MCP 的認證資訊、`gh` 登入、
  `~/.claude.json` 等請在新機器上重新設定。
- 盤點時間：2026-12-22。
