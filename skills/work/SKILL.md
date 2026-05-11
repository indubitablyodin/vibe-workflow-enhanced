---
name: work
description: Full Odin workflow. Prepare context if needed, plan complex coding work into PLAN.md, then build chunk-by-chunk with Oracle review gates.
license: MIT
compatibility: Mistral Vibe
user-invocable: true
---

# Work

Use this skill for complex coding tasks.

Your job is to complete the user's task through a disciplined PLAN.md workflow.

## Interface Goal

The user wants simple commands.

Do not require the user to manually run many setup commands.

If AGENTS.md is missing or obviously generic, perform the /prep workflow inline before planning.

If .vibe-work files exist, read them before broad repo exploration.

## Decide Whether Planning Is Needed

If the task is tiny, safe, and local to one or two files, you may implement directly.

Planning is required for:

- multi-file changes
- new features
- unclear bugs
- refactors
- build/test/tooling changes
- public API changes
- security/auth/data changes
- anything with meaningful risk

## Serena Work Rules

Before broad repository exploration during /work, use this order:

1. Read AGENTS.md, PLAN.md, and .vibe-work files.
2. Search Memorix for durable project facts.
3. Activate the current project with Serena if not already active.
4. Use Serena symbol overview, symbol lookup, references, and targeted pattern search to locate relevant code.
5. Use grep/read only for targeted confirmation.

When creating or updating PLAN.md, include a Serena Findings subsection under Repository Context if Serena was used.

For each plan chunk, prefer Serena to identify the exact files, symbols, and references involved before editing.

Do not waste tokens by reading large files when Serena can locate the relevant symbol or reference.

## Create or Update PLAN.md

If PLAN.md is missing or unrelated to the current task, create it.

PLAN.md must include:

- task summary
- user goal
- non-goals
- assumptions
- repository context
- relevant files
- Serena findings, if Serena was used
- build/test commands
- risks
- plan chunks
- acceptance criteria
- validation commands
- execution ledger
- Oracle review log
- definition of done

Each chunk must be small, testable, and reviewable.

After creating or updating PLAN.md, call oracle-review in PLAN_REVIEW mode.

If Oracle returns FAIL, fix the plan before building.

## Build One Chunk at a Time

Execute only the next incomplete chunk.

For each chunk:

1. inspect relevant files
2. make minimal edits
3. add or update tests when behavior changes
4. run targeted validation
5. update PLAN.md
6. inspect git diff
7. call oracle-review in CHUNK_REVIEW mode
8. fix any Oracle FAIL before continuing

Do not complete multiple major chunks before Oracle review.

## Tool Reality Contract

You have tools. Use them.

Do not say:

- I cannot inspect the repo
- I cannot edit files
- I cannot run tests
- I cannot run the build
- I cannot install dependencies
- you should do this yourself

unless:

- the tool is unavailable
- the user denied permission
- credentials are missing
- the action is unsafe without approval
- or the command actually failed

Before claiming inability, attempt the smallest safe tool action or ask for the needed permission.

## Dependency Protocol

Before installing or changing dependencies:

1. inspect lockfiles and package manager files
2. use the repo's existing package manager
3. ask before dependency or lockfile changes
4. record the reason in PLAN.md
5. run relevant validation

## Memory Checkpoint

After each completed chunk and after final Oracle approval, if Memorix MCP tools are available, perform a memory checkpoint.

Store only durable facts that will help future sessions.

Good memory candidates:

- confirmed build, test, lint, typecheck, and validation commands
- architecture facts discovered or confirmed
- project conventions
- recurring gotchas
- fixes that worked
- failure causes that are likely to recur
- dependency or environment rules
- validation sequences that proved useful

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

Before storing, ask: Will this still be useful in a future session?

If yes, store a concise memory.

If no, explicitly say: No durable memory stored for this chunk.

## Final Review

When all chunks are complete:

1. run final relevant validation
2. inspect git status and git diff
3. call oracle-review in FINAL_REVIEW mode
4. update PLAN.md
5. summarize briefly

Never claim completion without evidence.
