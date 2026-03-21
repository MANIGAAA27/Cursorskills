# Cursor Multi-Agent Development Toolkit

When you build with Cursor, **each new chat starts cold**: prior decisions, what is implemented, and who owns the next step are easy to lose. This toolkit reduces that pain with a **persistent project memory file** (`docs/PROJECT_MEMORY.md`), **Cursor rules** (`.mdc`) that remind agents to use it, and **role-specific skills** (Solution Architect, Software Engineer, Tester, and others) so handoffs stay structured instead of ad hoc.

## What you get

- **Project memory** — One `docs/PROJECT_MEMORY.md` for architecture, decisions, current focus, handoffs, and open questions.
- **Lead agent (Enterprise Architect)** — Decomposes requests into phased task plans with roles and dependencies ([AGENTS.md](AGENTS.md) + **build-orchestration** skill).
- **Role skills** — Solution Architect, Sr Software Engineer, Software Engineer, Product Manager, Tester, DevOps Engineer, UI/UX Expert.
- **Safety / hygiene rules** — e.g. no scope creep, ask before deleting; optional **code-style** template with globs.

## Quick start (install into a project)

**Recommended layout:** copy this toolkit into a subfolder of your app repo (convention: `cursor-toolkit/`) so the installer can infer the real project root as the **parent** of that folder.

```bash
cp -r /path/to/this-toolkit ./cursor-toolkit
cd cursor-toolkit
./install.sh
```

Your **project root** must contain a **`.git`** directory when using the default parent-dir detection (so the script does not target the wrong folder).

**Explicit project root** (required for odd layouts, or when the default parent is not your app — e.g. standalone clone of only this repo):

```bash
./install.sh --project-root /path/to/your/app
# or
PROJECT_ROOT=/path/to/your/app ./install.sh
```

**What install does**

- Copies [AGENTS.md](AGENTS.md) to the project root (backs up an existing file to `AGENTS.md.bak`).
- Copies `rules/` → `.cursor/rules/` and `skills/` → `.cursor/skills/`.
- Creates `docs/PROJECT_MEMORY.md` from [templates/PROJECT_MEMORY.md](templates/PROJECT_MEMORY.md) **only if missing** (never overwrites existing memory).

## Why not just use the system prompt?

| Concern | System prompt (user settings) | This toolkit (in repo) |
|--------|------------------------------|-------------------------|
| **Scope** | Usually **per user / global** | **Per project**, travels with the repo |
| **Version control** | Not in your app’s git history | **Committed** with the codebase |
| **Team sharing** | Everyone maintains their own | **Clone = same** rules and skills |
| **Composition** | One big blob | **Split**: always-on rules, globs, **per-role skills** |

Rules and skills are **docs**, not a runtime — but that is exactly what makes them **reviewable and diffable** in PRs.

## How it works (short)

1. **[AGENTS.md](AGENTS.md)** sets the **Enterprise Architect** as lead for build work and points at **build-orchestration** + `docs/PROJECT_MEMORY.md`.
2. **Rules** under `.cursor/rules/` (e.g. **project-memory**, **no-scope-creep**) steer behavior; see [docs/HOW_IT_WORKS.md](docs/HOW_IT_WORKS.md) for **alwaysApply**, globs, and context-window behavior.
3. **Skills** under `.cursor/skills/<role>/SKILL.md` define **gates and output shapes** when a role runs.
4. **PROJECT_MEMORY** is the **durable** layer — *if* agents read/write it per the rules.

## Worked example (artifacts only)

See **[examples/todo-api/](examples/todo-api/)** for sample **task plan** and **PROJECT_MEMORY** content for the request *“add user authentication”* (no runnable app — illustrates output shape).

## Sharing via Git

**Toolkit inside your repo** — Keep `cursor-toolkit/` (or any folder name) in the repo; teammates run `./cursor-toolkit/install.sh` from inside that folder after clone.

**Standalone toolkit repo** — Consumers should use `./install.sh --project-root /path/to/their/app` (or copy the toolkit folder into their project and use the nested layout above).

**Submodule** — `git submodule add <url> cursor-toolkit` then `./cursor-toolkit/install.sh`.

## Layout (after install)

```
your-project/
├── AGENTS.md
├── docs/
│   └── PROJECT_MEMORY.md
├── .cursor/
│   ├── rules/
│   └── skills/
└── cursor-toolkit/          # optional; name can vary
    ├── install.sh
    ├── README.md
    └── …
```

## Customization

- **Roles** — Add `.cursor/skills/<role>/SKILL.md`; update [AGENTS.md](AGENTS.md) and **build-orchestration** role lists (see [CONTRIBUTING.md](CONTRIBUTING.md)).
- **Lead agent** — Edit AGENTS.md if you want a different default lead.
- **Memory template** — Edit `templates/PROJECT_MEMORY.md` in your copy of the toolkit before installing into new repos.

## Limitations

- **Guidance, not enforcement** — The model can ignore rules; there is no separate runtime checking compliance.
- **Memory is not automatic** — Persistence depends on agents (and humans) **updating** `docs/PROJECT_MEMORY.md`.
- **Other tools / agents** — Non-Cursor clients will not load `.mdc` rules unless you replicate the same instructions elsewhere.
- **Cursor changes** — Rule and skill behavior can shift with editor updates; re-validate after upgrades.

## Design rationale

See [DESIGN.md](DESIGN.md) for why memory is markdown-on-git, why install is Bash, and why the EA is the default entry point.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

Released under the [MIT License](LICENSE) (copyright Mani G). A short credit or link back when redistributing is appreciated but not required beyond the license terms.

## Repo discovery (GitHub)

This repository uses topics **`cursor`**, **`ai-agents`**, **`developer-tools`**, **`llm`**, **`cursor-ai`**, **`cursor-rules`** for search on GitHub. If you **fork** or mirror, add the same (or your own) under **Settings → General → Topics** — topics are not stored in git.
