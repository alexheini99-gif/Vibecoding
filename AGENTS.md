# Educational recruitment platform

## Context

- Repository `alexheini99-gif/Vibecoding`. Use VS Code with Codex for development and GitHub Codespaces for application verification.
- Build an educational simulation for secondary school students in Germany. Students should be able to browse job listings independently, fill application forms, upload documents and submit simulated applications.
- Use synthetic identities, employers, vacancies and documents. The platform must never process actual job applications or communicate with real employers.
- German is the primary language for the eventual user interface. Preserve Harly's existing interface and workflows wherever reasonably possible.
- The initial setup has infrastructure scope only. Establish a reproducible Harly baseline before adding educational behavior or changing the UI.

## Technical requirements

- Use the official Harly codebase in [harly/](harly/) and retain its license, copyright and third-party notices. Read [Harly's agent instructions](harly/AGENTS.md) before working in that directory.
- Keep the backend lightweight and maintainable. The provisional deployment target is a Codespace or comparable university-managed development/hosting environment at a higher-education institution in Baden-Württemberg. Keep school-network self-hosting as a fallback and offline operation after installation as a desirable capability.
- Run the app, PostgreSQL and test tools as native processes. Use the GitHub Codespaces development environment with port forwarding. Keep Docker and Docker Compose out of the application setup, deployment and testing path.
- Minimize external dependencies and services. Avoid mandatory cloud infrastructure and paid services for school operation.
- Use Codespaces for all application-level runtime and integration verification. Run existing checks with the upstream toolchain, verify both frontend and backend, and check browser access through the forwarded port.
- Record what actually ran and what could not run. If Codespaces is unavailable, prepare configuration and document the outstanding checks.

## Development principles

- Prefer simple, modular changes. Reuse existing components and avoid new frameworks without justification.
- Keep changes within scope and avoid speculative features. Record upstream architectural conflicts before making fundamental changes.
- Minimize collection and retention of data. Keep secrets, databases, uploads and student information out of Git.
- Keep setup, testing and startup reproducible. See the [native setup guide](README.md).
- Preserve existing project files and avoid force-pushing.

## Agent roles and handoffs

The user is the project owner and may issue instructions directly to any assistant, regardless of role. ChatGPT typically handles planning and independent review; Codex typically handles implementation and QA. These are flexible responsibility profiles, not exclusive permissions or automatically launched agents.

### Direct instructions and flexibility

- Treat the user's explicit task as authorization to perform that task, even if it belongs to another role or bypasses the normal workflow. Do not refuse, redirect to another assistant, or require a separate architect plan, formal work package, review, or approval solely because of role boundaries.
- Direct user instructions may supersede project workflow defaults and earlier project decisions within their stated scope. A direct request for an architectural change constitutes approval of that change. Flag material tradeoffs and record changes to agreed requirements; do not infer authorization for unrelated changes.
- Apply relevant role guidance as needed, including multiple roles in the same session. For clear, low-risk tasks, proceed immediately; ask only when essential information is missing or genuine authorization, safety, security or technical constraints require it.
- Preserve applicable platform/tool restrictions, legal obligations, privacy safeguards and repository security. Never interpret role flexibility as permission to expose secrets, use real student data in public repositories, or claim unexecuted tests passed.
- Explicit requests to commit or push authorize the requested Git operation; otherwise follow the existing push restriction.

- Planning: read [agents/ARCHITECT.md](agents/ARCHITECT.md).
- Implementation: read [agents/DEVELOPER.md](agents/DEVELOPER.md).
- Verification: read [agents/QA.md](agents/QA.md).
- Review: read [agents/REVIEWER.md](agents/REVIEWER.md).

Before each work package, read relevant project documentation and upstream instructions. Use PLAN → IMPLEMENT → TEST → REVIEW → APPROVE as the default workflow for substantial work; combine or skip stages when appropriate to the user's direct request, while reporting any verification that remains outstanding. Keep scope explicit; report blockers, assumptions, and deviations. Never treat a planned or implemented feature as verified without evidence. Update relevant documentation after each work package; maintain docs/STATUS.md as the mandatory handoff record. Do not push without user authorization.

## Work package documentation (AP-07)

- After every work package, including investigation, documentation-only and blocked tasks, append a dated entry to [docs/STATUS.md](docs/STATUS.md). Preserve earlier entries and reconcile the overview table when applicable.
- Include the work package ID/title, date, status (Pending, In Progress, Completed, Partially Verified or Blocked), changes, affected files, actual verification and results, remaining blockers, and recommended next step. Include the reviewed or associated code commit when known; do not require a self-referential commit hash.
- Distinguish planned, implemented and verified functionality. Never mark unexecuted tests as passed. Record important decisions in docs/DECISIONS.md and update requirements or architecture when affected.
- Direct tasks without an existing ID may use a descriptive unique identifier. Documentation-only tasks may be performed locally or via GitHub without a Codespace. Runtime and integration verification still takes place in Codespaces.
- Never record credentials, tokens, private session data or student information. Commit and push when authorized; report any unpublished changes.

## Project-specific code comments (AP-08)

- Comment every new or modified project-specific logical code block with the prefix `EDU-MOD [<work-package-id>]:` and a concise explanation of its purpose and rationale. Use the language-appropriate comment syntax, including in scripts and test code. For direct tasks without an assigned AP, use their descriptive identifier.
- Explain non-obvious behavior, constraints, security-sensitive changes and workarounds. One meaningful comment per coherent modification is sufficient; avoid redundant line-by-line commentary and never include secrets.
- For deletions, renames, generated files, lockfiles, or formats that cannot safely contain comments (such as strict JSON), document the path, affected element and rationale in docs/STATUS.md instead. Preserve format validity and upstream notices.
- Review existing markers when modifying a previously marked block; keep comments accurate. Apply the convention prospectively, without bulk annotation or unrelated changes to imported Harly source. Flag unmarked historical project changes during relevant reviews rather than silently rewriting them.

## Provisional hosting target (AP-09)

- University-provided hosting in Baden-Württemberg is a provisional planning assumption reported by the project owner, not a confirmed deployment agreement. Do not assume it is GitHub Codespaces, a permanent production service, or approved for student data until confirmed.
- Retain the native Node.js/PostgreSQL architecture and avoid new hosting-specific dependencies or database migrations solely because of this assumption. GitHub Codespaces remains the application verification environment; development ports stay private.
- Before classroom deployment, confirm platform type, access for students without unnecessary personal accounts, HTTPS, persistent database/upload storage, service lifecycle and availability, quotas, backups/restore, administrator responsibilities, and applicable data protection approval. Use fictional data only in the meantime.
