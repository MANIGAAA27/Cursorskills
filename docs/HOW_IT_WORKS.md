# How it works (mechanism)

This document explains **why** the toolkit is shaped the way it is and **what Cursor actually does** with the files it installs — not marketing copy. For setup steps, see the [README](../README.md).

## Cursor rules (`.mdc` files)

Rules live under `.cursor/rules/` as **Markdown with YAML frontmatter** (`.mdc`). Cursor loads them as **project rules** (alongside user rules and settings). Exact injection mechanics can change between Cursor versions; the behaviors below match how teams typically use this toolkit today.

### Frontmatter fields that matter

- **`description`**: Short summary of the rule. Cursor may use it when ranking or summarizing which rules apply.
- **`alwaysApply: true`**: The rule is eligible to be included in the model context **without** you @-mentioning a file and **without** matching a file path. That is how **[project-memory](../rules/project-memory.mdc)**, **[no-scope-creep](../rules/no-scope-creep.mdc)**, and **[ask-before-deleting](../rules/ask-before-deleting.mdc)** stay “on”: they bias **every** relevant coding/orchestration turn toward reading/updating `docs/PROJECT_MEMORY.md`, avoiding scope creep, and confirming deletes.
- **`alwaysApply: false`** with **`globs`**: The rule is intended to apply when you work on files whose paths match the globs (e.g. **[code-style](../rules/code-style.mdc)** for `**/*.ts`, `**/*.tsx`, `**/*.py`). That keeps style guidance **out of the way** until you touch code where it matters — smaller context footprint and less noise when you are only editing docs or config.

**Why this split matters**: Always-on rules carry a **steady contract** (“use memory,” “don’t expand scope,” “ask before delete”). Scoped rules carry **stack-specific** detail (lint commands, naming) only when the edit surface matches.

### Rules vs ad-hoc chat instructions

Pasting “remember to update PROJECT_MEMORY” into a chat works once. **Rules in the repo** mean:

- The same instructions apply for **every collaborator** who clones the project.
- Changes are **diffable** in PRs (you can review rule changes like code).
- The lead does not have to repeat the same preamble in every new thread.

## Skills (`.cursor/skills/<name>/SKILL.md`)

Each skill is a folder containing `SKILL.md` with YAML frontmatter (`name`, `description`). In Cursor, skills are **reusable instruction packs**: the model (or the user) can attach them to a session or follow references from **AGENTS.md** / other docs.

**[AGENTS.md](../AGENTS.md)** points the **Enterprise Architect** at **build-orchestration**; the EA’s task plan then names which **role** should run next (Solution Architect, Tester, etc.). Each role’s **SKILL.md** adds **gates** (“do not proceed until…”) and **required tables** so outputs stay consistent — they are **not** a separate runtime; they are **structured prompts** the team agrees on.

Skills do **not** automatically run in parallel jobs — they coordinate **human + model workflow** across chats and handoffs.

## Project memory (`docs/PROJECT_MEMORY.md`)

### Context windows and “forgetting”

A chat session has a **finite context window**. As the conversation grows, the product may **summarize**, **truncate**, or **start fresh** in a new chat. Anything that existed **only** in old messages (decisions, table sketches, “we agreed to use X”) can become **inaccessible** or **compressed into lossy summaries**.

**PROJECT_MEMORY** is a normal file **on disk** inside the repo. It survives:

- **New chat windows** — you (or the agent) open the file the same way you open source code.
- **Compaction / rolling context** — the file is not inside the transcript; it is re-read from disk when needed.
- **Team handoff** — git commit pushes memory updates like any other doc.

**Critical caveat**: Nothing **automatically** appends to `PROJECT_MEMORY.md`. Persistence depends on the **agent following the project-memory rule** and **actually writing** updates after decisions and handoffs — or on you doing it manually. The toolkit **encodes** that habit; it does **not enforce** it with a separate binary checker.

### Why markdown on disk beats “just chat”

- **Diffs**: `git diff` shows what changed in decisions and plans.
- **Review**: Reviewers can comment on memory updates in PRs.
- **Search**: Ripgrep and IDE search find past decisions without scrolling chat logs.

## How the pieces fit together

```mermaid
flowchart LR
  subgraph cursor [Cursor]
    Rules[mdc_rules]
    Skills[skills_SKILL_md]
    Chat[chat_context]
  end
  PMem[docs_PROJECT_MEMORY_md]
  Rules --> Chat
  Skills --> Chat
  Chat --> PMem
  PMem --> Chat
```

1. **Rules** bias behavior (always read/update memory; no scope creep; ask before delete; optional style globs).
2. **AGENTS.md** sets the **default lead** (EA) and references orchestration + memory.
3. **Skills** define **per-role** output shapes and gates.
4. **PROJECT_MEMORY** is the **durable** layer that outlasts a single conversation **if maintained**.

## Limitations (mechanical)

- If the model **ignores** rules or **skips** file updates, memory will drift — there is no separate runtime enforcing compliance.
- **`.mdc` and skills behavior** can evolve with Cursor versions; re-test after major editor updates.
- **Other IDEs or agents** will not load `.mdc` unless you replicate the same guidance in their config or prompts.

## See also

- [examples/todo-api/](../examples/todo-api/) for concrete **task plan**, **PROJECT_MEMORY**, **PM AC table**, and **test case** artifacts.
