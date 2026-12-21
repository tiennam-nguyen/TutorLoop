#!/usr/bin/env bash
set -euo pipefail
umask 077

ENV_FILE="/etc/tutorloop/env"
DEPLOY_DIR="/opt/tutorloop"
COMPOSE_FILE="${DEPLOY_DIR}/docker-compose.prod.yml"
TAG="${1:-latest}"

if [[ ! -f "${ENV_FILE}" ]]; then
  echo "ERROR: ${ENV_FILE} not found. Secrets must be provisioned on the VM." >&2
  exit 1
fi

PERMS="$(stat -c '%a' "${ENV_FILE}")"
if [[ "${PERMS}" != "600" ]]; then
  chmod 600 "${ENV_FILE}"
fi

# Read only non-secret DOMAIN for external HTTPS smoke verification.
DOMAIN="$(grep -E '^DOMAIN=' "${ENV_FILE}" | head -n 1 | cut -d '=' -f 2- | tr -d '\r')"
if [[ -z "${DOMAIN}" ]]; then
  echo "ERROR: DOMAIN is missing in ${ENV_FILE}." >&2
  exit 1
fi

export IMAGE_TAG="${TAG}"

compose() {
  docker compose --env-file "${ENV_FILE}" -f "${COMPOSE_FILE}" "$@"
}

echo "[deploy] Pulling images for tag=${IMAGE_TAG}..."
compose pull --quiet api worker web caddy

echo "[deploy] Validating Caddyfile..."
docker run --rm \
  -e DOMAIN="${DOMAIN}" \
  -e ACME_EMAIL="noreply@example.com" \
  -v "${DEPLOY_DIR}/Caddyfile:/etc/caddy/Caddyfile:ro" \
  caddy:2.10-alpine caddy validate --config /etc/caddy/Caddyfile --adapter caddyfile

echo "[deploy] Running database migrations with new api image..."
compose run --rm --no-deps api node packages/db/src/migrate.ts

echo "[deploy] Starting/updating stack..."
compose up -d --remove-orphans

echo "[deploy] Checking API liveness and DB readiness..."
API_OK=0
for i in $(seq 1 20); do
  if compose exec -T api node -e "Promise.all([fetch('http://127.0.0.1:3001/health'), fetch('http://127.0.0.1:3001/ready')]).then(([h, r]) => process.exit(h.ok && r.ok ? 0 : 1), () => process.exit(1))" >/dev/null 2>&1; then
    API_OK=1
    break
  fi
  sleep 3
done
if [[ "${API_OK}" -ne 1 ]]; then
  echo "ERROR: API failed /health or /ready check." >&2
  compose ps
  compose logs --tail 40 api
  exit 1
fi

echo "[deploy] Checking Web internal readiness..."
WEB_OK=0
for i in $(seq 1 20); do
  if compose exec -T web node -e "fetch('http://127.0.0.1:3000/').then(r => process.exit(r.status === 200 ? 0 : 1), () => process.exit(1))" >/dev/null 2>&1; then
    WEB_OK=1
    break
  fi
  sleep 3
done
if [[ "${WEB_OK}" -ne 1 ]]; then
  echo "ERROR: Web failed internal HTTP check." >&2
  compose ps
  compose logs --tail 40 web
  exit 1
fi

echo "[deploy] Verifying Worker stays running..."
sleep 5
WORKER_STATE="$(docker inspect --format '{{.State.Status}}' tutorloop-worker 2>/dev/null || echo 'missing')"
WORKER_RESTARTING="$(docker inspect --format '{{.State.Restarting}}' tutorloop-worker 2>/dev/null || echo 'true')"
if [[ "${WORKER_STATE}" != "running" || "${WORKER_RESTARTING}" != "false" ]]; then
  echo "ERROR: Worker is not healthy (state=${WORKER_STATE}, restarting=${WORKER_RESTARTING})." >&2
  compose logs --tail 40 worker
  exit 1
fi

echo "[deploy] Verifying HTTPS via Caddy (${DOMAIN})..."
HTTPS_OK=0
for i in $(seq 1 25); do
  ROOT_CODE="$(curl -sS --max-time 10 -o /dev/null -w '%{http_code}' "https://${DOMAIN}/" 2>/dev/null || echo '000')"
  API_CODE="$(curl -sS --max-time 10 -o /dev/null -w '%{http_code}' "https://${DOMAIN}/api/v1/me" 2>/dev/null || echo '000')"
  if [[ "${ROOT_CODE}" == "200" && "${API_CODE}" == "401" ]]; then
    HTTPS_OK=1
    break
  fi
  sleep 3
done
if [[ "${HTTPS_OK}" -ne 1 ]]; then
  echo "ERROR: Public HTTPS verification failed (root=${ROOT_CODE:-000}, api=${API_CODE:-000})." >&2
  compose logs --tail 40 caddy
  exit 1
fi

echo "[deploy] Pruning dangling Docker images..."
docker image prune -f >/dev/null 2>&1 || true

compose ps
echo "DEPLOY_SUCCESS_TAG=${IMAGE_TAG}"
