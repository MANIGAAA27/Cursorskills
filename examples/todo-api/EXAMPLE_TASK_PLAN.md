# Example task plan — Add user authentication (Todo API)

*Illustrative output after the Enterprise Architect reads `docs/PROJECT_MEMORY.md` and runs the build-orchestration pattern.*

## Task Plan

**Phase 1** (parallel)

| Id | Title | Role | Dependencies |
|----|-------|------|--------------|
| T1 | Acceptance criteria for auth (signup, login, session/JWT, logout, error cases) | Product Manager | — |
| T2 | Auth architecture: components, token/session storage, API boundaries, threat notes | Solution Architect | — |

**Phase 2** (sequential after Phase 1)

| Id | Title | Role | Dependencies |
|----|-------|------|--------------|
| T3 | Data model and migration: users table, password hash field, indexes | Sr Software Engineer | T1, T2 |
| T4 | API routes: register, login, refresh, logout; middleware for protected `/todos` | Sr Software Engineer | T3 |
| T5 | Login / register UI flows; error and loading states | UI/UX Expert | T1, T2 |

**Phase 3** (parallel after Phase 2)

| Id | Title | Role | Dependencies |
|----|-------|------|--------------|
| T6 | Test cases: unit (hashing, token), integration (API), e2e (happy path + lockout) | Tester | T4, T5 |
| T7 | CI: run tests; inject auth env vars via secrets; document required vars | DevOps Engineer | T4 |

**Phase 4** (after Phase 3)

| Id | Title | Role | Dependencies |
|----|-------|------|--------------|
| T8 | Implement remaining SWE tasks from Sr SWE breakdown (if any) | Software Engineer | T4, T6 |
