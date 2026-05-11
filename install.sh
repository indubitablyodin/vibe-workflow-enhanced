#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
timestamp="$(date +%Y%m%d-%H%M%S)"

mkdir -p "$HOME/.vibe/agents" "$HOME/.vibe/prompts" "$HOME/.vibe/skills/prep" "$HOME/.vibe/skills/work" "$HOME/.vibe/skills/go"

backup_copy() {
  local src="$1"
  local dst="$2"
  if [ -f "$dst" ]; then
    cp "$dst" "$dst.bak-$timestamp"
    echo "Backed up $dst -> $dst.bak-$timestamp"
  fi
  cp "$src" "$dst"
  echo "Installed $dst"
}

backup_copy "$repo_dir/AGENTS.md" "$HOME/.vibe/AGENTS.md"
backup_copy "$repo_dir/prompts/oracle-review.md" "$HOME/.vibe/prompts/oracle-review.md"
backup_copy "$repo_dir/agents/oracle-review.toml" "$HOME/.vibe/agents/oracle-review.toml"
backup_copy "$repo_dir/agents/odin-minimal.toml" "$HOME/.vibe/agents/odin.toml"
backup_copy "$repo_dir/skills/prep/SKILL.md" "$HOME/.vibe/skills/prep/SKILL.md"
backup_copy "$repo_dir/skills/work/SKILL.md" "$HOME/.vibe/skills/work/SKILL.md"
backup_copy "$repo_dir/skills/go/SKILL.md" "$HOME/.vibe/skills/go/SKILL.md"

mkdir -p "$HOME/.vibe"
touch "$HOME/.vibe/config.toml"

if ! grep -q 'name = "memorix"' "$HOME/.vibe/config.toml"; then
  cat >> "$HOME/.vibe/config.toml" <<'EOM'

[[mcp_servers]]
name = "memorix"
transport = "stdio"
command = "memorix"
args = ["serve"]
startup_timeout_sec = 20
tool_timeout_sec = 120
EOM
  echo "Added Memorix MCP block to ~/.vibe/config.toml"
else
  echo "Memorix MCP block already present"
fi

if ! grep -q 'name = "serena"' "$HOME/.vibe/config.toml"; then
  cat >> "$HOME/.vibe/config.toml" <<'EOM'

[[mcp_servers]]
name = "serena"
transport = "stdio"
command = "uvx"
args = [
  "--from", "git+https://github.com/oraios/serena",
  "serena",
  "start-mcp-server",
  "--context", "ide",
  "--project-from-cwd",
]
startup_timeout_sec = 90
tool_timeout_sec = 300
EOM
  echo "Added Serena MCP block to ~/.vibe/config.toml"
else
  echo "Serena MCP block already present"
fi

if [ -f "$HOME/.zshrc" ]; then
  if ! grep -q "Odin Vibe helpers" "$HOME/.zshrc"; then
    cat "$repo_dir/bin/vv-functions.zsh" >> "$HOME/.zshrc"
    echo "Added vv/vva/vvc/vvca helpers to ~/.zshrc"
  else
    echo "Odin Vibe helpers already present in ~/.zshrc"
  fi
fi

cat <<'MSG'

Done.

Restart your shell or run:
  source ~/.zshrc

Then from a project root:
  vv
  /prep
  /work your task
  /go

Notes:
- vv/vva launch Vibe with Memorix and Serena MCP config ensured.
- Serena uses --project-from-cwd, so start vv/vva from the repo root.
- If custom agent odin fails in your Vibe version, use vva/vv without --agent odin; the skills and MCP config still work.
MSG
