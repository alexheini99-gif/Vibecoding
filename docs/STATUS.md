# Project status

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

### Recommended next step

Open the repository in a GitHub Codespace and follow the [native baseline verification guide](../README.md#verification-in-codespaces).

## AP-02 – Codespaces Configuration Verification

| Item | Result |
| --- | --- |
| Completion | Static review complete on 7 December 2026. Runtime suitability is pending. |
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

### Outstanding checks

Provision a fresh Codespace and inspect the creation log once runtime verification is authorized. Confirm native dependency installation and database migrations, then check Harly's health endpoints and owner setup through the private forwarded port. Continue with the [existing Codespaces verification procedure](../README.md#verification-in-codespaces). AP-02 used metadata inspection and syntax checks only. The setup hook, PostgreSQL, Harly and the application test suites were not run.

## AP-03 – Dependency Verification

| Item | Result |
| --- | --- |
| Completion | Blocked on 7 December 2026. Project instructions and configuration checks completed. |
| Reviewed revision | `main` at `fa04e10247e4cec15c4598140752cb5fa357885b` |
| Execution environment | Local Windows workspace at `D:\Vibecoding`. `CODESPACES`, `CODESPACE_NAME` and `GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN` were absent. |
| Access blocker | With the available GitHub login, the repository Codespaces listing returned HTTP 404 and the authenticated user listing returned HTTP 403. The availability of a remote Codespace remains unknown. |
| Affected files | `docs/STATUS.md` only |

### Verification results

| Check | Result |
| --- | --- |
| Expected toolchain | Confirmed from repository files. The lifecycle configures Node.js 22.23.5, pnpm 9.15.0 and PostgreSQL 16. The Node and pnpm versions agree with Harly's package metadata. The pnpm workspace file and lockfile are present. |
| `postCreateCommand` completion | Unverified. The Codespace creation log was inaccessible from this session. |
| Installed Node.js, Corepack, pnpm and PostgreSQL versions | Unverified in Codespaces. |
| Installed Harly workspace dependencies | Unverified in Codespaces. Missing or incompatible packages could not be determined. |

### Recommended next step

Resume AP-03 in an accessible Codespace for this repository. Open **Codespaces: View Creation Log** and check that `postCreateCommand` finished successfully, including the frozen pnpm installation and the setup command. [GitHub Codespaces creation logs](https://docs.github.com/en/codespaces/troubleshooting/github-codespaces-logs?tool=vscode)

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
