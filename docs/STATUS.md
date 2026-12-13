aw# Project status

## Work package status

Current handoff as of 13 December 2026, based on published main through `b0c34be` (13 December). Historical records below retain their original test outcomes; later evidence supersedes earlier pending items only where explicitly verified. AP-04 through AP-06 group the original baseline evidence by verification area.

| Work package | Status | Evidence and remaining checks |
| --- | --- | --- |
| AP-01 – Agent Initialization | Complete | Repository synchronization and project and role instruction review were recorded. |
| AP-02 – Codespaces Configuration Verification | Static review complete. Runtime partially verified. | The baseline ran in Codespaces. Fresh provisioning and creation-log inspection remain outstanding. |
| AP-03 – Dependency Verification | Partially verified. The Windows session was blocked. | A separate Codespaces run recorded the installed Node.js, pnpm and PostgreSQL versions and a successful frozen-lockfile setup. Creation-hook completion, the Corepack version and the workspace dependency inventory remain outstanding. |
| AP-03a – Documentation Merge Cleanup | Complete | Reconciled the earlier merge conflict; historical evidence retained. |
| AP-04 – Native database and app startup | Verified in Codespaces | Native PostgreSQL, both sets of migrations and native Next.js startup passed. Startup passed on retry. |
| AP-05 – Browser and API access | Partially verified | Loopback health and authenticated forwarded UI passed (AP-05c, before update). Forwarded readiness and synthetic attachment upload with dashboard confirmation remain outstanding. |
| AP-05a – Browser Access Verification | Historical checks complete; follow-up in AP-05c | Native health passed; authenticated forwarded UI was subsequently verified in AP-05c. Forwarded readiness remains unverified. |
| AP-05b – Initial administrator signup investigation | Cause identified | Better Auth rejected the signup origin with HTTP 403. The database had no administrator and setup was incomplete. Signup subsequently passed in AP-05c. |
| AP-05c – Authentication Fix | Core flow verified; follow-up pending | Through the Codespaces gateway, setup authorization, administrator registration, workspace creation, fresh email login, dashboard access, and a dashboard Server Action returned HTTP 200. |
| AP-06 – Baseline tests | Mixed results | Default tests, lint, owner setup integration and maintenance scripts passed. Web PostgreSQL and isolated automation and signing integration reported failures. The privileged fixture retry passed. The production build was blocked and development Playwright had four failures. |
| AP-07 – Documentation Standard | Complete | Mandatory work-package handoff and evidence requirements added to AGENTS.md. |
| AP-08 – Project-specific code comments | Complete | EDU-MOD convention added to AGENTS.md, with documentation fallback for non-commentable files and deletions. |
| AP-09 – Provisional university hosting | Complete (documentation only) | Hosting assumptions and outstanding deployment checks recorded; hosting itself is not confirmed or verified. |
| AP-10 – Authentication code review | Static review complete; follow-up required | No confirmed critical defect in reviewed diff. Proxy trust boundary, automated regression coverage and remaining browser flows require verification. |
| AP-11 – Next.js security review | Completed | Identified the November 2026 Next.js advisories and recommended a patch release. AP-11a records remediation and its verification limits. |
| AP-11a – Next.js Security Update | Completed | The seven Next.js advisories cleared. Native startup and health passed. The AP-11b login follow-up verified forwarded administrator sign-in and dashboard access. |
| AP-11b – Remaining dependency security remediation | Completed | All five advisories cleared. Frozen installation, lint, typecheck and native health passed. The login follow-up verified administrator dashboard access through the private forwarded address. |
| AP-12 – Production build | Completed via AP-12a | Clean Turbopack standalone build and production authentication verified through private loopback TLS. The default webpack build and Codespaces HTTP gateway limitations remain. |
| AP-12a – Production runtime verification | Completed | Fresh administrator sign-in, workspace activation and dashboard actions passed through the Origin-preserving local HTTPS ingress. |
| AP-13 – Integration tests | Pending | Investigate baseline failures and add authentication regression coverage. |
| AP-14 – Playwright tests | Pending | Repeat against production build; verify fresh onboarding and authentication flows. |
| AP-15 – Application workflow | Pending | Fictional application, attachment upload and dashboard confirmation. |
| AP-16 – Reproducibility | Pending | Fresh creation hook, Corepack/inventory and project extension configuration. |
| AP-17 – Baseline sign-off | Pending | Consolidate verification evidence; no classroom deployment approval implied. |

## Current handoff

The AP-11b production audit cleared the then-known advisories with audit exclusions removed. AP-12a verified a clean Turbopack standalone build and two production administrator sessions over private loopback HTTPS inside Codespaces. The Codespaces web gateway still has the AP-12 Origin mismatch, and webpack remains unverified. Keep the port private and use fictional data. Hosting, offline operation, service lifecycle, backups and data protection checks remain deployment follow-ups. See the [roadmap](ROADMAP.md) for execution order.

## Commit reconciliation

| Published commit | Actual scope | Relationship to work packages |
| --- | --- | --- |
| `7f634d4` – 1st in Codespace | README and five project documents | Initial baseline verification documentation (AP-02–06). |
| `11fc160` – Codespace 2nd | README and status | Test commands and baseline evidence (AP-03–06). |
| `b5052ad` – Merge branch main | STATUS.md | Historical merge conflict, subsequently resolved by `c88768d` (AP-03a). |
| `3f34eff` – Codespace v3 | Web manifest, lockfile, upstream changelog, decisions and status | AP-11a security patch and Windows verification; title does not establish Codespaces execution. |
| `90ba3f2` – Codespace commit 4 | Web, auth and workspace manifests, lockfile, upstream changelog, decisions and status | AP-11b security updates. The dated AP-11b entry records the subsequent verification against the published changes. |

The project owner reports that some commits were made following restarts. These are grouped by their actual contents rather than treated as independent completed work packages. No history is rewritten. Only the published main branch was visible during reconciliation; unpushed workspace changes are not covered.

## AP-01 – Agent Initialization

| Item | Result |
| --- | --- |
| Completion | Complete on 7 December 2026 |
| Synchronization | Local `main` and GitHub's `origin/main` both pointed to `16e20631b66f51d178697056db7d84dc6d8c4cbb` when checked before this documentation change. The working tree was clean. |
| Execution environment | Local Windows workspace at `D:\Vibecoding` in VS Code with Codex. The Codespaces environment markers were absent. |
| Verification | Confirmed the live GitHub branch tip and read `AGENTS.md` and all four role definitions in `agents/`. Application verification was outside AP-01 scope. |
| Remaining blockers | None for AP-01. Application verification requires an active GitHub Codespace. |

Preserve Harly's existing interface and licensing while establishing a reproducible native baseline. The eventual German-language simulation is for secondary school students and uses fictional data exclusively. It must never process real applications or contact real employers. Keep school-network operation local and available offline after installation. Run application verification in Codespaces with native processes and private forwarded ports.

Architect, Developer, QA and Reviewer are flexible responsibilities. Direct user instructions guide the work, and one assistant can combine the roles without a formal handoff or a separate role-based approval.

## AP-02 – Codespaces Configuration Verification

| Item | Result |
| --- | --- |
| Completion | Static review complete on 7 December 2026. The baseline runtime checks below provide partial confirmation. |
| Reviewed revision | `main` at `c34d6cc0e4e8696b971baf7d42b34bef603f977a` |
| Execution environment | Local Windows workspace at `D:\Vibecoding`. `CODESPACES`, `CODESPACE_NAME` and `GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN` were absent. |
| Blocker | Live provisioning, startup and browser verification require an active GitHub Codespace and a work package that authorizes execution. |

### Completed checks

