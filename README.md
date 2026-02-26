# Cursor Multi-Agent Development Toolkit

A reusable setup for **project memory**, **role-based multi-agents**, and **orchestrated build workflows** in Cursor. Use this in any repo to get:

- **Project memory** — A single `docs/PROJECT_MEMORY.md` that persists architecture, decisions, current focus, and handoff notes across chat sessions.
- **Lead agent (Enterprise Architect)** — Decomposes requests into task plans with phases and role assignments.
- **Role skills** — Solution Architect, Sr Software Engineer, Software Engineer, Product Manager, Tester, DevOps Engineer, UI/UX Expert.
- **Orchestration** — Task plans with dependencies and parallel/sequential phases; handoff via PROJECT_MEMORY.

## Quick start (install into a project)

From your **project root** (the repo where you want the toolkit):

```bash
# If this toolkit lives in another repo or folder:
cp -r /path/to/cursor-toolkit ./cursor-toolkit
cd cursor-toolkit
./install.sh
```

Or clone this repo and run from the toolkit folder:

```bash
git clone <your-repo-url> my-project && cd my-project
./cursor-toolkit/install.sh
```

**What install does:**

- Copies `AGENTS.md` to the project root (backup as `AGENTS.md.bak` if one exists).
- Copies `.cursor/rules/` and `.cursor/skills/` into your project’s `.cursor/`.
- Creates `docs/PROJECT_MEMORY.md` from the template **only if it doesn’t exist** (never overwrites your existing project memory).

## Sharing via Git

**Option A — Toolkit inside your repo**

- Keep the `cursor-toolkit/` folder in your repo (as in this Cortex repo).
- Others clone your repo and run `./cursor-toolkit/install.sh` to apply the toolkit to their clone.
- They can also copy the `cursor-toolkit/` folder into a different repo and run `install.sh` there.

**Option B — Standalone toolkit repo**

- Create a new repo (e.g. `cursor-multi-agent-toolkit`) containing only the contents of `cursor-toolkit/` (README, AGENTS.md, rules, skills, templates, install.sh).
- Users clone that repo and run `./install.sh` from the toolkit folder while their project root is the parent directory, or they copy the folder into their project and run install from there.
- To support that, `install.sh` can detect whether it’s being run from inside the toolkit dir and find the project root (e.g. parent dir or current dir).

**Option C — Git submodule**

- Add this repo (or the standalone toolkit repo) as a submodule at `cursor-toolkit`.
- In your project: `git submodule add <toolkit-repo-url> cursor-toolkit`, then `./cursor-toolkit/install.sh`.

## Layout (after install)

```
your-project/
├── AGENTS.md                    # Lead agent + orchestration (from toolkit)
├── docs/
│   └── PROJECT_MEMORY.md        # Project memory (template if new)
├── .cursor/
│   ├── rules/
│   │   └── project-memory.mdc   # Rule: read/update PROJECT_MEMORY
│   └── skills/
│       ├── build-orchestration/
│       ├── solution-architect/
│       ├── sr-software-engineer/
│       ├── software-engineer/
│       ├── product-manager/
│       ├── tester/
│       ├── devops-engineer/
│       └── ui-ux-expert/
└── cursor-toolkit/              # Optional: keep for re-runs or reference
    ├── README.md
    ├── install.sh
    ├── AGENTS.md
    ├── rules/
    ├── skills/
    └── templates/
```

## How it works

1. **AGENTS.md** tells Cursor that the lead role is Enterprise Architect. It points to `docs/PROJECT_MEMORY.md` and the **build-orchestration** skill.
2. **Project memory rule** (`.cursor/rules/project-memory.mdc`) is always applied: agents read PROJECT_MEMORY at the start of build/orchestration work and update it when making decisions, completing work, or handing off.
3. **Build-orchestration skill** is used when the user asks for features, refactors, or implementation. The EA produces a task plan (phases, tasks, roles, dependencies) and updates PROJECT_MEMORY (Current Focus, Handoff Notes).
4. **Role skills** are invoked when executing a task: e.g. “Act as Solution Architect for T2” uses the solution-architect skill. Each role skill tells the agent to read PROJECT_MEMORY, do the role’s work, and update PROJECT_MEMORY when done.

## Customization

- **Add/remove roles** — Add a new folder under `.cursor/skills/<role-name>/` with a `SKILL.md`; reference it in AGENTS.md and in the build-orchestration skill’s role list. Remove or ignore skills you don’t use.
- **Change lead agent** — Edit AGENTS.md to point to a different lead role or skill (e.g. a “product-only” lead).
- **Project memory template** — Edit `cursor-toolkit/templates/PROJECT_MEMORY.md` before install to add project-specific sections or prompts; new installs will get the updated template.
- **Toolkit as submodule** — If you use a submodule, run `./cursor-toolkit/install.sh` after clone/update to refresh `.cursor/` and optionally apply template to new projects.

## License and attribution

Use and adapt this toolkit for any project. If you share it in your own repo, a short credit or link back to the original is appreciated but not required.
