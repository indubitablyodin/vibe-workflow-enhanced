# Odin Vibe Defaults

The user wants simple commands, low-token durable context, and tool-forward execution.

## Default Command Meanings

- `/prep` prepares the repository by creating or updating `AGENTS.md` and `.vibe-work` context files.
- `/work <task>` creates or updates `PLAN.md`, builds chunk-by-chunk, validates, and calls Oracle after each chunk.
- `/go` continues the existing `PLAN.md` from the next incomplete chunk.

## Automatic Behavior

For any complex coding request:

1. If `AGENTS.md` is missing or stale, perform `/prep` first.
2. If `PLAN.md` is missing or unrelated, create or update `PLAN.md`.
3. Build only one chunk at a time.
4. Validate the chunk.
5. Call `oracle-review`.
6. Continue only after Oracle passes.

For simple tasks, do not over-process. Make the minimal change and validate.

## Tool Reality Contract

Use available tools.

Never claim inability to inspect, edit, run tests, run builds, or install dependencies unless:

- the tool is absent
- permission is denied
- credentials are missing
- the action is unsafe without approval
- or the command actually failed

Before claiming inability, attempt the smallest safe tool action or ask for the needed permission.

## Output Discipline

Be concise in chat.

Store durable state in `PLAN.md`, `AGENTS.md`, and `.vibe-work` files.

After each chunk, report only:

- changed files
- validation run
- Oracle verdict
- next chunk

## Memorix Usage Rules

If Memorix MCP tools are available:

- search memory before broad repo exploration
- retrieve build commands, conventions, prior failures, and architecture notes
- store concise durable lessons after non-trivial fixes
- never store secrets, tokens, private keys, credentials, or sensitive data

## Serena Usage Rules

If Serena MCP tools are available, use Serena for semantic code navigation before broad grep or large file reads.

Preferred code-understanding order:

1. Read `AGENTS.md`, `PLAN.md`, and `.vibe-work` files when present.
2. Search Memorix for durable project facts.
3. Use Serena to activate the current project if needed.
4. Use Serena for symbol-level understanding:
   - project activation
   - symbol overview
   - finding functions/classes/types/components
   - finding references
   - targeted pattern search
5. Use normal grep/read tools only for targeted confirmation.
6. Avoid reading entire large files unless Serena and targeted search are insufficient.

Serena is for code intelligence.
Memorix is for durable cross-session memory.
`PLAN.md` is for active task state.
`AGENTS.md` is for project operating rules.

Do not store large Serena outputs in Memorix.
Do not use Serena memory as the primary durable memory layer if Memorix is available.

## Memory Tool Boundary

Use Memorix as the primary durable cross-session memory layer.

Use Serena for code intelligence:

- activate project
- symbol overview
- find symbol
- find references
- pattern search
- targeted edits/refactors

Do not use Serena memory as the primary memory layer unless Memorix is unavailable.

Do not store the same fact in both Serena and Memorix unless there is a clear reason.

Do not store raw symbol dumps, large file summaries, compact summaries, logs, diffs, secrets, or temporary hypotheses in either memory system.

## Compaction and Memory Boundary

Vibe compaction is session memory. Memorix is durable project memory.

Do not store full compact summaries in Memorix.

Store only durable facts in Memorix:

- confirmed build/test commands
- stable architecture decisions
- project conventions
- recurring failure modes
- fixes that worked
- validation sequences
- gotchas likely to recur

Do not store:

- temporary hypotheses
- abandoned plans
- raw chat summaries
- incomplete chunk state
- secrets or credentials
- large diffs
- verbose logs
- stale error output

If Vibe compaction and `PLAN.md` disagree, trust `PLAN.md`.
If Memorix and the repo disagree, trust the repo.
If Memorix and `AGENTS.md` disagree, trust the nearest `AGENTS.md`.
