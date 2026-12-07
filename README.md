# Educational recruitment platform

This repository contains the original Harly applicant tracking system as the base for a job application simulation for secondary school students in Germany. The initial setup uses synthetic data for development and verification. Use [AGENTS.md](AGENTS.md) for the project requirements and [Harly's documentation index](https://docs.harly.dev/llms.txt) for the original product.

## Source and technology

The official [Vytral/harly](https://github.com/Vytral/harly) source is in `harly/`, pinned to [v0.5.3](https://github.com/Vytral/harly/releases/tag/v0.5.3) at commit `626075bc49edf7ff4e5d135dcdade2906553705c`. Project-specific setup lives at the repository root.

| Path | Contents |
| --- | --- |
| `harly/apps/web` | Next.js App Router frontend and backend, React, TypeScript, Tailwind, career pages, candidate portal and API |
| `harly/packages/` | Drizzle and PostgreSQL 16, Better Auth, storage, email and shared libraries |
| `harly/apps/docs` and `harly/docs` | Upstream product, operator and maintainer documentation |
| `harly/tooling/` | Upstream CLI, scheduler entrypoint and maintenance tools |
| `.devcontainer/` and `scripts/` | Codespaces setup, port forwarding and native startup |
| `.harly-tools/` | Existing Windows Node.js and Harly CLI files from the original project commit |

The Harly workspace uses pnpm 9.15.0 and Turborepo. The original interface includes a German message catalog. The upstream language default and selection behavior apply to this baseline.

## GitHub Codespaces

Create a Codespace from a branch containing this setup. Rebuild an existing Codespace to apply the development configuration. The Ubuntu 24.04 development image provides the workspace environment. Creation installs Node.js 22.23.5, PostgreSQL 16, and the locked pnpm dependencies. The Node application and PostgreSQL run directly as processes in that environment.

From the repository root, start Harly with:

```bash
bash scripts/harly-native.sh start
```

In the **Ports** tab, open the **Harly web and API** entry for port 3000. Keep it private. The public-facing origin used by Harly for links, auth and dev assets is the HTTPS URL generated from `CODESPACE_NAME` and `GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN`. The app serves HTTP inside the workspace. PostgreSQL listens on `127.0.0.1:55432`, and the Playwright SMTP fixture uses loopback port 2525. Both are internal.

## Native Linux startup

Use Ubuntu 24.04 and [Node.js 22 with Corepack](https://nodejs.org/en/download). Install the system package and JavaScript dependencies once, while online:

```bash
sudo apt-get update
sudo apt-get install -y --no-install-recommends postgresql-16
bash scripts/harly-native.sh setup
```

Then start the app as a regular user:

```bash
bash scripts/harly-native.sh start
```

Open `http://localhost:3000`. Startup brings up the project PostgreSQL cluster and applies Harly's existing migrations. It reuses the installed packages. Local databases and uploads are stored in the ignored `.harly-native/` directory. Generated credentials are in `harly/.env.local`. Stop the web process with Ctrl+C and stop the database with `bash scripts/harly-native.sh db-stop`. Restart the database alone with `bash scripts/harly-native.sh db-start`.

On a new database, open `/setup` in the same browser origin. Enter `HARLY_SETUP_SECRET` from `harly/.env.local` and follow the owner setup with the configured `owner@example.test` address, a local password and a fictional organization. Once the owner has been set up, use the normal sign-in page.

For a development preview from another device on a trusted LAN, substitute the host's LAN address:

```bash
HARLY_URL=http://192.168.1.25:3000 HARLY_BIND_HOST=0.0.0.0 bash scripts/harly-native.sh start
```

For a school deployment, Harly's production mode requires a reachable HTTPS origin. Use an internal DNS name and a reverse proxy with a certificate trusted by school devices. The proxy can route to the native Next.js standalone server on loopback. Keep the PostgreSQL data, uploads and credentials on school-controlled storage. Production service management, scheduler and backup/restore verification are outside this baseline.

## Verification in Codespaces

### Browser and API

With the app running, check both upstream health endpoints from a Codespaces terminal:

```bash
curl -fsS http://127.0.0.1:3000/api/health/live
curl -fsS http://127.0.0.1:3000/api/health/ready
```

Both should return HTTP 200. The readiness check queries the migrated database. Open port 3000 from the **Ports** tab, load `/setup` or sign in, and open `/api/health/ready` through the same forwarded browser URL. Create and publish a fictional job in the dashboard. Use the job's public link to open its form, attach a synthetic document and submit it. Confirm the application and attachment in the dashboard.

### Unit and PostgreSQL integration tests

From the repository root, bring up the database, then use the upstream test commands:

```bash
bash scripts/harly-native.sh db-start
cd harly
(
  set -e
  set -a
  . ./.env.local
  set +a
  export DATABASE_URL="$HARLY_INTEGRATION_DATABASE_URL"
  export HARLY_URL=http://localhost:3000
  export NODE_ENV=test
  TURBO_TELEMETRY_DISABLED=1 corepack pnpm test
)
node --test tooling/scripts/*.test.mjs
```

Run the opt-in PostgreSQL suites from `harly/`. The integration database is provisioned separately from the interactive application and browser fixture databases.

```bash
(
  set -e
  set -a
  . ./.env.local
  set +a
  export DATABASE_URL="$HARLY_INTEGRATION_DATABASE_URL"
  export HARLY_URL=http://localhost:3000
  export NODE_ENV=test

  corepack pnpm --filter @harly/db db:migrate:local
  corepack pnpm --filter @harly/db db:verify-migrations

  RUN_SETUP_INTEGRATION=1 \
    corepack pnpm --filter @harly/auth exec vitest run src/setup.integration.test.ts

  RUN_CANDIDATE_DELETION_INTEGRATION=1 RUN_DIRECTORY_LOAD_INTEGRATION=1 \
  RUN_MAILBOX_INTEGRATION=1 RUN_RBAC_INTEGRATION=1 RUN_PIPELINE_LOAD_INTEGRATION=1 \
  RUN_RATE_LIMIT_INTEGRATION=1 RUN_PIPELINE_STAGE_INTEGRATION=1 \
  RUN_MCP_OAUTH_INTEGRATION=1 RUN_JOB_CREATE_INTEGRATION=1 \
  RUN_EVALUATION_PERSISTENCE_INTEGRATION=1 PORTAL_AUTH_INTEGRATION=1 \
    corepack pnpm --filter web exec vitest run .integration.test.ts
)
```

The stage-placement and demo-cleanup fixtures use `SET LOCAL session_replication_role`.
For those fixtures, create a separate disposable PostgreSQL database owned by a
temporary login. As the native cluster administrator, grant that login
`SET ON PARAMETER session_replication_role`, migrate the fixture database, and
run the two suites with its URL as `DATABASE_URL` and
`RUN_PIPELINE_STAGE_INTEGRATION=1`. Drop the fixture database and login afterward.
The normal Harly login should retain its existing privileges.

### Playwright

Stop the interactive web server first so Playwright can use port 3000. Keep PostgreSQL running. From `harly/`, install Chromium and its system libraries once:

```bash
corepack pnpm --filter web exec playwright install --with-deps chromium
```

Then run the upstream browser suite with its disposable database and local SMTP capture:

```bash
(
  set -a
  . ./.env.local
  set +a
  export NODE_ENV=production
  export HARLY_DISABLE_WEBPACK_BUILD_WORKER=1
  export NODE_OPTIONS=--max-old-space-size=6144
  corepack pnpm --filter web e2e
)
```

### Verification status

See [the Codespaces verification record](docs/STATUS.md) for commands, results, and remaining checks. The shared [requirements](docs/REQUIREMENTS.md), [architecture](docs/ARCHITECTURE.md), [decisions](docs/DECISIONS.md), and [roadmap](docs/ROADMAP.md) describe the baseline and planned work.

## External dependencies and offline operation

| Component | Implication for this project |
| --- | --- |
| PostgreSQL 16 and local uploads | Both run locally. Object storage such as S3, R2 or MinIO is optional. |
| npm, Ubuntu packages and Playwright | Initial installation needs network access to package and browser download services. The Codespaces workspace also uses GitHub infrastructure. Native setup disables Scarf install analytics and skips the docs workspace's Puppeteer browser download. Install Playwright's Chromium separately for browser tests. |
| Harly CLI, upstream Compose and cloud manifests | Kept with the source for upstream reference. The CLI's supported installer and upstream development `pnpm dev` / `db:up` commands launch Docker. Use the root script for the native setup. |
| Background scheduler | Harly expects a persistent scheduler for queued emails, webhooks, retention and other background work in production. The native preview launches only the web process and PostgreSQL. |
| Email, identity, AI and recruiting integrations | Resend, SMTP, OAuth, external AI, ATS imports, calendars, signing services, CAPTCHA and webhooks require their own configuration. Leave them unconfigured for the baseline. Email delivery and email-dependent account recovery are unavailable in this configuration. |
| External lookups and assets | The generated config disables release checks, the remote AI-model catalog and Next.js telemetry. Core fonts ship with Harly. Upstream can request Iconify notification icons, jsDelivr integration logos, Google avatars and Maps, and demo images from its CDN. |

The installation is designed for local operation with disk storage and optional integrations disabled. End-to-end operation with external network access blocked still needs verification. Keep live-provider tests, including the real SAML identity-provider test, disabled for this baseline. The original ATS still exposes integration and recruiting features to authorized users. Keep this baseline limited to private tests with fictional data.

## Licensing

Harly is MIT-licensed. The imported source includes the [license and copyright notice](harly/LICENSE), [third-party notices](harly/THIRD_PARTY_NOTICES.md) and bundled font licenses. Upstream identifies its name and logo as brand assets outside the MIT grant in its [README](harly/README.md#license).
