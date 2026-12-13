# Decisions

| Decision | Rationale and implications |
| --- | --- |
| Preserve the Harly v0.5.3 baseline | Makes the initial runtime and test results comparable to a specific upstream release. Review dependency advisories before approving a deployment. |
| Use native development processes | The root startup script applies upstream migrations and starts Next.js against PostgreSQL on loopback. Existing upstream container files remain part of the imported source. |
| Keep Codespaces port 3000 private | Browser verification requires a GitHub session authorized for the Codespace. Database and test SMTP ports stay internal. |
| Isolate test databases | Integration and Playwright fixtures can mutate their dedicated databases while interactive app data stays separate. |
| Use disk storage and leave live providers unconfigured | Keeps the baseline independent of cloud storage and real email delivery. Playwright captures fixture email locally. |
| Mandatory work-package handoff (AP-07, 2026-12-07) | Record each task in STATUS.md, including blocked and documentation-only tasks; retain earlier evidence and distinguish implementation from verification. |
| EDU-MOD comments (AP-08, 2026-12-07) | Mark each coherent new or modified project-specific code block with its work-package ID and rationale. Document changes to non-commentable files and deletions in STATUS.md. Apply prospectively; no mass annotation. |
| Provisional university hosting (AP-09, 2026-12-07) | The project owner expects hosting via a university Codespace or comparable environment in Baden-Württemberg. Retain the native stack and local fallback. Platform, persistence, access, service availability and data protection approval remain unconfirmed. |
| Apply the Next.js 16.4.6 security patch (AP-11a, 2026-12-07) | Both Next.js and its ESLint configuration use 16.4.6. This patch includes the November advisory fixes and accepts the existing React, React DOM and Sharp versions. The audit found separate vulnerabilities in other dependencies. See [AP-11a verification](STATUS.md#ap-11a--nextjs-security-update). |
| Apply targeted dependency security updates (AP-11b, 2026-12-07) | Use the first fixed versions that cover all five AP-11a advisories. Keep overrides within the affected major versions and explicitly provide Vite's optional Terser peer so minification remains available. See [AP-11b verification](STATUS.md#ap-11b--dependency-security-remediation). |
| Disable the React debug channel in Codespaces development (AP-11b-LOGIN, 2026-12-13) | Login hydration depends on the debugging WebSocket when this channel is enabled. Keep the private HTTPS origin and scope the adjustment to Codespaces development. Production settings and authentication checks are unaffected. See [login verification](STATUS.md#ap-11b-login--password-sign-in-button-follow-up). |