- Read the project and QA instructions and reviewed [the dev container configuration](../.devcontainer/devcontainer.json) and [its native setup script](../scripts/harly-native.sh). JSON parsing, the lifecycle shell syntax, Bash syntax and Git line-ending checks passed.
- Confirmed availability of the Ubuntu 24.04 image, Node.js 22.23.5 Linux releases, pnpm 9.15.0 and Ubuntu's PostgreSQL 16 package. Node and pnpm match Harly's workspace metadata. The published image metadata declares `vscode` as its remote user. [Ubuntu base image](https://github.com/devcontainers/images/tree/main/src/base-ubuntu) · [Node.js release checksums](https://nodejs.org/dist/v22.23.5/SHASUMS256.txt) · [pnpm package metadata](https://registry.npmjs.org/pnpm/9.15.0) · [Ubuntu package](https://packages.ubuntu.com/noble/postgresql-16)
- Traced the native startup through PostgreSQL's `initdb`, `pg_ctl` and `psql`, Harly's existing `db:migrate:local` target, and the web package's `next dev`. Git ignores the generated environment file, database and uploads. The app port is 3000, while PostgreSQL listens on loopback at port 55432. Codespaces supplies the variables used to build the HTTPS browser origin. [Codespaces environment variables](https://docs.github.com/en/codespaces/developing-in-a-codespace/default-environment-variables-for-your-codespace) · [Port forwarding defaults](https://docs.github.com/en/codespaces/reference/security-in-github-codespaces#port-forwarding)

### Findings and prerequisites

- The configuration leaves `waitFor` at its default, so the editor can become available before `postCreateCommand` finishes. Wait for the creation log to show successful setup before starting Harly. [Dev Container lifecycle schema](https://github.com/devcontainers/spec/blob/main/schemas/devContainer.base.schema.json)
- Creation runs the setup script, which starts the project PostgreSQL cluster after dependency installation. Ubuntu's packaging may also create a default system cluster. Confirm the application uses the workspace cluster on port 55432 during live verification.
- Keep `harly/.env.local` with its corresponding database state. If the file is lost while the cluster survives, setup generates a new password but skips rotation for the existing database role. Startup then fails authentication until the credentials are reconciled.
- Initial provisioning requires package registry access, a writable workspace, and a non-root lifecycle user with working `sudo`. Confirm Node.js/Corepack, Bash, OpenSSL, `flock`, the `C.UTF-8` locale, and availability of ports 3000 and 55432 in the Codespace. Playwright additionally requires Chromium and its system libraries for browser tests.

### Runtime follow-up

AP-02 itself used metadata inspection and syntax checks only. The separate
Codespaces run below confirmed native setup, migrations, loopback health and
local setup-form rendering. Fresh provisioning and successful completion of the
creation hook still need creation-log evidence. Authenticated access to the
forwarded setup UI and readiness endpoint remains outstanding.

## AP-03 – Dependency Verification

| Item | Result |
| --- | --- |
| Completion | The 7 December 2026 Windows session was blocked from accessing Codespaces. The separate Codespaces run partially verifies dependency setup. |
| Reviewed revision | `main` at `fa04e10247e4cec15c4598140752cb5fa357885b` |
| Execution environment | Local Windows workspace at `D:\Vibecoding`. `CODESPACES`, `CODESPACE_NAME` and `GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN` were absent. |
| Access blocker | With the available GitHub login, the repository Codespaces listing returned HTTP 404 and the authenticated user listing returned HTTP 403. The availability of a remote Codespace remains unknown. |
| Affected files | `docs/STATUS.md` only |

### Verification results

| Check | Result |
| --- | --- |
| Expected toolchain | Confirmed from repository files. The lifecycle configures Node.js 22.23.5, pnpm 9.15.0 and PostgreSQL 16. The Node and pnpm versions agree with Harly's package metadata. The pnpm workspace file and lockfile are present. |
| `postCreateCommand` completion | Unverified. The Codespace creation log was inaccessible from this session. |
| Installed toolchain | No versions collected in the Windows session. The Codespaces run recorded Node.js 22.23.5, pnpm 9.15.0 and PostgreSQL 16.15. The exact Corepack version remains unrecorded. |
| Installed Harly workspace dependencies | The separate Codespaces run passed manual native setup with the frozen lockfile. Creation-hook installation and the separate workspace inventory below remain unverified. |

### Outstanding dependency checks

Use an accessible Codespace for this repository. Open **Codespaces: View Creation Log** and check that `postCreateCommand` finished successfully, including the frozen pnpm installation and the setup command. [GitHub Codespaces creation logs](https://docs.github.com/en/codespaces/troubleshooting/github-codespaces-logs?tool=vscode)

From the repository root in the Codespace, collect the installed versions and workspace installation evidence. The Corepack setting keeps these checks from fetching a missing pnpm version. [Corepack environment variables](https://github.com/nodejs/corepack#environment-variables)

```bash
(
  set -e
  test "${CODESPACES:-}" = true
  cd harly
  node --version
  corepack --version
  export COREPACK_ENABLE_NETWORK=0
  corepack pnpm --version
  /usr/lib/postgresql/16/bin/postgres --version
  /usr/lib/postgresql/16/bin/psql --version
  test -r node_modules/.modules.yaml
  test -x apps/web/node_modules/.bin/next
  test -x packages/db/node_modules/.bin/tsx
  corepack pnpm list --recursive --depth 0
)
```

## AP-03a – Documentation Merge Cleanup

Completed on 7 December 2026. Resolved the committed conflict in this file and
reconciled the Windows session records with the Codespaces baseline results.
Scanned project documentation for unresolved Git conflict markers and found none.
The work was limited to documentation. No dependencies were installed and no
application tests ran for AP-03a.

## AP-04 to AP-06 – Codespaces verification results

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

### Outstanding work at the initial baseline (historical)

- Review the creation log from a fresh Codespace and capture the Corepack version and workspace dependency inventory described under AP-03.
- Verify the private forwarded UI and readiness endpoint in an authorized browser session.
- Verify a fictional candidate attachment upload in the browser and confirm the stored attachment in the dashboard.
- Complete a production build and rerun Playwright. Follow up on the candidate directory fixture and the signing integration assertions.
- Review the security notice emitted by Next.js 16.4.1 before approving any deployment.
- Verify operation without Internet access and production service management, scheduling, and backup and restore on a school-controlled host.

See the [verification commands](../README.md#verification-in-codespaces).

## AP-05a – Browser Access Verification

Checked on 7 December 2026 in the repository's GitHub Codespace at
`c88768deb835511cc6bc0e5745741938005da8fa`. The workspace was clean and
`git pull --ff-only origin main` reported it was already up to date.

| Check | Result | Evidence |
| --- | --- | --- |
| Native startup | Passed on retry | Port 3000 initially had no listener. `bash scripts/harly-native.sh start` started PostgreSQL and applied migrations. The first web process exited after the Next.js 16.4.1 security notice. The retry continued after the reminder and listened on `0.0.0.0:3000`. |
| Loopback setup route | Passed over HTTP | `GET /setup` returned HTTP 200. |
| Loopback liveness and readiness | Passed | `GET /api/health/live` and `GET /api/health/ready` each returned HTTP 200 with JSON status `ok` and Harly version `0.5.3`. |
| Private port 3000 gateway | Sign-in gate verified | Unauthenticated HTTPS requests to the forwarded `/setup` and both health routes returned HTTP 302 to GitHub's forwarding sign-in page. Port visibility was left as configured. |
| Authenticated browser access | Outstanding | This session had no authenticated browser for the private forwarding gateway. Forwarded UI rendering and health responses after sign-in remain unverified. |

To finish the browser check, open this repository's Codespace in VS Code while
signed in with the GitHub account that has access to it.

1. Open **Ports** and confirm **Harly web and API** on port **3000** is
   **Private**. If the entry is missing, use **Forward a Port**, enter `3000`,
   and confirm private visibility.
2. Select **Open in Browser** for port 3000 and complete any GitHub sign-in
   prompt with the authorized account. Open `/setup` for first-time owner setup
   or use the Harly sign-in page if an owner already exists.
3. On the same forwarded HTTPS origin, open `/api/health/live` and
   `/api/health/ready`. Confirm that the Harly page renders and both routes
   return HTTP 200 with JSON status `ok`. Record the result here.

The native process was left running after verification. If the Codespace has
since stopped, reopen it and run `bash scripts/harly-native.sh start` from the
repository root when port 3000 has no listener. The recorded Next.js security
notice remains a deployment follow-up. AP-05a required no infrastructure or
application code changes and ran no test suites.

## AP-05b – Initial administrator signup investigation

Investigated on 7 December 2026 in the running GitHub Codespace at
`c6b85f0`. The server log shows `POST /api/setup/claim` returned HTTP 200
and `GET /signup` returned HTTP 200. At 16:30:59 UTC Better Auth reported
`Invalid origin: http://localhost:3000` and
`POST /api/auth/sign-up/email` returned HTTP 403. The origin check stopped
the request before account creation.

- **Setup validation.** The claim route compares the submitted setup token
  against the configured value before reserving a 15-minute claim for the
  configured administrator email. The successful claim response shows that
  this step passed. Signup requires the matching unexpired claim cookie and
  email for the initial administrator. Setup uses a secure, same-origin
  claim cookie with the forwarded HTTPS configuration. The signup form
  requires a name, an email, and matching passwords of at least eight
  characters. After signup, setup completion requires an authenticated
  session and a valid claim before creating the workspace and owner
  membership.
- **Existing accounts.** A read-only transaction against the running
  application's PostgreSQL database returned zero users, credential
  accounts, owner or admin memberships, and organizations. The bootstrap
  row had a current reservation at query time and showed setup incomplete
  with no owner recorded.
- **Email verification.** Better Auth has email/password signup enabled
  and `requireEmailVerification: false`. Email verification did not block
  creation. The configured administrator email still has to match the
  reserved email.
- **Origin configuration.** The running process had `HARLY_URL` set to the
  Codespaces port 3000 HTTPS origin and included that origin in
  `HARLY_DEV_ORIGINS`. The development allowlist excluded
  `http://localhost:3000`. Better Auth uses the canonical URL as its base
  URL and checks the request origin against its trusted origins. Its
  middleware logged the rejected origin, but the available logs do not
  establish whether the browser or a forwarding layer supplied or caused
  the localhost value.

To verify a later retry, use **Open in Browser** for private port 3000 and
keep the setup claim, signup, and onboarding on the same forwarded HTTPS
origin. If signup still reports an invalid origin, inspect the browser
Network entry for the signup request URL and its Origin and Referer headers.
Do not capture cookies or request bodies in the project record. AP-05b
submitted no new signup and changed no application code, database records,
credentials, or authentication configuration.

## AP-05c – Authentication Fix

Implemented on 7 December 2026 in the native GitHub Codespace. The latest
failed attempt reached the app: at 16:42 UTC the setup claim returned HTTP 200,
then Better Auth rejected signup with HTTP 403 after seeing
`http://localhost:3000`. The client uses a relative auth endpoint and the
server trusts the canonical forwarded HTTPS URL. The failure matches the
[reported Codespaces forwarding rewrite](https://github.com/orgs/community/discussions/147513):
the proxy can replace the same-origin browser Origin with the local HTTP
listener while leaving the public Host and Referer. The exact headers from
the user's failed browser request were unavailable.

- `harly/apps/web/src/app/api/auth/[...all]/route.ts` restores the canonical
  Origin for auth POST requests in Codespaces development only. It requires the
  configured forwarded HTTPS URL, a matching host and HTTPS Referer,
  `Sec-Fetch-Site: same-origin`, and the exact loopback origin
  `http://localhost:3000`. Better Auth still applies its origin and CSRF checks.
  Localhost stays outside the trusted-origin list. The gateway form of the
  request must have a port 3000 loopback Host, an exact forwarded hostname,
  and HTTPS forwarding metadata in addition to the browser-side checks.
- `harly/apps/web/src/app/(public)/setup/SetupClaimForm.tsx` reads the actual
  input on submit. This lets a browser-filled value work without a React change
  event. The empty field is handled by native required-field validation. The
  pending and completed states still disable submission.
- `harly/CHANGELOG.md` records the compatibility fixes under Unreleased.

| Check | Result | Evidence |
| --- | --- | --- |
| Signup origin rejection | Reproduced | Before the fix, a local request replay with the forwarded Host, matching Referer, same-origin fetch metadata, loopback Origin, and an empty signup body returned HTTP 403 `INVALID_ORIGIN`. |
| Origin restoration | Passed in replay | After the fix, the same request reached signup body validation and returned HTTP 400 `VALIDATION_ERROR`. No signup was attempted with a valid body. |
| Origin rejection preserved | Passed in replay | Cross-site fetch metadata, an unrelated Referer, a mismatched Host, and an unrelated Origin each returned HTTP 403 `INVALID_ORIGIN`. |
| Setup input interaction | Passed in loopback Chromium | Setting the input value without dispatching a change event left the button usable. Submitting an intentionally invalid fixture value returned HTTP 401 and rendered the form error. |
| Static checks | Passed | ESLint on both changed TypeScript files and `git diff --check` passed. |
| Private forwarded browser flow | Pending | The unauthenticated gateway returned HTTP 302. A signed-in browser is still needed to verify valid setup authorization, account creation, workspace onboarding, fresh login, and dashboard access. |

### Signed-in browser verification

1. In the Codespace **Ports** tab, confirm that port **3000** is **Private** and
   select **Open in Browser**. Sign in to GitHub with an account that can access
   the Codespace. Use the forwarded HTTPS URL in a regular browser tab.
2. Reload `/setup` and authorize with the existing setup token from the local
   configuration. If another browser session still holds a claim, use that tab
   or wait for its 15-minute claim to expire. Keep the claim and signup in the
   same browser session.
3. On `/signup`, enter the configured initial administrator email and a
   password, then complete onboarding with a fictional workspace. Confirm the
   dashboard loads.
4. Sign out, open `/login` on the same HTTPS origin, sign in with the new
   administrator, and confirm the dashboard loads again. Record only outcomes
   and sanitized errors. If signup is still rejected, compare the request
   origin and referrer in the browser with the server log without recording
   cookies or request bodies.

### Follow-up on the reported token rejection

The failed clicks after the first fix logged repeated `GET /setup?` requests
and no `POST /api/setup/claim`. This is consistent with the browser submitting
the form before React attached the handler. Those requests did not reach
token validation. The running process's setup configuration matched the local
environment file in an equality-only check. A read-only database check showed
an incomplete bootstrap with a current claim.

`SetupClaimForm.tsx` now disables submission until hydration. Local Chromium
confirmed that the control stays disabled without JavaScript and that, after
hydration, submission reaches the claim endpoint. The intentionally invalid
fixture received HTTP 401. Focused ESLint passed. No valid claim was submitted
by this check and the database and credentials were preserved.

A separate earlier forwarded signup attempt after the first fix still logged
HTTP 403 and a localhost origin. The matching request replay therefore does
not establish that the real gateway request meets the restoration conditions.
The authenticated gateway API probe was blocked by automatic approval review
because it would send a session credential. Signed-in setup and signup remain
pending. If the refreshed form still fails, record the claim HTTP status and
visible error, or whether the button stays disabled. If signup fails after
authorization, record the signup HTTP status and non-secret origin metadata.


### Forwarded Host correction

A retry through the real Codespaces gateway at 16:51:25 UTC confirmed that
it sends a loopback HTTP Origin and a loopback Host. The canonical hostname
was present in `X-Forwarded-Host`, `X-Forwarded-Proto` was HTTPS, and the
browser sent a matching HTTPS Referer and same-origin fetch metadata. The
first fix expected the public hostname in Host and therefore still rejected
this request with HTTP 403.

The auth route now recognizes this exact gateway header combination.
Temporary request diagnostics were removed. The native local replay of the
observed headers reached signup body validation (HTTP 400 for an empty
body). Wrong forwarded host, HTTP forwarded protocol, wrong referrer, and
cross-site fetch metadata each returned HTTP 403. Focused ESLint passed.
Actual administrator registration, fresh login, and dashboard access remain
pending a signed-in browser retry.


### Administrator browser verification

On 7 December 2026 the authorized browser received HTTP 200 for setup
authorization, email signup, workspace creation, and activation of the
workspace. A read-only database query confirmed one user, one organization,
one owner membership, and a completed bootstrap. The next onboarding Server
Action returned HTTP 500 because Next.js also compared the rewritten Origin
to the forwarded hostname.

The origin checks were moved to
`harly/apps/web/src/lib/codespaces-origin.ts` for reuse by the auth route and
`harly/apps/web/src/proxy.ts`. After the existing session and workspace
checks, the proxy restores the verified origin on onboarding and dashboard
Server Action requests. Next.js retains its own origin validation. Focused
ESLint passed and local auth request replay still accepted the exact
same-origin forwarding pattern and rejected cross-site metadata.

The browser signed out, logged in again with email and password, and opened
`/dashboard`. Sign-out, fresh sign-in, and dashboard navigation each
returned HTTP 200. Dashboard Server Actions initially hit the same forwarding
error. After the proxy correction and a browser reload, both the dashboard
GET and its recents Server Action POST returned HTTP 200. The onboarding
Server Action was not replayed after bootstrap completed. No database reset
or credential regeneration was needed.

## AP-07 – Documentation Standard

| Item | Result |
| --- | --- |
| Date / status | 7 December 2026 / Completed |
| Changes | Made a dated STATUS.md entry mandatory for every work package, including blocked and documentation-only tasks. Defined fields, overview reconciliation, evidence and secret-handling rules. |
| Affected files | AGENTS.md, docs/DECISIONS.md, docs/STATUS.md |
| Associated commit | 64e61b154004a42bcd027b735daae8c7ae0874af |
| Verification | Reviewed repository documentation; no application runtime tests required or executed. |
| Blockers | None for this documentation task. |
| Next step | AP-08 – establish code-comment convention. |

## AP-08 – Project-specific code comments

| Item | Result |
| --- | --- |
| Date / status | 7 December 2026 / Completed |
| Changes | Established EDU-MOD [work-package-id] comments for every coherent new or modified project-specific code block, with purpose and rationale. Record deletions and non-commentable changes in STATUS.md. Apply prospectively; no bulk modification of upstream code. |
| Affected files | AGENTS.md, docs/DECISIONS.md, docs/STATUS.md |
| Associated commit | d82de12ad879800f9a93aab4bf2fced3b7ea5913 |
| Verification | Reviewed the convention for compatibility with code, scripts, tests and strict JSON. No application code changed or runtime tests executed. |
| Blockers | None for this documentation task. Historical modifications have not been comprehensively audited for markers. |
| Next step | AP-09 – record provisional hosting target. |

## AP-09 – Provisional university hosting

| Item | Result |
| --- | --- |
| Date / status | 7 December 2026 / Completed (documentation only) |
| Changes | Recorded the project owner's expected university-managed Codespace or comparable hosting environment in Baden-Württemberg. Retained native Node.js/PostgreSQL and school-network fallback. Offline capability remains desirable. |
| Affected files | AGENTS.md, docs/REQUIREMENTS.md, docs/ARCHITECTURE.md, docs/DECISIONS.md, docs/ROADMAP.md, docs/STATUS.md |
| Associated commits | 07a1ac100edbbacad83af34dd4ff3b98ae58d326, 25ef3bc5704e3ddaa313abaaa50de20cbac0c1f3, a2053eca1e53eab02ed089443f8a1a3e9a046dad, d964e825f2c23aad2f6bbeee594eb8fbf89ce84b, 4045579050473823da99623a9531b0cd44030d6d |
| Verification | Documentation aligned with the provisional assumption. No hosting platform or production deployment tested; no runtime tests executed. |
| Blockers | Before deployment: confirm actual platform, authorization, student access, HTTPS, persistent storage, lifecycle, quotas, backup/restore, responsibilities and data protection approval. |
| Next step | AP-10 – independently review the authentication changes. |

## AP-10 – Authentication code review

| Item | Result |
| --- | --- |
| Date / status | 7 December 2026 / Static review complete; follow-up required |
| Reviewed code | Four AP-05c commits, comparison `bf7db894b0336f9f703422fa2c0fb9f1878c8716` to `3dfa1648350c51f565a6e397c79fa33072299516`; inspected current source and relevant upstream auth/setup configuration. |
| Changes / affected files | Documentation only: docs/STATUS.md. No application changes. |
| Verification | Reviewed all four changed application files, comparison file inventory, auth configuration, setup claim route and existing auth route tests. No runtime tests executed by reviewer. AP-05c browser success and replay checks are prior recorded evidence, not independent test execution. |
| Overall finding | No confirmed critical or high-severity vulnerability in the reviewed changes. Conditional acceptance for private development only; no production security approval. |

### Findings and follow-up

| ID / severity | Finding | Recommendation |
| --- | --- | --- |
| R10-01 / Medium (verification risk) | `harly/apps/web/src/lib/codespaces-origin.ts` reconstructs Origin from an exact Codespaces environment, Host/forwarded-host/proto, Referer and Fetch Metadata pattern. These are HTTP metadata, not cryptographic proof of a trusted ingress. The helper is disabled outside Codespaces development and normal origin/CSRF checks remain configured. No bypass demonstrated. | Keep port private and verify the actual gateway's trust boundary and handling of client-supplied forwarding headers in an authorized test environment. Do not reuse this development workaround in university production hosting without separate review. |
| R10-02 / Medium | The four-commit diff adds no automated regression tests for the origin restoration or hydration changes. The existing auth route test file covers password-reset throttling, not these changes. AP-05c records manual replays and focused lint only. | Add focused regression tests covering the supported gateway pattern, rejection of mismatching or absent metadata, unchanged non-Codespaces/production behavior, preservation of request body and cookies, rate limiting, and Server Action handling. Run in Codespaces. |
| R10-03 / Medium (coverage gap) | `harly/apps/web/src/proxy.ts` restores Origin for POST Server Actions on onboarding and dashboard routes, not every route (e.g. settings and account). The current path scope is deliberately limited; whether other flows fail is unverified. Full onboarding after the final fix was not replayed. | Test fresh onboarding using a disposable fixture and relevant settings/account/student flows as needed; extend the workaround only where evidence warrants it. |
| R10-04 / Low | `SetupClaimForm.tsx` now waits for hydration and reads the actual input, addressing autofill and premature submission. Its client-side readiness is necessary for successful setup, and it has no explicit no-JavaScript recovery guidance. | Add a focused browser regression for hydration, autofill, pending/duplicate submission and invalid token handling; consider recovery guidance only if needed. |
| R10-05 / Informational | The four functional changes contain EDU-MOD markers and the auth route retains rate limiting. Setup claim cookie remains HttpOnly, SameSite Strict and Secure on HTTPS. Existing Better Auth user-creation authorization is retained. | Preserve these controls; no broad retrospective comment rewrite necessary. |

The setup secret should be treated as sensitive and rotated if disclosed before any shared deployment, without deleting the database or unrelated environment credentials. The review does not certify the entire upstream authentication system or resolve the separate Next.js dependency advisory.

**Remaining blockers:** independent runtime regression coverage, trusted ingress verification, fresh onboarding and production dependency/build checks. **Next step:** AP-11 – investigate the Next.js security notice. Schedule focused authentication regression checks with the subsequent integration/browser test work (AP-13/AP-14); address any confirmed security defects before deployment.

## AP-11 – Next.js security review

| Item | Result |
| --- | --- |
| Date / status | 7 December 2026 / Research complete; remediation pending |
| Reviewed revision | 6458c18ec9aa6ac702c2d08dc8273cf22dc0b590 |
| Current dependencies | apps/web/package.json and pnpm-lock.yaml pin Next.js and eslint-config-next to 16.4.1; React and React DOM 19.2.4; root overrides next>sharp to 0.35.5. |
| Changes / affected files | Documentation only: docs/STATUS.md. No dependency or application changes. |
| Verification | Reviewed checked-in manifests and relevant lockfile entries, official vendor security release and advisories, release notes and npm latest metadata. No runtime tests or pnpm audit executed. The original complete startup warning was not available, so its exact advisory cannot be identified. |
| Result | Security update required before shared deployment. Keep development forwarding private and use fictional data. |

### Evidence and assessment

- October 14 vendor advisories GHSA-673q-mjm6-r5xr, GHSA-2464-fhr4-w9xw and GHSA-p3m5-59mp-jv5r identify 16.4.1 as patched for those earlier issues. This does not resolve later advisories.
- The November 3 security release fixes seven additional issues in 16.4.5, including conditional cache disclosure/poisoning, Edge cookie exposure (CVE-2026-119346), self-hosted response mix-up and image optimizer SVG restriction bypass. 16.4.1 falls within documented affected version ranges. Exact applicability depends on the application's configuration and ingress. Cache Components are not enabled in the reviewed next.config.ts; the setup claim route explicitly uses Node.js rather than Edge. These observations are not a full exposure audit.
- 16.4.6 was released November 9 and is a later patch within the existing minor line. npm latest metadata returned 16.5.1 at review time. It requires a newer sharp range (^0.35.6), while the root override pins 0.35.5. Avoid silently retaining an incompatible override if selecting that line.
- Recommended initial update target: 16.4.6 or a newer verified security-fixed stable release if current audit/advisories require it; prefer the smallest supported change and recheck vendor support and advisories before installation and deployment. Align eslint-config-next; inspect React/RSC and sharp advisories and peer requirements, do not blindly upgrade unrelated dependencies. No claim that any target is universally vulnerability-free.

### Sources

- https://nextjs.org/blog/november-2026-security-release
- https://github.com/vercel/next.js/security/advisories
- https://github.com/advisories/GHSA-f3mh-rxg3-f5g2
- https://github.com/advisories/GHSA-mfr8-8qww-v76h
- https://github.com/vercel/next.js/security/advisories/GHSA-673q-mjm6-r5xr
- https://github.com/vercel/next.js/security/advisories/GHSA-2464-fhr4-w9xw
- https://github.com/vercel/next.js/security/advisories/GHSA-p3m5-59mp-jv5r
- https://github.com/vercel/next.js/releases/tag/v16.4.6
- https://registry.npmjs.org/next/latest

### Remaining work / next step

AP-11a: In Codespaces, capture the complete sanitized startup warning, run a production dependency audit, verify current patched versions and update the applicable Next.js dependencies using pnpm 9.15.0. Regenerate the lockfile with pnpm, verify frozen installation and review the diff for unexpected changes. Record the rationale for JSON/lockfile modifications here. Run focused lint/typecheck and authenticated startup smoke checks without disabling security controls or resetting the database. Repeat the dependency audit; report remaining advisories and blockers without suppressing them. Full production build belongs to AP-12. No public deployment until outstanding applicable security findings are addressed and verified.

## AP-11a – Next.js Security Update

| Item | Result |
| --- | --- |
| Date / status | 7 December 2026 / Partially Verified |
| Reviewed revision | `main` at `dc9cc828cb9b07a02af7dc75908a9bdb49bebb96`. The fast-forward-only pull was already up to date and the initial working tree was clean. |
| Changes | Pinned Next.js and `eslint-config-next` to 16.4.6 and regenerated the workspace lockfile with pnpm 9.15.0. |
| Affected files | `harly/apps/web/package.json`, `harly/pnpm-lock.yaml`, `harly/CHANGELOG.md`, `docs/DECISIONS.md`, `docs/STATUS.md` |
| Environment and blockers | Dependency and static checks ran on Windows with Node.js 22.23.5. The GitHub Codespaces API returned HTTP 404 for the repository listing and HTTP 403 for the user listing. This session could not access a Codespace for the runtime checks. |

### Dependency changes and rationale

- The strict JSON manifest changes only the `next` and `eslint-config-next` pins from 16.4.1 to 16.4.6. The seven vendor advisories reviewed in AP-11 are patched by 16.4.5. The requested 16.4.6 incorporates the fixes within the same minor line. npm's current `latest` was 16.5.1 and calls for Sharp `^0.35.6`. The reviewed advisories and audit supported retaining 16.4.6. [November 2026 security release](https://nextjs.org/blog/november-2026-security-release) · [Vendor advisory list](https://github.com/vercel/next.js/security/advisories) · [16.4.6 release](https://github.com/vercel/next.js/releases/tag/v16.4.6) · [npm latest metadata](https://registry.npmjs.org/next/latest)
- The generated lockfile aligns `@next/env`, `@next/eslint-plugin-next` and the platform-specific `@next/swc-*` packages to 16.4.6. Next.js peer snapshots were re-resolved for its consumers. pnpm also deduplicated the ESLint resolver's `is-core-module` from 2.16.2 to the already locked compatible 2.17.0, removed unreferenced `@resvg/resvg-js` snapshots and platform entries, adjusted Mintlify/`sharp-ico` peer snapshots, and refreshed `po-parser` metadata. The lockfile comparison found no other newly introduced package versions.
- Next.js 16.4.6 accepts React and React DOM 19.2.4 and Sharp 0.35.5, including the existing `next>sharp` override. The ESLint config peer requirements accept the workspace's ESLint 9 and TypeScript 5. pnpm also reported peer warnings in the existing Mintlify, TipTap and Better Auth CLI dependencies. [Next.js package metadata](https://registry.npmjs.org/next/16.4.6) · [ESLint configuration metadata](https://registry.npmjs.org/eslint-config-next/16.4.6)

### Production dependency audit

Ran `pnpm audit --prod` before and after the change. A second comparison used temporary copies of the lockfiles and a manifest without the pre-existing audit exclusion. The comparison produced the same advisory IDs. The updated audit still exits 1. It reports five distinct advisories across seven package-version findings.

The Next.js advisories cleared from the audit are `GHSA-7qx7-33qx-rqx2`, `GHSA-f3mh-rxg3-f5g2`, `GHSA-mfr8-8qww-v76h`, `GHSA-pc58-hwjq-p385`, `GHSA-rhh4-g77r-r9qj`, `GHSA-vc7v-qv4w-wrv8` and `GHSA-vvgp-ww4w-46vf`. [Vendor advisory list](https://github.com/vercel/next.js/security/advisories)

| Remaining package and resolved versions | Severity | Advisory | Patched range |
| --- | --- | --- | --- |
| `dompurify` 3.4.17 | High | [GHSA-hrxw-jjj6-2g2j](https://github.com/advisories/GHSA-hrxw-jjj6-2g2j) | `>=3.5.0` |
| `dompurify` 3.4.17 | Moderate | [GHSA-qm7q-q8h9-jg8q](https://github.com/advisories/GHSA-qm7q-q8h9-jg8q) | `>=3.4.18` |
| `fast-xml-parser` 5.10.1 and 5.7.3 | Moderate | [GHSA-7cfw-w2rf-f3jc](https://github.com/advisories/GHSA-7cfw-w2rf-f3jc) | `>=5.12.1` |
| `fast-xml-parser` 5.10.1 and 5.7.3 | Low | [GHSA-474x-hrwr-fgx4](https://github.com/advisories/GHSA-474x-hrwr-fgx4) | `>=5.12.0` |
| `terser` 5.48.0 | Moderate | [GHSA-6jpm-p5cq-9q44](https://github.com/advisories/GHSA-6jpm-p5cq-9q44) | `>=5.51.3` |

### Verification

| Check | Result |
| --- | --- |
| Frozen installation | Passed on Windows with pnpm 9.15.0 across all 13 workspace projects. The lockfile hash was identical before and after. |
| Installed package compatibility | Passed on Windows. The app and Next.js resolved React and React DOM 19.2.4 and loaded Sharp 0.35.5. Next.js, its environment package and Windows SWC, and the ESLint config and plugin resolved 16.4.6. ESLint 9.39.4 and TypeScript 5.9.3 meet the ESLint config's peer ranges. |
| Route type generation | Passed with `pnpm --filter web exec next typegen` after retrying with the normal Windows user so SWC could access its native cache. |
| Lint and type-checking | Passed on Windows. `pnpm lint --force` ran one task, and `pnpm typecheck --force` ran six tasks, with zero cache hits. The successful runs used the bundled pnpm shim on PATH and normal user permissions for Turbo's cache. |
| Next.js security warning | The installed framework's npm advisory assessment flagged 16.4.1 and returned `unaffected` for 16.4.6. The original warning text and a post-upgrade startup log remain unavailable. |
| Native startup, frontend/backend health and administrator login/dashboard | Unexecuted. An accessible Codespace is required to verify these checks against the existing database and private forwarding. |
| Full production build | Outside AP-11a scope. |

### Recommended next step

Resume AP-11a in a connected Codespace. Repeat the frozen install there, restart the native Harly process with the existing database and credentials, check both health endpoints and the private forwarded frontend, and verify a fresh administrator login and dashboard access. Check the startup log and browser for the original security notice. Track the remaining dependency advisories separately before shared deployment.

## DOC-RECON-01 – Documentation reconciliation

13 December 2026 / Completed (documentation only). Reviewed main through `3f34eff`, inspected the four generically named/merge commits above, and reconciled the current overview with historical evidence. Affected files: docs/STATUS.md and docs/ROADMAP.md. No source changes or application tests. Unpublished restart work cannot be assessed. Next: AP-11b.

## AP-11b – Dependency Security Remediation

| Item | Result |
| --- | --- |
| Date / status | 13 December 2026 / Partially Verified |
| Associated commits | The dependency implementation is in `90ba3f2`. Verification started on synchronized `main` at `73b4cc9`. The working tree was clean before and after the fast-forward-only pull. |
| Environment | GitHub Codespaces on Linux (`CODESPACES=true`), Node.js 22.23.5 and pnpm 9.15.0. |
| Affected files | Implementation: `harly/apps/web/package.json`, `harly/packages/auth/package.json`, `harly/package.json`, `harly/pnpm-lock.yaml`, `harly/CHANGELOG.md` and `docs/DECISIONS.md`. This verification updates `docs/STATUS.md` and `docs/ROADMAP.md`. |

### Dependency changes

- The web manifest pins DOMPurify to 3.5.0, the first version covering both AP-11a DOMPurify advisories. A workspace override brings older 3.x resolutions, including the dependency of the `@types/dompurify` stub, onto the same version. [High advisory](https://github.com/advisories/GHSA-hrxw-jjj6-2g2j) · [Moderate advisory](https://github.com/advisories/GHSA-qm7q-q8h9-jg8q)
- The auth manifest pins fast-xml-parser to 5.12.1. A workspace override also updates older 5.x resolutions for Better Auth SSO, AWS SDK XML Builder and Mintlify Scraping. AWS SDK XML Builder and Mintlify Scraping previously pinned 5.7.3. [Moderate advisory](https://github.com/advisories/GHSA-7cfw-w2rf-f3jc) · [Low advisory](https://github.com/advisories/GHSA-474x-hrwr-fgx4)
- The workspace manifest explicitly provides Terser 5.51.3 as a development dependency, satisfying Vite's optional `^5.16.0` peer and keeping minification available. [Moderate advisory](https://github.com/advisories/GHSA-6jpm-p5cq-9q44)
- New lockfile versions are limited to the three targets and required XML-parser dependencies (`@nodable/entities`, `fast-xml-builder`, `is-unsafe` and `strnum`).

### Verification

| Check | Result |
| --- | --- |
| Lockfile and frozen install | Passed across all 13 workspace projects. `pnpm install --lockfile-only --no-frozen-lockfile` reproduced the published lockfile. The SHA-256 stayed the same after `pnpm install --frozen-lockfile`. |
| Production audit | `pnpm audit --prod` reported zero known vulnerabilities on the current lockfile. With the pre-existing ignore list removed in a temporary manifest, the AP-11a lockfile reproduced all five advisories across seven findings, and the AP-11b lockfile reported zero. |
| Dependency smoke checks | The installed XML parser parsed a fictional XML fixture and Terser minified a sample JavaScript function. |
| Route types | `pnpm --filter web exec next typegen` passed. |
| Lint and typecheck | `pnpm lint --force` passed one task with zero cache hits. The first Codespaces typecheck ended with exit 143 in the web task. With the web server stopped, `NODE_OPTIONS=--max-old-space-size=4096 pnpm typecheck --force --concurrency=1 --env-mode=loose` passed all six tasks with zero cache hits. |
| Initial native startup | `bash scripts/harly-native.sh start` started Next.js 16.4.6 using the existing database and credentials. Both health endpoints returned HTTP 200 on loopback. Home and login probes initially timed out during compilation. Login then returned HTTP 200, and the unauthenticated dashboard returned HTTP 307. Local Chromium reached the rendered sign-in form. |
| Native restart after typecheck | Home, login, liveness and database readiness each returned HTTP 200. Unauthenticated dashboard routing returned HTTP 307. |
| Next.js warning | No security warning appeared in the startup log or on the local sign-in page. The original warning text remains unavailable for exact comparison. |
| First forwarded browser check | The unauthenticated gateway probe returned HTTP 302. The owner reported no response from the forwarded browser. Fresh administrator authentication and dashboard access were not established by this attempt. |
| Forwarded browser retry | The owner clarified that the forwarded page loaded but offered no sign-in button. The earlier completion claim was incorrect. Fresh administrator sign-in and dashboard access remain unverified. A follow-up loopback probe confirmed that the direct `/login` route returned HTTP 200 and unauthenticated `/dashboard` redirected there with HTTP 307. |
| Full build and broader suites | Production build (AP-12), integration suites and the full Playwright suite were unexecuted. |

No unresolved findings were reported by the production audit. The authorized forwarded browser must complete the direct sign-in and dashboard check. The production build remains pending under AP-12.

## AP-11b-LOGIN – Password sign-in button follow-up

13 December 2026 / Completed. Baseline `954e207`. The owner reached the forwarded login form and reported that its submit button did not react. The available server log showed login page requests without a matching email sign-in POST. The upstream button depended on React change events for both input values, which can leave the button disabled when the browser fills the fields.

The password form in `harly/apps/web/src/app/(auth)/login/_components/login-form.tsx` now enables submission after hydration, uses native required-field checks, and reads the submitted fields from the form. The existing Better Auth request and downstream checks are unchanged. The change is also recorded in `harly/CHANGELOG.md`.

Focused ESLint passed. In local Chromium inside the Codespace, typed inputs and simulated autofill without change events each produced the expected sign-in request. Both requests used fictional values and were intercepted before reaching authentication. The exact cause in the forwarded browser remains unconfirmed. Fresh administrator sign-in and dashboard access through the private port remain outstanding. Full typecheck, production build and broader suites were not rerun for this follow-up.

The owner retried in a regular browser tab and confirmed that neither the sign-in button nor the password visibility control responded. The server log showed login page requests without a sign-in POST. A loopback replay using the known Codespaces forwarding headers returned HTTP 200 for all 20 login script URLs, with and without the rewritten Origin header. This replay did not use the authenticated gateway. The next check is the actual forwarded browser's script loading and JavaScript errors.

The owner reported HTTP 304 for the forwarded scripts. This is a cache revalidation response. A fresh loopback request to each of the 20 script URLs returned HTTP 200 with a JavaScript content type. The forwarded browser still needs a cache-disabled reload and Console check if its controls remain unresponsive.

The owner then reported HTTP 200 across the forwarded Network view. A Chromium replay used the private HTTPS origin and served the application responses from loopback. With the development WebSocket going to the unauthenticated gateway, all scripts returned HTTP 200, the WebSocket handshake returned HTTP 302, and the submit button remained disabled. Routing the WebSocket to the local native server made the button interactive. This establishes the failure mode in the replay. The WebSocket result in the owner's authenticated browser is still needed. A Webpack development retry encountered an upstream `node:fs/promises` compilation error, so the native startup script and Turbopack mode were restored.

The owner subsequently reported Firefox's `NS_ERROR_WEBSOCKET_CONNECTION_REFUSED` for the forwarded WebSocket. The native server accepted direct upgrades with HTTP 101 under both the forwarded and the rewritten loopback Origin. The workaround in `harly/apps/web/next.config.ts` disables the experimental React debug channel in Codespaces development only. Next.js restarted in Turbopack mode. The forwarded-origin Chromium replay then returned HTTP 200 for the login page, enabled submit, and toggled password visibility while the development WebSocket was deliberately blocked. Focused ESLint passed for the config and form. The actual forwarded administrator sign-in and dashboard retry remain pending.

The owner confirmed that the login controls became interactive, then reported a password rejection. Better Auth logs showed HTTP 403 before password validation. A synthetic replay using verified gateway metadata reached credential validation, but the live request had a numeric loopback Host and lacked the gateway Host, HTTPS and referrer matches. The owner confirmed the browser was using the local forwarding address. Temporary diagnostics and the candidate origin-helper change were removed. The native web process was restarted on loopback with `HARLY_URL=http://localhost:3000` and the existing development console reset fallback enabled for this run. The same database and account were retained. No password reset has yet been confirmed, and administrator sign-in is pending.

The owner could not complete the reset through the local tunnel and requested restoration of the accepted address. Harly was restarted with the native startup script's default private HTTPS Codespaces origin and without the temporary loopback and reset fallback overrides. The database and administrator password were preserved. Administrator sign-in and dashboard access remain unverified.

**Completion.** After the private HTTPS address was restored, the owner confirmed successful sign-in. Harly logged HTTP 200 for email sign-in, workspace activation and the dashboard GET. Focused ESLint and all six workspace typecheck tasks passed on the final changes. This closes the AP-11a runtime follow-up and AP-11b. The application used the existing database and administrator account, with no reset performed during this work. The production build and broader integration and browser suites remain unexecuted.

## AP-11b-LOGIN-LATENCY – Repeated sign-in investigation

13 December 2026 / Completed (investigation only). Reviewed revision `f5ac22c`. In the successful private HTTPS session, five password sign-in requests and their workspace list and activation calls returned HTTP 200 before the first logged dashboard response. The first sign-in took 7.4 seconds, including 6.5 seconds of Next.js work during initial compilation. The first dashboard GET took 11.3 seconds, including 8.8 seconds in application code. One workspace activation took 7.2 seconds. The logs do not establish why earlier dashboard navigations did not finish.

In Codespaces Chromium, synthetic auth and workspace responses were intercepted and the dashboard response was held for three seconds. The sign-in button went from disabled to enabled before the dashboard response was released. The form clears its pending state immediately after initiating navigation, allowing another sign-in while the dashboard is loading. This is a plausible contributor to repeated submissions. No real credentials were used for the replay and no application code changed. Next step if remediation is requested: keep the successful submission pending through navigation and measure slow workspace activation and dashboard loading separately. Affected file: `docs/STATUS.md`.

## AP-12 – Native production build verification

13 December 2026 / Partially Verified. Verified main at `47c299d` after `git pull --ff-only origin main` (already current). Codespaces, Node 22.23.5, pnpm 9.15.0, Next.js 16.4.6. Two CPUs, 7.8 GiB RAM (3.9 GiB available with dev running), no swap, 22 GiB free on the workspace volume. No cgroup CPU or memory cap, 9,521 PID limit, 524,288 open files, 8 MiB stack, unlimited CPU time and virtual memory.

Previous webpack and Turbopack compilation exits of 143 are consistent with SIGTERM (128 + 15). No retained signal source or historical memory trace establishes why. The Playwright 120 s server timeout follows the build in the e2e script. It does not time the preceding compilation. Stopped the identified Next dev parent with SIGTERM and preserved PostgreSQL on loopback port 55432. For the initial attempt, used one Turbo task at a time and a 4096 MiB V8 old-space limit per process following the successful typecheck configuration. Kept upstream webpack workers and checks enabled.

Failed upstream attempt from the configured repository root with existing dependencies, native database and private port 3000, run in Bash with the development server stopped.

```bash
# EDU-MOD [AP-12]: Pass the private origin and heap setting through Turbo to the upstream build.
cd harly
export HARLY_URL="https://$CODESPACE_NAME-3000.$GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN"
NODE_OPTIONS=--max-old-space-size=4096 pnpm build --force --concurrency=1 --env-mode=loose
```

| Attempt | Wall time and exit | Observations |
| --- | --- | --- |
| Root build above | 216.603 s, 1 | Four tasks passed. Next reported webpack worker SIGTERM. Turbo also warned that api, emails and storage produced no output files. Minimum available RAM 808 MiB. |
| Web only, 3200 MiB heap, HARLY_DISABLE_WEBPACK_BUILD_WORKER=1 | 218.273 s, 137 | From harly/apps/web, `node --env-file=../../.env.local node_modules/next/dist/bin/next build --webpack` received SIGKILL. Trace showed concurrent JS minification. Minimum available 486 MiB. Earlier pnpm wrapper failed to resolve the env file (0.131 s, 1). |
| Worker restored, 2700 MiB heap, UV_THREADPOOL_SIZE=1, RAYON_NUM_THREADS=1, MALLOC_ARENA_MAX=2 | 253.342 s, 1 | Same CLI with dotenv loaded via NODE_OPTIONS as below, using webpack. Worker SIGTERM, minimum available 873 MiB. Two preliminary invocations with direct Node flags --env-file and -r failed when passed to workers (3.123 s and 0.875 s, both 9). |
| Native Turbopack command below | 423.308 s, 0 | 472.967 s user CPU, 18.372 s system. Compilation 2.5 min, TypeScript 4.1 min, 56/56 static pages. Minimum available 1099 MiB. Disk free after packaging 21 GiB. |

Memory figures are system MemAvailable sampled every two seconds, not process peaks. Memory pressure correlates with the failures. Cgroup OOM and OOM-kill counters remained zero. The sender of SIGTERM remains unknown. The successful run used Next's bundled alternative compiler for the web app, leaving the default webpack script unchanged. Only one successful build was measured.

### Reproduce the successful build and launch

Start a fresh Bash shell at repository root with dependencies installed, existing .env.local, PostgreSQL running and port 3000 free. Keep Codespaces forwarding private. The subshell confines thread and heap settings to compilation.

```bash
# EDU-MOD [AP-12]: Build with bounded concurrency and existing local configuration.
set -e
export HARLY_URL="https://$CODESPACE_NAME-3000.$GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN" UPLOADS_DIR="$PWD/.harly-native/uploads"
cd harly/apps/web
(
  export UV_THREADPOOL_SIZE=2 RAYON_NUM_THREADS=1 MALLOC_ARENA_MAX=2 HARLY_DISABLE_WEBPACK_BUILD_WORKER=0
  export DOTENV_CONFIG_PATH=../../.env.local
  export NODE_OPTIONS="--max-old-space-size=3100 --require=$PWD/../../node_modules/dotenv/config"
  node node_modules/next/dist/bin/next build --turbopack
)
# EDU-MOD [AP-12]: Supply public assets as in upstream Playwright and verify the build ID.
app=.next/standalone/apps/web
mkdir -p "$app/.next/static" "$app/public"
cp -R .next/static/. "$app/.next/static/"
cp -R public/. "$app/public/"
cmp .next/BUILD_ID "$app/.next/BUILD_ID"
du -sh .next/standalone
NODE_ENV=production HOSTNAME=0.0.0.0 PORT=3000 node --env-file=../../.env.local "$app/server.js"
```

Standalone size 216 MiB including assets. Build IDs matched, no .env files found inside. The measured launch additionally preloaded a temporary Node diagnostics_channel listener for selected route timings without query strings, bodies or headers. The normal launch above omits instrumentation. Original PostgreSQL PID 4011 remained on 127.0.0.1:55432. No database reset, migration or credential changes.

First loopback curl totals were 1.877 s for /, 93 ms for /login, 27 ms for /api/health/live and 61 ms for /api/health/ready (all 200, readiness ok). Anonymous /dashboard redirected (307, 5 ms). Chromium rendered an enabled password input with 23 static asset responses and no observed asset or page errors. Unauthenticated forwarded readiness returned 302 at the private gateway.

The owner reported a sign-in error through the private HTTPS address. Both production email sign-in POSTs returned 403 (561 ms and 19 ms server time). Better Auth rejected the gateway-rewritten Origin `http://localhost:3000`. The AP-05c helper in `harly/apps/web/src/lib/codespaces-origin.ts` explicitly applies only in development. Preserved that boundary and Better Auth's origin and CSRF checks per AP-10. No credentials were requested or reset. Readiness checks PostgreSQL for the deployment bootstrap table.

The first forwarded direct dashboard GET returned 200 in 1.854 s server time, consistent with an existing session. The subsequent dashboard Server Action returned 500 in 155 ms. Next rejected the mismatch between forwarded host and rewritten Origin. A successful GET alone does not establish a working administrator workflow.

Changed files: docs/STATUS.md and docs/ROADMAP.md. Only ignored build outputs and temporary measurement files were needed for the run. No tracked application, dependency or configuration changes. Native production server left running on private port 3000. Next step within AP-12 is to verify with private HTTPS ingress that preserves the browser Origin, repeat fresh admin sign-in and dashboard interaction, and confirm the build from a clean cache. Default webpack remains unresolved. AP-13 and broader suites were not started.

## AP-12a – Production runtime verification

13 December 2026 / Completed for the clean Turbopack build and private loopback HTTPS runtime. Started from published main `b0c34be`. Native Codespaces with two CPUs, 7.8 GiB RAM, no swap, Node 22.23.5, pnpm 9.15.0 and Next.js 16.4.6. Stopped the AP-12 web process for the clean build. PostgreSQL stayed running on loopback. Used a newly created database populated by Harly's existing Playwright fixture setup for administrator testing. The regular database and account credentials were preserved. Runtime uses production mode with the normal auth and CSRF checks and the E2E runtime override off.

The AP-12 production requests reached the web app with the Codespaces HTTPS forwarded host and an HTTP loopback Origin. Better Auth rejected the login POST and Next.js rejected the dashboard Server Action. The same-origin restoration helper is scoped to development. Codespaces web forwarding remains suitable for assets and basic GET smoke checks. Fresh sign-in and Server Actions through that gateway remain blocked by its observed rewrite. The alternative test ingress terminates TLS with socat and relays the HTTP stream byte for byte to the standalone listener. Both listeners bind to loopback. The browser resolves a reserved test hostname to loopback inside the Codespace, so the browser sends the configured HTTPS Origin and the original Host. The socat listener is a local verification tool. External access through a Codespaces TCP tunnel was not exercised. See [GitHub's port forwarding documentation](https://docs.github.com/en/codespaces/developing-in-a-codespace/forwarding-ports-in-your-codespace?tool=cli).

### Clean production build and startup

Start a fresh Bash shell at repository root in an initialized Codespace with the Node and pnpm versions above, the frozen dependencies installed, native PostgreSQL running, and ports 3330 and 3443 available. Stop the previous web process for build headroom and retain PostgreSQL. Harly requires a named HTTPS production origin. The local browser maps this test hostname to loopback.

```bash
# EDU-MOD [AP-12a]: Set up local HTTPS without exposing a Codespaces web port.
set -e
umask 077
export AP12A_RUN="$(mktemp -d /tmp/harly-ap12a.XXXXXX)"
export HARLY_URL=https://harly.ap12a.test:3443
export UPLOADS_DIR="$AP12A_RUN/uploads"
mkdir -p "$UPLOADS_DIR"
openssl req -x509 -newkey rsa:2048 -nodes -days 2 \
  -subj '/CN=harly.ap12a.test' -addext 'subjectAltName=DNS:harly.ap12a.test' \
  -keyout "$AP12A_RUN/tls.key" -out "$AP12A_RUN/tls.crt"

# EDU-MOD [AP-12a]: Move existing build output aside and run the complete Turbopack build.
cd harly/apps/web
if [[ -d .next ]]; then mv .next "$AP12A_RUN/previous-next"; fi
test ! -e .next
(
  export UV_THREADPOOL_SIZE=2 RAYON_NUM_THREADS=1 MALLOC_ARENA_MAX=2 HARLY_DISABLE_WEBPACK_BUILD_WORKER=0
  export DOTENV_CONFIG_PATH=../../.env.local
  export NODE_OPTIONS="--max-old-space-size=3100 --require=$PWD/../../node_modules/dotenv/config"
  time node node_modules/next/dist/bin/next build --turbopack
)
app=.next/standalone/apps/web
mkdir -p "$app/.next/static" "$app/public"
cp -R .next/static/. "$app/.next/static/"
cp -R public/. "$app/public/"
cmp .next/BUILD_ID "$app/.next/BUILD_ID"
```

With `AP12A_RUN` available, start the ingress from a second shell. socat 1.8.0.0 was used. `verify=0` on this TLS **listener** means it does not request client certificates. The test client still validates the server certificate.

```bash
# EDU-MOD [AP-12a]: Preserve the browser's HTTP headers while terminating private TLS.
socat "OPENSSL-LISTEN:3443,bind=127.0.0.1,reuseaddr,fork,cert=$AP12A_RUN/tls.crt,key=$AP12A_RUN/tls.key,verify=0,min-version=TLS1.2" \
  TCP4:127.0.0.1:3330
```

For a repeatable smoke test, create a fresh database and seed the upstream browser fixture. Run this from the build shell in `harly/apps/web`. The two database URLs remain in a mode-0600 file.

```bash
# EDU-MOD [AP-12a]: Seed a separate fixture database with the existing migrations and workspace-owner fixture.
repo_root="$(git rev-parse --show-toplevel)"
fixture_db="harly_ap12a_${AP12A_RUN##*.}"
/usr/lib/postgresql/16/bin/createdb -h "$repo_root/.harly-native/run" -p 55432 \
  -U native_admin -O harly "$fixture_db"
node --env-file=../../.env.local - "$AP12A_RUN" "$fixture_db" <<'JS'
const [runDir, database] = process.argv.slice(2);
if (!/^harly_ap12a_[a-zA-Z0-9]+$/.test(database)) throw new Error("Invalid fixture database name");
const url = new URL(process.env.DATABASE_URL);
url.pathname = "/" + database;
require("node:fs").writeFileSync(
  runDir + "/fixture.env",
  "HARLY_E2E_DATABASE_URL=" + url.href + "\nDATABASE_URL=" + url.href + "\n",
  { mode: 0o600 },
);
JS
node --env-file="$AP12A_RUN/fixture.env" --import ../../node_modules/tsx/dist/loader.mjs \
  --input-type=module -e 'import fixture from "./e2e/global-setup.ts"; await fixture.default();'
```

Start the standalone server from the build shell. For the administrator smoke test, add `--env-file="$AP12A_RUN/fixture.env"` after `--env-file=../../.env.local` to select the isolated fixture database. The test env file sets `DATABASE_URL` and `HARLY_E2E_DATABASE_URL` to the new database only.

```bash
# EDU-MOD [AP-12a]: Serve the standalone artifact privately with normal production authentication.
NODE_ENV=production HARLY_E2E=false HOSTNAME=127.0.0.1 PORT=3330 \
  node --env-file=../../.env.local "$app/server.js"
```

Check readiness in a separate shell with the test certificate and exact hostname binding. The browser smoke test uses Playwright Chromium with `--host-resolver-rules=MAP harly.ap12a.test 127.0.0.1` and `--ignore-certificate-errors-spki-list` set to the SHA-256 SPKI pin of that local leaf only. Other TLS errors remain enforced. A browser with the test certificate in a temporary trust store can use the same hostname.

```bash
# EDU-MOD [AP-12a]: Validate TLS and database readiness through the same private ingress.
curl --fail --noproxy '*' --cacert "$AP12A_RUN/tls.crt" \
  --resolve harly.ap12a.test:3443:127.0.0.1 https://harly.ap12a.test:3443/api/health/ready
openssl x509 -in "$AP12A_RUN/tls.crt" -pubkey -noout |
  openssl pkey -pubin -outform DER |
  openssl dgst -sha256 -binary |
  openssl base64 -A
```

### Build results

| Clean build attempt | Wall time and exit | Observed outcome |
| --- | --- | --- |
| Initial trial with localhost origin | 38.848 s, 143 | Intentionally stopped to choose a named TLS origin that Harly accepts in production. |
| Empty `.next`, persistent Turbopack cache enabled | 201.064 s, 143 | Compiled in 2.6 min. Terminated during TypeScript after writing the filesystem cache. Lowest sampled system available RAM 853 MiB. The sender of SIGTERM is unknown. |
| Empty `.next`, persistent Turbopack cache off in Codespaces | 328.944 s, 0 | Compiled in 2.3 min, TypeScript passed in 2.8 min, generated 56/56 static pages. User CPU 369.558 s, system CPU 14.960 s. Lowest sampled system available RAM 1554 MiB. |

Memory samples were taken every two seconds. Cgroup OOM and OOM-kill counters stayed at zero. Workspace volume had 20 GiB free after verification. The retry used the same compiler, thread and heap settings. Its only build configuration change disables persistent Turbopack cache in Codespaces production builds, so it avoids overlap between cache writes and TypeScript. The retry succeeded in the measured environment. The cause of the earlier signal remains unknown. Repeated builds in Codespaces give up persistent Turbopack cache reuse. Matching build IDs, 216 MiB standalone output with assets and no packaged .env files were verified. Focused `pnpm exec eslint next.config.ts` in `harly/apps/web` and `git diff --check` passed. The full integration and Playwright suites were outside this package.

### Production runtime results

Both Chromium runs used new browser contexts without an existing Harly session. Each submitted the password form for the fixture workspace owner, confirmed activation, and verified a Secure, HttpOnly session cookie. Both opened the administrator dashboard, expanded the checklist, hid it, reloaded to verify that the change persisted, then restored it via the account menu and confirmed that it reappeared. The first exploratory run had a Playwright click timeout on the restore menu item outside the viewport. The completed runs selected that item by keyboard. Browser Origin matched the configured HTTPS origin on the tested auth and Server Action POSTs. The protected dashboard loaded and the actions changed only fixture state.

Single samples below are Chromium request time to response headers rounded to milliseconds. Cold means the first browser flow after restarting the standalone process. Warm means a new browser context immediately afterward on the same process. PostgreSQL remained running in both runs. The numbers represent request latency through local TLS to the first response byte.

| Route or action | Cold | Warm | Both statuses |
| --- | ---: | ---: | ---: |
| Home GET | 1695 ms | 48 ms | 200 |
| Login GET | 305 ms | 90 ms | 200 |
| Password sign-in POST | 777 ms | 134 ms | 200 |
| Workspace activation POST | 64 ms | 195 ms | 200 |
| Dashboard GET | 935 ms | 362 ms | 200 |
| Hide checklist Server Action | 369 ms | 302 ms | 200 |
| Restore checklist Server Action | 134 ms | 130 ms | 200 |

Both `/api/health/live` and `/api/health/ready` returned HTTP 200 through certificate-validated TLS. The final warmed curl probes took 51 ms and 52 ms end to end. PostgreSQL remained PID 4011. Stopped the temporary TLS and fixture app processes, removed their disposable database and temporary credential files, and restored the prior AP-12 production preview on port 3000 with its original database. The restored preview returned 200 locally for login, liveness and readiness. An unauthenticated external gateway request returned 302.

Changed files are `harly/apps/web/next.config.ts`, `harly/CHANGELOG.md`, `docs/STATUS.md`, `docs/ROADMAP.md` and `docs/DECISIONS.md`. The unresolved limitations are the default upstream webpack build and authenticated admin use through the Codespaces web gateway. An external private TCP tunnel or an approved HTTPS reverse proxy that preserves Origin and validates ingress headers would require separate verification before use from another machine. AP-13 was not started.
