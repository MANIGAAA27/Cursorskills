# Example Tester output — Authentication (task T6)

*Illustrative artifact matching the **tester** skill **Required output format**: test cases table + coverage map to AC#.*

## Test cases

| Id | Scenario | Input | Expected output | Type |
|----|----------|-------|-----------------|------|
| TC1 | Register valid user | `POST /auth/register` JSON `{email, password}` | **201**, user id or minimal body; **no** password/hash in response | integration |
| TC2 | Register duplicate email | Same `email` twice | Second call **409** or **400** per API contract | integration |
| TC3 | Login success | Valid credentials | **200** + token/cookie per design; can call `GET /todos` with **200** | integration |
| TC4 | Login wrong password | Valid email, wrong password | **401**, generic error body | integration |
| TC5 | Protected route without auth | `GET /todos` no auth header/cookie | **401** | integration |
| TC6 | User isolation | User A creates todo; User B lists todos | B does **not** see A’s todo | integration |
| TC7 | Logout invalidates refresh | Login → logout → `POST /auth/refresh` with old refresh | **401** | integration |
| TC8 | Password hash algorithm | Unit test on hash helper | Uses configured algorithm (e.g. argon2); verify not plaintext | unit |
| TC9 | Lockout / rate limit | N failed logins (N per spec) | **429** or temporary lock per AC5 | integration or e2e |

## Coverage map (test id → AC#)

| Id | AC# |
|----|-----|
| TC1 | AC1 |
| TC2 | AC1 |
| TC3 | AC2, AC3 |
| TC4 | AC2 |
| TC5 | AC3 |
| TC6 | AC3 |
| TC7 | AC4 |
| TC8 | AC1 (implicit: storage safety) |
| TC9 | AC5 |

**Gaps**: None for v1 auth slice; e2e through real browser optional if integration suite already hits AC1–AC5.
