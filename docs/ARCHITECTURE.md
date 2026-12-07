# Architecture

The baseline vendors Harly v0.5.3 (upstream commit `626075bc49edf7ff4e5d135dcdade2906553705c`). The Next.js web process serves the UI, backend API, career pages, and candidate portal. Harly uses Better Auth, Drizzle, PostgreSQL, and local disk storage.

| Component | Baseline configuration |
| --- | --- |
| Codespaces | Ubuntu 24.04, Node.js 22.23.5, Corepack and pnpm 9.15.0 |
| Web | Native Next.js on port 3000. The startup script sets the Codespaces HTTPS origin for browser requests. |
| Database | Native PostgreSQL 16 on loopback port 55432. App, integration, and Playwright fixtures use separate databases. |
| State | Native database and interactive uploads under `.harly-native/`. Generated credentials in `harly/.env.local`. |
| Browser tests | Standalone Next.js build and loopback SMTP capture. The fixture uses port 3000 and has its own temporary upload directory. |

The native preview runs the web process and PostgreSQL. Production scheduling, email delivery, backups, and failover are outside this preview. Some upstream features can request external assets or services. The provisional deployment target is university-managed hosting in Baden-Württemberg (exact platform and production suitability unconfirmed). No deployment architecture has been changed. School-network self-hosting remains a fallback. Confirm trusted HTTPS, persistent database and upload storage, service lifecycle, student access, backup/restore, administrative responsibilities and data protection approval before classroom deployment. Offline verification remains desirable.

See the [native setup guide](../README.md) for commands and [Harly's license](../harly/LICENSE) and [third-party notices](../harly/THIRD_PARTY_NOTICES.md) for attribution.
