# Claude Code

盤點日期：2026-12-22　·　Claude Code 版本：2.1.354

## Marketplaces

| 名稱 | 來源 | 備註 |
|---|---|---|
| claude-plugins-official | `anthropics/claude-plugins-official` | 官方預設 marketplace（內建） |
| superpowers-dev | `obra/superpowers` | 自行加入 |
| i-have-adhd | `ayghri/i-have-adhd` | 自行加入 |

## 已啟用插件

| 插件 | 版本 | Marketplace | 說明 |
|---|---|---|---|
| superpowers | 5.1.0 | superpowers-dev | 技能系統（brainstorming、TDD、debugging 等） |
| i-have-adhd | 0.2.0 | i-have-adhd | — |

## MCP 伺服器

| 名稱 | 範圍 | 類型 | 啟動方式 |
|---|---|---|---|
| rea | user | stdio | `npx -y rea-agents@6.4.0 mcp` |
| ticktick | user | http | `https://mcp.ticktick.com` |
| ticktick | 某個研究專案 | http | 專案層級設定，與 user 層級同名 |

> 認證資訊（OAuth 或 token）不在本 repo 內，新機器上需重新登入授權。

## 還原指令（在 Claude Code 內執行）

```
/plugin marketplace add obra/superpowers
/plugin install superpowers@superpowers-dev
/plugin marketplace add ayghri/i-have-adhd
/plugin install i-have-adhd@i-have-adhd
```

MCP（終端機執行）：

```bash
claude mcp add --scope user rea -- npx -y rea-agents@6.4.0 mcp
claude mcp add --scope user --transport http ticktick https://mcp.ticktick.com
```

## 其他 AI 相關 CLI

- `@fission-ai/openspec` 1.5.0：OpenSpec，本機 CLAUDE.md 規範使用其 `/opsx` 流程
- `@google/gemini-cli` 0.71.1
- `codex`、`grok`、`opencode`、`agent`：見 `docs/editors-and-apps.md`
