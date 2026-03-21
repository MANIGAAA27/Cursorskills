# Changelog

## v0.2.0 - 2026-03-21

Maintenance and hardening release: install safety, legal clarity, richer skills, rules, documentation, and examples.

- **LICENSE**: MIT added in v0.2.0 workstream; **copyright line corrected** from placeholder to **Mani G** in this release so the license is valid for redistribution
- **install.sh**: `PROJECT_ROOT` env and `--project-root`; guards for `PROJECT_ROOT == TOOLKIT_DIR`, default target `$HOME`, and implicit default requires `.git` at project root
- **Rules**: `no-scope-creep.mdc`, `ask-before-deleting.mdc`, `code-style.mdc` (template, `alwaysApply: false`, TS/PY globs)
- **Skills**: “Do not proceed until”, required output formats, and anti-patterns on all eight role/orchestration skills
- **Docs**: `docs/HOW_IT_WORKS.md` (Cursor `.mdc` / skills / memory mechanism), `DESIGN.md` (engineering rationale)
- **Examples**: `examples/todo-api/` illustrative artifacts (task plan, PROJECT_MEMORY, PM AC table, tester cases + coverage map)
- **Repo hygiene**: `.gitignore` (`.DS_Store`, `*.bak`, `*.log`), `CONTRIBUTING.md`, README rewrite (problem-first, system prompt comparison, limitations)
- **Discoverability**: GitHub repository topics (`cursor`, `ai-agents`, `developer-tools`, `llm`, `productivity`)

## v0.1.0 - 2026-02-25

Initial published toolkit.

- Single project memory file (`docs/PROJECT_MEMORY.md` template) for architecture, decisions, current focus, handoffs, and open questions
- Lead agent (Enterprise Architect) via `AGENTS.md` with orchestration through the **build-orchestration** skill (phased task plans, role assignment, dependencies)
- Role skills: Solution Architect, Sr Software Engineer, Software Engineer, Product Manager, Tester, DevOps Engineer, UI/UX Expert
- `install.sh` to copy `AGENTS.md`, `.cursor/rules/`, `.cursor/skills/`, and seed `PROJECT_MEMORY.md` into a target project
- Always-on **project-memory** Cursor rule (`.mdc`) to read and update project memory during build/orchestration work
