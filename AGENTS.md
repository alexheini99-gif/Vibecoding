# Educational recruitment platform

## Context

- Repository `alexheini99-gif/Vibecoding`. Use VS Code with Codex for development and GitHub Codespaces for application verification.
- Build an educational simulation for secondary school students in Germany. Students should be able to browse job listings independently, fill application forms, upload documents and submit simulated applications.
- Use synthetic identities, employers, vacancies and documents. The platform must never process actual job applications or communicate with real employers.
- German is the primary language for the eventual user interface. Preserve Harly's existing interface and workflows wherever reasonably possible.
- The initial setup has infrastructure scope only. Establish a reproducible Harly baseline before adding educational behavior or changing the UI.

## Technical requirements

- Use the official Harly codebase in [harly/](harly/) and retain its license, copyright and third-party notices. Read [Harly's agent instructions](harly/AGENTS.md) before working in that directory.
- Keep the backend lightweight and maintainable. Support self-hosting within a school network and offline operation after installation.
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

The product owner approves scope and architectural changes. ChatGPT handles planning and independent review; Codex handles implementation and QA. These are explicit roles, not automatically launched agents.

- Planning: read [agents/ARCHITECT.md](agents/ARCHITECT.md).
- Implementation: read [agents/DEVELOPER.md](agents/DEVELOPER.md).
- Verification: read [agents/QA.md](agents/QA.md).
- Review: read [agents/REVIEWER.md](agents/REVIEWER.md).

Before each work package, read relevant project documentation and upstream instructions. Follow the workflow PLAN → IMPLEMENT → TEST → REVIEW → APPROVE. Keep scope explicit; report blockers, assumptions, and deviations. Never treat a planned or implemented feature as verified without evidence. Update relevant documentation after each work package; maintain docs/STATUS.md as the handoff record once created. Do not push without user authorization.
