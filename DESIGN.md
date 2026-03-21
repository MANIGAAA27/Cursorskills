# Design notes

Short rationale for how this toolkit is built — judgment calls, not feature marketing.

## Markdown + Git for memory

Project knowledge lives in **`docs/PROJECT_MEMORY.md`** instead of a database or web app because:

- **Simplicity**: any editor, any OS, no extra services.
- **Git-native**: diffs, blame, and PR review apply to decisions and handoffs the same way they apply to code.
- **Auditable**: you can see when a decision changed and why, without a custom UI.

The tradeoff is **no schema enforcement** — structure is conventional (headings and tables), so discipline comes from rules and skills, not from a database constraint.

## Shell installer instead of npm/pip

**`install.sh`** copies files into a target repo. There is no package registry dependency because:

- **Zero install prerequisites** beyond Bash and common Unix tools (`cp`, `mkdir`).
- **Universal**: works for polyglot teams (same script whether the app is Go, Python, or TypeScript).
- **Transparent**: users can read exactly what lands in `.cursor/` and `docs/`.

The tradeoff is **no automatic updates** — re-run the script or submodule pull when the toolkit changes.

## Enterprise Architect as the default entry

**[AGENTS.md](AGENTS.md)** names the **Enterprise Architect** as the lead for build work so that:

- **One front door** exists: feature requests become a **task plan** before implementation sprawls.
- **Role skills** stay composable — the EA assigns PM vs SA vs SWE instead of the user micromanaging which skill file to open.
- **Handoffs** are first-class: the plan and **PROJECT_MEMORY** carry state when you stop mid-flight.

Alternative considered: user manually picks a role skill per message. That is flexible but **does not scale** for multi-step work; context loss hits faster without a standing orchestration step.

## Why not only `.cursorrules` (or a single giant system prompt)?

A single rules file can work for one person on one machine, but it **does not model teams or repos well**:

- **Per-project** rules belong **in the repo** so clones behave the same.
- **Role decomposition** (separate `SKILL.md` files) keeps prompts **smaller and focused** when only one role is active.
- **Composable rules** (always-on memory + optional style globs + safety rules) are easier to tune than one monolith.

## What this toolkit deliberately does *not* do

- **No enforcement layer** — it guides LLM behavior; it cannot stop a determined off-script answer.
- **No automatic memory writes** — persistence requires the agent (or human) to update the file.
- **No guarantee** across non-Cursor agents unless they read the same files.

Those limits are why **[README.md](README.md)** includes an honest **Limitations** section for end users.
