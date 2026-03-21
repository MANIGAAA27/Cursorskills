# Example PROJECT_MEMORY — Todo API + authentication

*Illustrative `docs/PROJECT_MEMORY.md` after EA planning and a few roles have run. Not tied to a real repo.*

---

## Architecture

*High-level design, boundaries, tech choices, integration points.*

- **Stack**: Node.js + Express REST API; PostgreSQL; React SPA; JWT access + refresh cookies (httpOnly) for session continuity.
- **Components**: `api` (Express), `web` (React), `db` (Postgres). Auth is **stateless JWT** with refresh rotation; passwords hashed with **argon2**.
- **Boundaries**: Public routes `/auth/*`; protected `/todos/*` require valid access JWT via middleware.

---

## Decisions

| Date | Decision | Rationale |
|------|----------|-----------|
| 2026-02-26 | JWT access + refresh instead of server sessions | Horizontal scaling; aligns with existing stateless API |
| 2026-02-26 | Argon2 for passwords | Preferred over bcrypt for new projects; library available in stack |

---

## Current Focus

*Active task plan (summary).*

- **Phase 2** in progress: T3 (migration) and T4 (routes) assigned to **Sr Software Engineer**; T5 (UI) in parallel after T2 sign-off.
- **Task plan**: see [EXAMPLE_TASK_PLAN.md](EXAMPLE_TASK_PLAN.md) in this example folder (or full table pasted here in a real project).

---

## Handoff Notes

*Where we left off; what the next session should do.*

- **Solution Architect** completed T2: components table + decisions recorded above; SA handoff paragraph: *Implement T3 first: add `users` table with `id`, `email` unique, `password_hash`, `created_at`; then T4: `/auth/register`, `/auth/login`, `/auth/refresh`, `/auth/logout` and `requireAuth` middleware on `/todos`.*
- **Product Manager** completed T1: AC# in PM output (not duplicated here); Tester should map TC ids to AC#.
- **Next**: Sr SWE runs T3 migration in branch `feat/auth-migration`; then T4. **Tester** waits for T4/T5 before full e2e.

---

## Open Questions

- **Refresh token rotation**: single-use refresh tokens vs sliding window — pick in T4 implementation review.
- **Email verification**: out of scope for v1 per PM; list under “Out of scope” in PM doc.

---

## Appendix — Example handoff snippet (Solution Architect tables)

*Same content SA would paste into chat or mirror into Architecture.*

**Components**

| Component | Responsibility | Interface |
|-----------|----------------|-----------|
| AuthService | Register, login, validate credentials, issue tokens | Internal module; used by route handlers |
| AuthMiddleware | Validate JWT on protected routes | Express middleware; 401/403 |
| TokenStore | Refresh token persistence / rotation | DB table `refresh_tokens` or httpOnly cookie payload per T4 design |

**Decisions (session)**

| Decision | Rationale | Date |
|----------|-----------|------|
| Protected todos require Bearer access JWT | Clear contract for API clients | 2026-02-26 |

**Handoff (one paragraph)**  
Implement the `users` and refresh persistence migration first, then expose auth routes and wire `requireAuth` on existing todo handlers without changing todo business rules; coordinate with UI/UX on error payload shape for login/register.
