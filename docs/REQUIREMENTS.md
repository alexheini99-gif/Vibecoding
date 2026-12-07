# Requirements

## Infrastructure baseline

- Use the official Harly v0.5.3 source and preserve its license and third-party notices.
- Use GitHub Codespaces to verify installation, migrations, frontend, backend, and private forwarding on port 3000.
- Run Node.js, PostgreSQL, and tests as native processes. Use the checked-in dependency lockfile and the existing native startup script.
- Record checks that passed, failed, or remain outstanding in [STATUS.md](STATUS.md).

## Educational platform

- Support independent job browsing, form completion, document uploads, and simulated submissions for secondary school students in Germany.
- Use German as the primary language and preserve existing Harly workflows where practical.
- Use synthetic identities, employers, vacancies, and documents. Keep real applications and employer communication outside the platform.
- Support school-controlled hosting and offline operation after installation. Minimize data collection, retention, and reliance on external services.
- Keep secrets, databases, uploads, and student information out of Git.

Educational changes are deferred until after infrastructure verification.
