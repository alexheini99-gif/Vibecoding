# Roadmap

The current verification state and historical evidence are maintained in [STATUS.md](STATUS.md). Complete the technical baseline before educational feature changes.

## 1. Technical baseline — current phase

| Work package | Scope | Execution environment |
| --- | --- | --- |
| AP-01–AP-10 | Initial setup, baseline tests, authentication fix, project rules and static review | Historical evidence in STATUS.md; remaining checks below |
| AP-11 / AP-11a | Next.js advisory review and patch | Patch published; forwarded administrator sign-in and dashboard check pending |
| AP-11b | Remaining dependency advisories; repeat AP-11a smoke checks | Dependency remediation verified; forwarded administrator check pending |
| AP-12 | Production build; investigate previous exit 143 | Codespaces |
| AP-13 | Integration failures and authentication regression tests, including ingress trust checks from AP-10 | Codespaces |
| AP-14 | Production Playwright tests; fresh onboarding and relevant settings/account flows | Codespaces |
| AP-15 | Fictional end-to-end application, document upload and dashboard confirmation | Codespaces and authorized browser |
| AP-16 | Fresh provisioning, creation log, Corepack and workspace inventory; assess reproducible VS Code extension configuration | GitHub and Codespaces |
| AP-17 | Consolidate technical verification and outstanding risks; record baseline revision | GitHub |

**Next action:** Complete the AP-11b administrator check using the private forwarded port and the direct `/login` route. The AP-12 production build remains unexecuted.

## 2. Classroom deployment prerequisites

Before classroom deployment, review dependency advisories and confirm the provisional university hosting platform in Baden-Württemberg, student access, HTTPS, persistence, backups, service lifecycle, responsibilities and data protection approval. Verify offline operation as a desirable capability and retain school-network hosting as fallback. Technical baseline sign-off does not itself constitute classroom deployment approval.

## 3. Educational design

Define the German-language student workflow and synthetic data model. Review the upstream recruiting, messaging, and integration surfaces against the simulation requirements.

## 4. Educational implementation

Implement and verify the agreed simulation scope using fictional listings, applicants, and attachments.
