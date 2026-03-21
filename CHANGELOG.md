# Changelog

## v0.1.0 - 2026-02-25

Initial published toolkit.

- Single project memory file (`docs/PROJECT_MEMORY.md` template) for architecture, decisions, current focus, handoffs, and open questions
- Lead agent (Enterprise Architect) via `AGENTS.md` with orchestration through the **build-orchestration** skill (phased task plans, role assignment, dependencies)
- Role skills: Solution Architect, Sr Software Engineer, Software Engineer, Product Manager, Tester, DevOps Engineer, UI/UX Expert
- `install.sh` to copy `AGENTS.md`, `.cursor/rules/`, `.cursor/skills/`, and seed `PROJECT_MEMORY.md` into a target project
- Always-on **project-memory** Cursor rule (`.mdc`) to read and update project memory during build/orchestration work
