# Contributing

## Add a new skill

1. Create a directory under **`skills/<skill-name>/`** (use lowercase and hyphens to match existing roles).
2. Add **`SKILL.md`** with YAML frontmatter:

```yaml
---
name: my-skill-name
description: One line: what it does and when to use it.
---
```

3. Follow the same structure as existing skills: **Do not proceed until**, **Required output format**, responsibilities, after-work **PROJECT_MEMORY** updates, and **Anti-patterns (do not)**.
4. Register the role in **[AGENTS.md](AGENTS.md)** (lead agent role list) and in **[skills/build-orchestration/SKILL.md](skills/build-orchestration/SKILL.md)** (role assignment guidelines and examples if relevant).

## Try your changes in a scratch repo

```bash
mkdir -p /tmp/cursor-toolkit-test && cd /tmp/cursor-toolkit-test
git init
/path/to/toolkit/install.sh --project-root /tmp/cursor-toolkit-test
```

Inspect `.cursor/`, `AGENTS.md`, and `docs/PROJECT_MEMORY.md`.

## Rules

New **`.mdc`** files go under **`rules/`**. Use the same YAML frontmatter style as [rules/project-memory.mdc](rules/project-memory.mdc). `install.sh` copies all of `rules/*` into the target project’s `.cursor/rules/`.
