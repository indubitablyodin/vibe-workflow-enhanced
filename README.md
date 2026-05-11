# Odin Vibe Workflow

A portable Mistral Vibe workflow pack for coding-agent work.

It adds:

- `/prep` for repo onboarding and context refresh
- `/work` for plan/build/oracle execution
- `/go` for resuming an existing `PLAN.md`
- an Oracle review subagent prompt
- global Vibe defaults in `AGENTS.md`
- optional Memorix MCP integration
- optional Serena MCP integration
- shell helpers: `vv`, `vva`, `vvc`, `vvca`

## Mental model

```text
Vibe = worker/interface
AGENTS.md = durable workflow instructions
/prep = prepare or refresh repo context
/work = start a planned task
/go = continue an existing PLAN.md
PLAN.md = active task ledger
Oracle = reviewer / anti-false-completion gate
Memorix = durable cross-session project memory
Serena = semantic code navigation and symbol intelligence
```

## Install

Clone or copy this repo, then run:

```bash
./install.sh
```

The installer backs up existing Vibe files once per run and installs into `~/.vibe`.

Then restart your shell or run:

```bash
source ~/.zshrc
```

## Daily commands

From a project root:

```bash
vv      # normal Vibe
vva     # trusted/auto-approve-ish Vibe via built-in auto-approve agent
vvc     # continue previous Vibe session
vvca    # continue previous Vibe session with auto-approve agent
```

Inside Vibe:

```text
/prep
/work your task here
/go
```

## Recommended flow

Run once per repo, and later after major structural changes:

```text
/prep
```

Start complex work:

```text
/work add the thing and tests
```

Continue later:

```text
/go
```

## Optional MCP tools

The installer can add config blocks for:

- Memorix: durable local project memory
- Serena: semantic code navigation via MCP

Both are configured as stdio MCP servers so Vibe launches them automatically.

## Notes

This is not a full Oh My OpenAgent clone. It ports the useful workflow concepts into Vibe primitives: skills, AGENTS.md, subagent prompt, MCP tools, and PLAN.md.
