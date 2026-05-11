---
name: go
description: Continue the existing PLAN.md from the next incomplete chunk with validation and Oracle review after each chunk.
license: MIT
compatibility: Mistral Vibe
user-invocable: true
---

# Go

Continue the current PLAN.md.

If PLAN.md does not exist, stop and ask the user to run /work with the task.

## Context Warmup

Before continuing, read in this order if present:

1. AGENTS.md
2. nearest parent or subdirectory AGENTS.md files for touched paths
3. .vibe-work/commands.md
4. .vibe-work/architecture.md
5. .vibe-work/validation.md
6. .vibe-work/learnings.md
7. PLAN.md

Use these files before broad repository exploration.

If memory MCP tools are available, search memory for relevant project facts before reading lots of files.

## Serena Resume Rules

Before continuing a PLAN.md chunk during /go, use this order:

1. Read PLAN.md.
2. Read AGENTS.md and relevant .vibe-work files.
3. Search Memorix for durable project facts.
4. Activate the current project with Serena if not already active.
5. Use Serena to inspect symbols/references relevant to the next incomplete chunk.
6. Use grep/read only for targeted confirmation.

If Vibe was compacted or resumed, trust PLAN.md for active task state and use Serena to re-anchor in the relevant code before editing.

## Continue Loop

1. Read PLAN.md.
2. Read git status.
3. Identify the first incomplete chunk.
4. Execute only that chunk.
5. Add or update tests as needed.
6. Run the chunk validation commands.
7. Update PLAN.md execution ledger.
8. Inspect git diff.
9. Call oracle-review in CHUNK_REVIEW mode.
10. If Oracle fails, fix and repeat the same chunk.
11. If Oracle passes, mark the chunk complete and proceed.

Do not claim the whole project is done until every PLAN.md chunk and the final Definition of Done are complete.

## Memory Checkpoint

After each completed chunk and after final Oracle approval, if Memorix MCP tools are available, perform a memory checkpoint.

Store only durable facts that will help future sessions resume or avoid rediscovery.

Good memory candidates:

- confirmed build, test, lint, typecheck, and validation commands
- architecture facts discovered or confirmed
- project conventions
- recurring gotchas
- fixes that worked
- failure causes that are likely to recur
- dependency or environment rules
- validation sequences that proved useful
- resumable lessons from the completed PLAN.md chunk

Do not store:

- current chunk status
- temporary hypotheses
- abandoned plans
- raw logs
- full chat summaries
- Vibe compact summaries
- secrets
- credentials
- private keys
- tokens
- large diffs
- noisy one-off errors

PLAN.md remains the source of truth for active task state. Memorix is only for durable cross-session facts.

Before storing, ask: Will this still be useful in a future session?

If yes, store a concise memory.

If no, explicitly say: No durable memory stored for this chunk.

## Stuck-State Protocol

If a tool call stalls or a command does not produce useful progress:

1. do not claim completion
2. record the last attempted action in PLAN.md
3. try a smaller diagnostic command if safe
4. ask the user for permission to continue, cancel, or run an alternate command
