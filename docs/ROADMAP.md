# Roadmap

The current verification state and historical evidence are maintained in [STATUS.md](STATUS.md). Complete the technical baseline before educational feature changes.

## 1. Technical baseline — current phase

| Work package | Scope | Execution environment |
| --- | --- | --- |
| AP-01–AP-10 | Initial setup, baseline tests, authentication fix, project rules and static review | Historical evidence in STATUS.md; remaining checks below |
| AP-11 / AP-11a | Next.js advisory review and patch | Patch published; Codespaces runtime follow-up completed |
| AP-11b | Remaining dependency advisories; repeat AP-11a smoke checks | Completed in Codespaces |
| AP-12 | Production build and exit 143 investigation | Completed via the clean Turbopack build in AP-12a. The default upstream webpack command still has the documented signal failures. |
| AP-12a | Production runtime and fresh admin workflow through private HTTPS | Verified via an Origin-preserving loopback TLS relay in Codespaces. Codespaces web forwarding remains unsuitable for the verified production admin workflow. |
| AP-13 | Integration failures and authentication regression tests, including ingress trust checks from AP-10 | Codespaces |
| AP-14 | Production Playwright tests; fresh onboarding and relevant settings/account flows | Codespaces |
| AP-15 | Fictional end-to-end application, document upload and dashboard confirmation | Codespaces and authorized browser |
| AP-16 | Fresh provisioning, creation log, Corepack and workspace inventory; assess reproducible VS Code extension configuration | GitHub and Codespaces |
| AP-17 | Consolidate technical verification and outstanding risks; record baseline revision | GitHub |

AP-12 and AP-12a verified the Turbopack build and production runtime through local private HTTPS in Codespaces. Codespaces browser gateway compatibility and the default webpack build remain unresolved. AP-13 is pending.

## 2. Classroom deployment prerequisites

Before classroom deployment, review dependency advisories and confirm the provisional university hosting platform in Baden-Württemberg, student access, HTTPS, persistence, backups, service lifecycle, responsibilities and data protection approval. Verify offline operation as a desirable capability and retain school-network hosting as fallback. Technical baseline sign-off does not itself constitute classroom deployment approval.

## 3. Educational design

Define the German-language student workflow and synthetic data model. Review the upstream recruiting, messaging, and integration surfaces against the simulation requirements.

## 4. Educational implementation

Implement and verify the agreed simulation scope using fictional listings, applicants, and attachments.
