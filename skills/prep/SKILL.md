---
name: prep
description: Prepare the current project for Odin's Vibe workflow by generating or refreshing AGENTS.md and .vibe-work project context.
license: MIT
compatibility: Mistral Vibe
user-invocable: true
---

# Prep

Prepare this repository for reliable, low-token Vibe coding.

This is inspired by Oh My OpenAgent's deep initialization pattern: create durable project context, reduce repeated rediscovery, and make future work simpler.

## Hard Rules

Do not modify source code.

You may create or update only:

- AGENTS.md
- selected subdirectory AGENTS.md files
- .vibe-work/learnings.md
- .vibe-work/commands.md
- .vibe-work/architecture.md
- .vibe-work/validation.md

Do not overwrite existing instructions blindly. Read existing AGENTS.md or similar files first and preserve useful content.

Do not create generic boilerplate. Every instruction should be specific to this repo.

Never delete PLAN.md during /prep.

/prep maintains durable project context. /work and /go maintain active task execution.

## Refresh Behavior

If AGENTS.md, subdirectory AGENTS.md files, or .vibe-work files already exist, treat /prep as a refresh rather than a wipe-and-regenerate operation.

Do not overwrite useful existing instructions.

Before editing existing context files:

1. Read the existing file.
2. Identify user-authored rules, workflow rules, safety constraints, memory rules, Serena rules, and project-specific conventions.
3. Preserve useful content.
4. Update only stale, missing, duplicated, or inaccurate sections.
5. Prefer targeted edits over replacing entire files.
6. If a fact is uncertain, mark it as uncertain instead of deleting it.

Compare existing project context against the current repository state.

Update stale or missing sections:

- commands
- package manager notes
- architecture map
- important directories
- validation sequence
- coding conventions
- known gotchas
- dependency rules
- generated/ignored directories
- Serena usage rules
- Memorix usage rules
- subdirectory AGENTS.md files

Remove or mark obsolete facts only when repo evidence shows they are obsolete.

Preserve:

- user-authored rules
- workflow rules
- security/safety constraints
- memory boundaries
- Serena/Memorix usage rules
- Oracle review rules
- project-specific conventions that still match the repo

If making substantial updates, add a short Refresh Notes section to AGENTS.md or .vibe-work/learnings.md describing:

- what changed
- what was preserved
- what appears stale
- what still needs user confirmation

Do not rewrite active task state from PLAN.md into Memorix.

## Discovery

Inspect the repo in a targeted way:

- git status
- top-level structure
- package/build/test files
- README/docs/contributing files
- existing instruction files
- source directory structure
- test directory structure
- CI/workflow files
- relevant config files

If memory MCP tools are available, search memory first for project conventions, build commands, architecture decisions, and prior failures.

If Serena MCP tools are available:

1. Activate the current project with Serena.
2. Use Serena symbol overview and targeted search to understand important code areas.
3. Prefer Serena semantic navigation before broad grep or large file reads.
4. Record useful Serena-discovered structure in AGENTS.md and .vibe-work/architecture.md.
5. Do not dump large symbol listings into AGENTS.md.
6. Do not store raw Serena output in Memorix.

Prefer targeted commands and searches over reading huge files.

## Project Profile

Create a concise profile:

- primary language/framework
- package manager
- build command
- test command
- lint/typecheck command
- dev command
- architecture shape
- important entry points
- important state/data/config locations
- test conventions
- known gotchas
- forbidden patterns
- safe validation sequence
- dependency rules
- environment assumptions

Label inferred commands as inferred unless confirmed.

Do not run full builds/tests during prep unless the user asks.

## Root AGENTS.md

Create or update root AGENTS.md with operational, repo-specific instructions.

Required sections:

- Overview
- Stack and Tooling
- Commands
- Where To Look
- Architecture Map
- Testing and Validation
- Coding Conventions
- Anti-Patterns and Forbidden Changes
- Dependency Rules
- Agent Workflow
- Tool Reality Contract
- Memory Rules
- Serena Usage
- Memorix Usage

Generated AGENTS.md must explain:

- Use Serena before broad grep/read for code navigation.
- Use Serena for symbol overview, symbol lookup, references, and targeted pattern search.
- Use grep/read only for confirmation or when Serena is insufficient.
- Use Memorix for durable memory, not Serena.

## Subdirectory AGENTS.md

Create subdirectory AGENTS.md files only where they reduce future token use.

Good candidates:

- distinct subsystem
- unique conventions
- unique tests
- public API boundary
- high-risk code
- frequent future work area

Never create AGENTS.md inside generated, dependency, build, coverage, or vendor directories.

## .vibe-work Files

Create or update:

- .vibe-work/learnings.md
- .vibe-work/commands.md
- .vibe-work/architecture.md
- .vibe-work/validation.md

Keep these concise and operational.

## Prep Memory Seed

At the end of /prep, if Memorix MCP tools are available, store concise durable project facts.

Store only facts that will help future sessions avoid rediscovery:

- package manager
- confirmed build, test, lint, typecheck, and dev commands
- main architecture areas
- important directories
- validation sequence
- recurring gotchas discovered during prep
- project-specific conventions
- dependency management rules
- known generated/build/ignored directories

Do not store generic boilerplate.

Do not store secrets, credentials, private keys, tokens, raw logs, full chat summaries, Vibe compact summaries, temporary hypotheses, or large diffs.

If there is no durable fact worth storing, explicitly say: No durable memory stored during prep.

## Final Response

Report:

- files created or updated
- package manager detected
- key commands detected
- subdirectory AGENTS.md files created, if any
- unknowns
- recommended next command
