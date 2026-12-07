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
| Local frontend and backend | Passed | Headless Chromium rendered the setup form. Loopback requests returned HTTP 200 for `/setup`, `/api/health/live`, and `/api/health/ready`. |
| Private port 3000 gateway | Authenticated access outstanding | The external HTTPS endpoint responded with HTTP 302 to GitHub's forwarding sign-in page. Completing verification requires opening the port from a signed-in Codespaces browser and checking the UI and readiness route. |
| Upstream unit and default tests | Passed after environment fix | All 7 Turbo test tasks succeeded. Web reported 3,636 passed and 571 opt-in skips. The first run failed to collect several suites because `HARLY_URL` was missing. The updated README loads the local environment and sets the loopback origin. |
| Playwright production build | Blocked | Chromium and its system libraries installed. The upstream webpack build and a Turbopack retry both exited with code 143 during compilation, before browser tests could start on the standalone build. |
| Playwright development fallback | 5 passed, 4 failed | Ran all nine upstream specs with a temporary config serving native Next.js development on loopback. Kept the same fixture database, migrations, SMTP capture, and fresh temporary uploads. Four builder workflows and automation document recovery passed. The daily and hiring flows timed out after sign-in submission. The hiring test had already verified that the public application and its consent persisted. Localization and signing then received connection refused after the development server stopped. |
| Upstream lint | Passed | `TURBO_TELEMETRY_DISABLED=1 corepack pnpm lint` completed successfully. |
| Owner setup integration | Passed | Ran `src/setup.integration.test.ts` with `RUN_SETUP_INTEGRATION=1`. All 4 tests passed. |
| Web PostgreSQL integration | Failed | The README command reported 513 passed, 3 failed, and 63 skipped. Candidate directory load passed an undefined role key into the query. Pipeline stage placement and demo cleanup required PostgreSQL's `SET` privilege on `session_replication_role`. |
| Privileged fixture retry | Passed | Pipeline stage placement and demo cleanup passed all 6 tests in two suites on a freshly migrated database. A temporary fixture login had only the additional `SET ON PARAMETER session_replication_role` grant. The database and login were removed afterward. |
| Isolated automation and signing integration | Failed | 61 passed and 4 failed across 7 files. The retry with a 20-second test timeout passed both auto-score tests. The multi-signer test then reached an assertion where the expected object omitted fields returned by the scheduler. The lease suite expected the expired envelope to be `voided` and received `expired`. |
| Maintenance scripts | Passed | `node --test tooling/scripts/*.test.mjs` passed all 12 tests. |

The isolated automation run used a separately migrated local database named
`harly_automations_verify_<timestamp>`, supplied as both `DATABASE_URL` and
`AUTOMATIONS_TEST_DATABASE_URL`. The seven suites covered graph leases,
AI jobs and proposals, concurrent edits, AI chat data, auto-score events, and
native multi-signer continuation. The fixture database was removed after each run.

## Outstanding work

- Verify the private forwarded UI and readiness endpoint in an authorized browser session.
- Verify a fictional candidate attachment upload in the browser and confirm the stored attachment in the dashboard.
- Complete a production build and rerun Playwright. Follow up on the candidate directory fixture and the signing integration assertions.
- Review the security notice emitted by Next.js 16.4.1 before approving any deployment.
- Verify operation without Internet access and production service management, scheduling, and backup and restore on a school-controlled host.

See the [verification commands](../README.md#verification-in-codespaces).
