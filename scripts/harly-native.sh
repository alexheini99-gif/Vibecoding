#!/usr/bin/env bash
set -euo pipefail
umask 077

project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_root/harly"

state_dir="$project_root/.harly-native"
data_dir="$state_dir/postgres"
socket_dir="$state_dir/run"
pg_bin=/usr/lib/postgresql/16/bin
pg_port=55432
web_port=3000

fail() {
  printf '%s\n' "$*" >&2
  exit 1
}

require_postgres() {
  [[ -x "$pg_bin/pg_ctl" ]] ||
    fail 'PostgreSQL 16 is required. On Ubuntu 24.04, install the postgresql-16 package.'
}

require_node() {
  command -v corepack >/dev/null && node -e 'process.exit(process.versions.node.split(".")[0] === "22" ? 0 : 1)' ||
    fail 'Use Node.js 22 with Corepack installed.'
}

read_local_password() {
  env -u POSTGRES_PASSWORD node --env-file=.env.local -p 'process.env.POSTGRES_PASSWORD ?? ""'
}

create_environment() {
  local db_password db_origin temp_env
  if [[ -f .env.local ]]; then
    return
  fi

  db_password="$(openssl rand -hex 32)"
  db_origin="postgresql://harly:${db_password}@127.0.0.1:${pg_port}"
  temp_env="$(mktemp "$state_dir/env.XXXXXX")"
  cat > "$temp_env" <<EOF
POSTGRES_PASSWORD=$db_password
DATABASE_URL=$db_origin/harly
HARLY_INTEGRATION_DATABASE_URL=$db_origin/harly_integration
HARLY_E2E_DATABASE_URL=$db_origin/harly_e2e
BETTER_AUTH_SECRET=$(openssl rand -hex 32)
AI_ENCRYPTION_KEY=$(openssl rand -base64 32)
STORAGE_UPLOAD_SECRET=$(openssl rand -hex 32)
CRON_SECRET=$(openssl rand -hex 32)
HARLY_SETUP_SECRET=$(openssl rand -hex 32)
HARLY_INITIAL_ADMIN_EMAIL=owner@example.test
HARLY_VERSION=$(node -p 'require("./package.json").version')
STORAGE_PROVIDER=local
AUTH_EMAIL_CONSOLE_FALLBACK=false
DEMO_MODE=false
HARLY_DISABLE_UPDATE_CHECK=true
HARLY_MODELS_DEV=0
NEXT_TELEMETRY_DISABLED=1
EOF
  mv -n -- "$temp_env" .env.local
}

start_database() (
  mkdir -p -- "$state_dir" "$socket_dir"
  chmod 700 -- "$state_dir" "$socket_dir"
  flock 9

  create_environment
  local db_password
  db_password="$(read_local_password)"
  [[ "$db_password" =~ ^[0-9a-f]{64}$ ]] ||
    fail 'The native setup requires the generated POSTGRES_PASSWORD in harly/.env.local.'

  if [[ ! -f "$data_dir/PG_VERSION" ]]; then
    "$pg_bin/initdb" -D "$data_dir" --username=native_admin \
      --auth-local=trust --auth-host=scram-sha-256 --encoding=UTF8 --locale=C.UTF-8
  fi

  if ! "$pg_bin/pg_ctl" -D "$data_dir" status >/dev/null; then
    # The socket is accessible only to this OS user. TCP requires a password.
    "$pg_bin/pg_ctl" -D "$data_dir" -l "$state_dir/postgres.log" -w start \
      -o "-h 127.0.0.1 -p $pg_port -k '$socket_dir'" 9>&-
  fi

  HARLY_NATIVE_DB_PASSWORD="$db_password" "$pg_bin/psql" -X -v ON_ERROR_STOP=1 \
    -h "$socket_dir" -p "$pg_port" -U native_admin -d postgres <<'SQL'
\getenv db_password HARLY_NATIVE_DB_PASSWORD
SELECT format('CREATE ROLE harly LOGIN PASSWORD %L', :'db_password')
WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'harly')
\gexec
SELECT format('CREATE DATABASE %I OWNER harly', name)
FROM (VALUES ('harly'), ('harly_integration'), ('harly_e2e')) AS wanted(name)
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = wanted.name)
\gexec
SQL
) 9>"$state_dir/postgres.lock"

stop_database() (
  flock 9
  if "$pg_bin/pg_ctl" -D "$data_dir" status >/dev/null 2>&1; then
    "$pg_bin/pg_ctl" -D "$data_dir" -m fast -w stop
  fi
) 9>"$state_dir/postgres.lock"

start_web() {
  local web_origin bind_host db_password
  if [[ "${CODESPACES:-}" == true ]]; then
    web_origin="https://${CODESPACE_NAME:?Missing Codespace name}-$web_port.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN:?Missing port forwarding domain}"
    bind_host=0.0.0.0
  else
    web_origin="http://localhost:$web_port"
    bind_host=127.0.0.1
  fi

  db_password="$(read_local_password)"
  export DATABASE_URL="postgresql://harly:${db_password}@127.0.0.1:${pg_port}/harly"
  export NODE_ENV=development
  export HARLY_URL="${HARLY_URL:-$web_origin}"
  export HARLY_DEV_ORIGINS="${HARLY_DEV_ORIGINS:-$HARLY_URL}"
  export STORAGE_PROVIDER=local
  export UPLOADS_DIR="$state_dir/uploads"
  printf 'Harly browser URL %s\n' "$HARLY_URL"

  corepack pnpm --filter @harly/db db:migrate:local
  exec node --env-file=.env.local "$(command -v corepack)" pnpm --filter web dev \
    --hostname "${HARLY_BIND_HOST:-$bind_host}" --port "$web_port"
}

case "${1:-}" in
  setup|db-start|start)
    require_node
    require_postgres
    mkdir -p -- "$state_dir"
    if [[ "$1" == setup ]]; then
      PUPPETEER_SKIP_DOWNLOAD=true SCARF_ANALYTICS=false corepack pnpm install --frozen-lockfile
    fi
    if [[ "$1" == start && ! -d node_modules ]]; then
      fail 'Run bash scripts/harly-native.sh setup first.'
    fi
    start_database
    if [[ "$1" == start ]]; then
      start_web
    fi
    ;;
  db-stop)
    require_postgres
    if [[ -d "$data_dir" ]]; then
      stop_database
    fi
    ;;
  *)
    fail 'Usage: bash scripts/harly-native.sh {setup|start|db-start|db-stop}'
    ;;
esac
