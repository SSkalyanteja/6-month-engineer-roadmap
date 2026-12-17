# Day 3: RBAC & Zero-Trust Conditional Access (Dec 17, 2026)

## Recap (Days 1–2)
- **AuthN vs. AuthZ:** `401 Unauthorized` = identity not proven (`AuthN`); `403 Forbidden` = identity valid but missing permission (`AuthZ`).
- **OAuth 2.0 vs. OIDC:** OIDC issues an **ID Token** (who you are → frontend); OAuth 2.0 issues an **Access Token** (what you can access → backend API). Both use tamper-proof **JWTs** (`Header.Payload.Signature`).

## 1. RBAC (Role-Based Access Control)
- **Core Rule:** Never assign permissions directly to individual users. Bundle permissions into **Roles** (e.g., `Viewer`, `Contributor`, `Owner`), assign Roles to **Groups**, and add/remove users inside those Groups.
- **Scope:** The boundary where permissions apply (Organization → Subscription/Folder → Project → Single Resource). Always apply roles at the narrowest scope possible (Principle of Least Privilege).

## 2. Conditional Access (Zero-Trust Policy Engine)
Evaluates live context using an **IF (Signals) → THEN (Controls)** model even after AuthN and RBAC pass:
- **Signals:** User/Group, Location/IP, Device Compliance (managed vs. unmanaged), Application, Sign-in Risk.
- **Controls:** Allow, Require MFA, Require Compliant Device, or Block Access.

## 3. Troubleshooting Rule
- If a user has the correct password and the right RBAC role but is still blocked at sign-in, check **Sign-in Logs → Conditional Access** to inspect which signal or policy triggered the block before modifying IAM roles.
