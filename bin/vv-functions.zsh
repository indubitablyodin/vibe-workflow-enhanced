# Odin Vibe helpers
ensure_vibe_mcp() {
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
  fi
}

vv() {
  ensure_vibe_mcp
  vibe "$@"
}

vva() {
  ensure_vibe_mcp
  vibe --agent auto-approve "$@"
}

vvc() {
  ensure_vibe_mcp
  vibe --continue
}

vvca() {
  ensure_vibe_mcp
  vibe --agent auto-approve --continue
}
