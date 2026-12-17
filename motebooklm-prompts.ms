# NotebookLM Video Overview Steering Prompts

Use these prompts in **NotebookLM** (`notebooklm.google.com`) under **Studio → Video Overview → Customize** after adding the corresponding day's GitHub notes as a source.

---

## Day 2: OAuth 2.0, OIDC & JWT Token Anatomy
```text
Create a clear, beginner-friendly visual explainer video for an engineer learning cloud identity from zero. Use real-world analogies throughout:
1. Explain an API as a digital waiter/reception desk.
2. Contrast OAuth 2.0 (Authorization = a hotel room keycard / valet key that grants limited access using an Access Token) vs. OIDC (Authentication = a passport / government ID card that proves who you are using an ID Token).
3. Visually break down a JWT (JSON Web Token) as a 3-part tamper-proof visitor badge (Header.Payload.Signature), highlighting the 4 key claims: iss (Issuer), sub (Subject), aud (Audience), and exp (Expiration), and showing how tampering with the payload breaks the cryptographic Signature.
4. Briefly contrast older XML-based SAML 2.0 with modern JSON-based OIDC.
5. End with a 15-second real-world troubleshooting scenario showing why a backend API rejects an ID Token and requires an Access Token instead. Keep the tone practical, visual, and jargon-free.

## Day 3: RBAC & Zero-Trust Conditional Access
```text
Create a beginner-friendly, visual explainer video for a cloud engineer learning RBAC and Conditional Access from zero. Use simple real-world analogies:
1. Explain RBAC (Role-Based Access Control) as an office badge system where permissions are bundled into Roles (Viewer, Contributor, Owner) and assigned to Groups rather than individual people, preventing messy manual access management.
2. Explain Scope (Organization vs. Project vs. Single Resource) using building access (Whole Campus vs. One Floor vs. One Server Room).
3. Explain Conditional Access as a smart "IF-THEN" security guard checking live signals (user, location/IP, managed device status, risk) before deciding to Allow, Require MFA, or Block access.
4. End with a 15-second troubleshooting scenario: why a user with the exact right password and the exact right RBAC role can still get blocked when logging in from an unmanaged personal laptop outside their country.
