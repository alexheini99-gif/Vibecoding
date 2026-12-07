// EDU-MOD [AP-05c]: Restore the origin of same-origin Codespaces browser
// requests when port forwarding rewrites it to the native HTTP listener.
export function restoreCodespacesOrigin(headers: Headers): Headers | null {
  const { CODESPACES, CODESPACE_NAME, GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN } =
    process.env;
  if (
    process.env.NODE_ENV !== "development" ||
    CODESPACES !== "true" ||
    !CODESPACE_NAME ||
    !GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN ||
    headers.get("origin") !== "http://localhost:3000" ||
    headers.get("sec-fetch-site") !== "same-origin"
  ) {
    return null;
  }

  const host = `${CODESPACE_NAME}-3000.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}`;
  const origin = `https://${host}`;
  // EDU-MOD [AP-05c]: The HTTPS gateway forwards the public host separately
  // when it rewrites Host to the port 3000 loopback listener.
  const requestHost = headers.get("host");
  const isForwardedHost =
    (requestHost === "localhost:3000" || requestHost === "127.0.0.1:3000") &&
    headers.get("x-forwarded-host") === host &&
    headers.get("x-forwarded-proto") === "https";
  if (
    process.env.HARLY_URL !== origin ||
    (requestHost !== host && !isForwardedHost) ||
    !headers.get("referer")?.startsWith(`${origin}/`)
  ) {
    return null;
  }

  const restored = new Headers(headers);
  restored.set("origin", origin);
  return restored;
}
