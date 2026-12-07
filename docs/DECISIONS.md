# Decisions

| Decision | Rationale and implications |
| --- | --- |
| Preserve the Harly v0.5.3 baseline | Makes the initial runtime and test results comparable to a specific upstream release. Review dependency advisories before approving a deployment. |
| Use native development processes | The root startup script applies upstream migrations and starts Next.js against PostgreSQL on loopback. Existing upstream container files remain part of the imported source. |
| Keep Codespaces port 3000 private | Browser verification requires a GitHub session authorized for the Codespace. Database and test SMTP ports stay internal. |
| Isolate test databases | Integration and Playwright fixtures can mutate their dedicated databases while interactive app data stays separate. |
| Use disk storage and leave live providers unconfigured | Keeps the baseline independent of cloud storage and real email delivery. Playwright captures fixture email locally. |
