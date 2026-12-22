#!/usr/bin/env bash
# 重新盤點本機工具：更新 Brewfile、vscode-extensions.txt，並輸出當日快照到 snapshots/
# 用法：在 repo 根目錄執行 ./scripts/snapshot.sh，然後 git diff 看變動、git commit
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
mkdir -p snapshots

# 不用 brew bundle dump（它會呼叫 cargo，本機 libgit2/llhttp 有 dyld 問題會崩潰）
{
  echo "# 由 scripts/snapshot.sh 產生，請勿手動編輯"
  for t in $(brew tap 2>/dev/null); do echo "tap \"$t\""; done
  for f in $(brew leaves 2>/dev/null); do echo "brew \"$f\""; done
  for c in $(brew list --cask 2>/dev/null); do echo "cask \"$c\""; done
} > Brewfile && echo "updated Brewfile"

ls "$HOME/.vscode/extensions" 2>/dev/null \
  | sed -E 's/-[0-9]+\.[0-9]+\.[0-9]+.*$//' | sort -u > vscode-extensions.txt
echo "updated vscode-extensions.txt"

OUT="snapshots/$(date +%F).md"
{
  echo "# 本機盤點快照 $(date +%F)"
  echo
  echo "## Homebrew formulae (leaves)"
  echo '```'
  brew list --formula --versions $(brew leaves 2>/dev/null) 2>/dev/null
  echo '```'
  echo
  echo "## Homebrew casks"
  echo '```'
  brew list --cask --versions 2>/dev/null
  echo '```'
  echo
  echo "## npm global"
  echo '```'
  npm ls -g --depth=0 2>/dev/null
  echo '```'
  echo
  echo "## uv tools"
  echo '```'
  uv tool list 2>/dev/null
  echo '```'
  echo
  echo "## mise"
  echo '```'
  mise ls --current 2>/dev/null
  echo '```'
  echo
  echo "## Claude Code plugins"
  echo '```'
  python3 - <<'PY'
import json, os
p = os.path.expanduser("~/.claude/plugins/installed_plugins.json")
if os.path.exists(p):
    for k, v in json.load(open(p))["plugins"].items():
        print(k, v[0].get("version"))
PY
  echo '```'
  echo
  echo "## Claude Code MCP servers (user scope, 只列名稱)"
  echo '```'
  python3 - <<'PY'
import json, os
p = os.path.expanduser("~/.claude.json")
if os.path.exists(p):
    for k, v in (json.load(open(p)).get("mcpServers") or {}).items():
        print(k, v.get("type", "stdio"))
PY
  echo '```'
} > "$OUT"
echo "wrote $OUT"
