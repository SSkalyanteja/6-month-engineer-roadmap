# Day 2: OAuth 2.0, OIDC & JWT Token Anatomy (Dec 14, 2026)

## 1. Plain-English Mental Models
- **API (Application Programming Interface):** A digital waiter/reception desk that receives requests from apps, checks permissions, and returns data from a server.
- **OAuth 2.0 (Authorization — "What can you access?"):** Lets App A access specific resources in App B without sharing the user's password (like a hotel room keycard or valet key). Issues an **Access Token**.
- **OIDC (OpenID Connect / Authentication — "Who are you?"):** Identity layer built on top of OAuth 2.0 that powers "Sign in with Google/Microsoft" (like a passport). Issues an **ID Token**.
- **SAML 2.0 vs. OIDC:** SAML 2.0 is an older XML-based enterprise SSO protocol; OIDC is the modern, lightweight JSON-based standard used for cloud APIs, mobile apps, and modern web apps.

## 2. Token Comparison
| Token Type | Protocol | Analogy | Target Recipient | Purpose |
| :--- | :--- | :--- | :--- | :--- |
| **ID Token** | OIDC | Passport / ID Card | Frontend Client App | Proves who signed in (`sub`, `email`, `name`). |
| **Access Token** | OAuth 2.0 | Hotel Room Keycard | Backend API / Server | Authorizes API requests based on granted scopes (`scp`). |

## 3. JWT (JSON Web Token) Anatomy (`Header.Payload.Signature`)
1. **Header:** Token type (`JWT`) and cryptographic signing algorithm (e.g., `RS256`).
2. **Payload (Claims):**
   - `iss` (**Issuer**): The Identity Provider that generated the token (e.g., `https://accounts.google.com`).
   - `sub` (**Subject**): Immutable unique ID of the user or service account.
   - `aud` (**Audience**): The exact client app or API intended to accept the token.
   - `exp` (**Expiration**): Unix timestamp after which the token is rejected.
   - `scp` / `roles`: Scopes or RBAC permissions attached to the token.
3. **Signature:** Cryptographic seal signed with the Issuer's private key. Any edit to the payload invalidates the signature immediately.

## 4. Hands-On Lab Completed
- Generated live OAuth 2.0 `access_token` and OIDC `id_token` via Google OAuth 2.0 Playground.
- Decoded the `id_token` on `jwt.io`, verified `iss`, `sub`, `aud`, and `exp` claims, and confirmed signature invalidation upon payload modification.
