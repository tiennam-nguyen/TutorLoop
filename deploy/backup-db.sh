#!/usr/bin/env bash
set -euo pipefail
umask 077

ENV_FILE="/etc/tutorloop/env"
BACKUP_DIR="/var/backups/tutorloop"
mkdir -p "${BACKUP_DIR}"
chmod 700 "${BACKUP_DIR}"

if [[ ! -f "${ENV_FILE}" ]]; then
  echo "ERROR: ${ENV_FILE} not found." >&2
  exit 1
fi

# Parse required keys without echoing secret values.
read_env() {
  grep -E "^${1}=" "${ENV_FILE}" | head -n 1 | cut -d '=' -f 2- | tr -d '\r'
}

DATABASE_URL="$(read_env DATABASE_URL)"
STORAGE_ACCOUNT="$(read_env BACKUP_STORAGE_ACCOUNT)"
CONTAINER="$(read_env BACKUP_CONTAINER)"
CONTAINER="${CONTAINER:-db-backups}"

if [[ -z "${DATABASE_URL}" ]]; then
  echo "ERROR: DATABASE_URL is required in ${ENV_FILE}." >&2
  exit 1
fi

STAMP="$(date -u +%Y%m%dT%H%M%SZ)"
DUMP_NAME="tutorloop-${STAMP}.dump"
DUMP_PATH="${BACKUP_DIR}/${DUMP_NAME}"

echo "[backup] Creating PostgreSQL 18 custom dump (${DUMP_NAME})..."
docker run --rm \
  -e PGURL="${DATABASE_URL}" \
  -e PGSSLROOTCERT=system \
  -v "${BACKUP_DIR}:/backups" \
  postgres:18-alpine \
  sh -ec 'pg_dump --format=custom --no-owner --no-privileges --file="/backups/'"${DUMP_NAME}"'" "${PGURL}" && pg_restore --list "/backups/'"${DUMP_NAME}"'" >/dev/null'

chmod 600 "${DUMP_PATH}"
SIZE_BYTES="$(stat -c '%s' "${DUMP_PATH}")"
if [[ "${SIZE_BYTES}" -le 0 ]]; then
  echo "ERROR: Backup file is empty." >&2
  rm -f "${DUMP_PATH}"
  exit 1
fi
echo "[backup] Dump verified locally (${SIZE_BYTES} bytes)."

if [[ -n "${STORAGE_ACCOUNT}" ]]; then
  echo "[backup] Acquiring Azure Managed Identity token for Storage upload..."
  TOKEN="$(curl -fsS -H 'Metadata: true' \
    'http://169.254.169.254/metadata/identity/oauth2/token?api-version=2018-02-01&resource=https://storage.azure.com/' \
    | python3 -c 'import json,sys; print(json.load(sys.stdin)["access_token"])')"

  BLOB_URL="https://${STORAGE_ACCOUNT}.blob.core.windows.net/${CONTAINER}/${DUMP_NAME}"
  echo "[backup] Uploading dump to private Azure Blob container (${STORAGE_ACCOUNT}/${CONTAINER})..."
  curl -fsS -X PUT \
    -H "Authorization: Bearer ${TOKEN}" \
    -H "x-ms-version: 2023-11-03" \
    -H "x-ms-blob-type: BlockBlob" \
    -H "Content-Type: application/octet-stream" \
    --upload-file "${DUMP_PATH}" \
    "${BLOB_URL}" >/dev/null
  echo "[backup] Upload succeeded: ${DUMP_NAME}"
fi

# Retain only the 3 most recent local copies; off-host retention is managed by Azure Blob lifecycle (14d) + Azure PITR (14d).
ls -1t "${BACKUP_DIR}"/tutorloop-*.dump 2>/dev/null | tail -n +4 | xargs -r rm -f
echo "BACKUP_SUCCESS_FILE=${DUMP_NAME}"
