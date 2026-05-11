# Hand-off prompt for another agent

Install this Odin Vibe Workflow pack into my Mistral Vibe setup.

Rules:

- Do not edit project source code.
- Install files into `~/.vibe`.
- Back up existing files before overwriting.
- Ensure `~/.vibe/config.toml` contains MCP blocks for Memorix and Serena, without duplicating existing blocks.
- Ensure shell helpers `vv`, `vva`, `vvc`, and `vvca` are installed in `~/.zshrc`.
- After install, tell me to run `source ~/.zshrc`.
- Then test from a repo root with: `vv "List available MCP tools. Confirm Serena and Memorix are available. Do not edit files."`

Expected installed files:

- `~/.vibe/AGENTS.md`
- `~/.vibe/skills/prep/SKILL.md`
- `~/.vibe/skills/work/SKILL.md`
- `~/.vibe/skills/go/SKILL.md`
- `~/.vibe/prompts/oracle-review.md`
- `~/.vibe/agents/oracle-review.toml`
- optional `~/.vibe/agents/odin.toml`

Daily usage:

- `/prep` prepares or refreshes repo context.
- `/work <task>` starts a plan/build/oracle workflow.
- `/go` resumes existing `PLAN.md`.
