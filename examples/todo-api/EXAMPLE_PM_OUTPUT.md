# Example Product Manager output — Authentication (task T1)

*Illustrative artifact matching the **product-manager** skill **Required output format**: problem/outcome, AC table, out of scope.*

## Problem / outcome

Todo API users cannot prove identity today; todos are effectively public to anyone with API access. We need **signup, login, and protected todo routes** so each user only sees their own data. Success means a new user can register, log in, call protected endpoints with a valid session/token, and log out safely.

## Acceptance criteria

| AC# | Criterion | Notes |
|-----|-----------|-------|
| AC1 | **Register** with unique email + password returns **201** and does not return the password or hash | Password min length ≥ 8; invalid email rejected with **400** |
| AC2 | **Login** with correct credentials returns credentials for subsequent API calls (e.g. access token or session cookie per architecture) | Wrong password **401**; unknown email **401** (same message to avoid enumeration) |
| AC3 | **Protected** `GET/POST /todos` (and related routes) return **401** when unauthenticated | Authenticated user only sees **own** todos |
| AC4 | **Logout** / token invalidation path documented and working (refresh rotation or server-side invalidation per T2 design) | Re-using old refresh after logout fails |
| AC5 | **Rate limit** or lockout on repeated failed logins (threshold documented, even if simple) | Prevents trivial brute force on `/auth/login` |

## Out of scope

- Email verification and password reset flows (v2)
- OAuth / SSO (Google, etc.)
- Admin impersonation or role-based access beyond “authenticated user”
- Changing todo **business rules** unrelated to auth (filtering by `user_id` only)
