# Project status

## Initial Codespaces verification

Verification ran in GitHub Codespaces on December 6, 2026, from project baseline
`16e20631b66f51d178697056db7d84dc6d8c4cbb`. The workspace used Ubuntu 24.04.5,
Node.js 22.23.5, pnpm 9.15.0, and PostgreSQL 16.15.

| Check | Result | Evidence |
| --- | --- | --- |
| Sync with `origin/main` | Passed | `git pull --ff-only origin main` reported up to date. The initial worktree was clean. |
| Codespaces configuration and dependency install | Passed | Parsed the development configuration, confirmed port 3000 is configured for forwarding, checked startup script syntax, and ran `bash scripts/harly-native.sh setup` with the frozen lockfile. |
| PostgreSQL and migrations | Passed | Native PostgreSQL listened on `127.0.0.1:55432`. The migration verifier matched 169 files, 169 journal entries, and 169 database rows in both the app and integration databases. |
| Native app startup | Passed on retry | `bash scripts/harly-native.sh start` migrated the app database and started Next.js on `0.0.0.0:3000`. The first run exited after a Next.js dependency security notice. The second started with the same pinned version. |
| Private port 3000 gateway | Authenticated access outstanding | The external HTTPS endpoint responded with HTTP 302 to GitHub's forwarding sign-in page. Completing verification requires opening the port from a signed-in Codespaces browser and checking the UI and readiness route. |
| Maintenance scripts | Passed | `node --test tooling/scripts/*.test.mjs` passed all 12 tests. |

## Outstanding work

- Verify the private forwarded UI and readiness endpoint in an authorized browser session.
- Verify a fictional attachment upload and confirm the stored attachment in the dashboard.
- Review the security notice emitted by Next.js 16.4.1 before approving any deployment.
- Verify operation without Internet access and production service management, scheduling, and backup and restore on a school-controlled host.

See the [verification commands](../README.md#verification-in-codespaces).
