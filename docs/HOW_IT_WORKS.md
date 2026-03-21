# How it works (mechanism)

This document explains **why** the toolkit is shaped the way it is and **what Cursor actually does** with the files it installs — not marketing copy. For setup steps, see the [README](../README.md).

## Cursor rules (`.mdc` files)

Rules live under `.cursor/rules/` as **Markdown with YAML frontmatter** (`.mdc`).

- **`description`**: Human-readable summary; Cursor uses it when deciding relevance for some rule modes.
- **`alwaysApply: true`**: The rule is injected into context for applicable work without you having to @-mention it. That is how **[project-memory](../rules/project-memory.mdc)** (installed as `.cursor/rules/project-memory.mdc`) nudges every session to read and update `docs/PROJECT_MEMORY.md`.
- **`alwaysApply: false`**: The rule applies only when **globs** match files you touch (e.g. **[code-style](../rules/code-style.mdc)** for `**/*.ts`, `**/*.py` after you customize it).

Rules are **project-local** and **version-controlled** once installed — unlike a one-off paragraph in a personal system prompt.

## Skills (`.cursor/skills/<name>/SKILL.md`)

Each skill is a folder containing `SKILL.md` with YAML frontmatter (`name`, `description`). Cursor uses skills as **structured, reusable instructions** for a role or workflow. **[AGENTS.md](../AGENTS.md)** points the **Enterprise Architect** at **build-orchestration**; the EA’s plan then tells which role skill to use per task (Solution Architect, Tester, etc.).

Skills do **not** magically run in parallel on their own — they are **prompt-level contracts**: they tell the model how to behave when that role is invoked.

## Project memory (`docs/PROJECT_MEMORY.md`)

Chat context is **finite**. When the window fills or you open a **new chat**, in-conversation decisions and diagrams are easy to lose.

**PROJECT_MEMORY** is an ordinary markdown file **on disk** in your repo. Agents that follow the **project-memory** rule load it at the start of orchestration or role work and append structured updates (decisions, handoffs, open questions). Surviving context loss is **conditional on the agent actually reading and writing the file** — the toolkit encodes that expectation; it does not enforce it at runtime.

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
4. **PROJECT_MEMORY** is the **durable** layer that outlasts a single conversation if maintained.

## Limitations (mechanical)

- If the model **ignores** rules or **skips** file updates, memory will drift — there is no separate runtime enforcing compliance.
- **`.mdc` behavior** can evolve with Cursor versions; re-test after major editor updates.
