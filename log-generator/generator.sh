#!/bin/sh
set -e

LOG_DIR="/var/log/app"
LOG_FILE="${LOG_DIR}/app.log"
INTERVAL="${LOG_INTERVAL_SECONDS:-1}"

mkdir -p "${LOG_DIR}"
touch "${LOG_FILE}"

echo "[generator] Iniciando generación continua de logs en ${LOG_FILE} (cada ${INTERVAL}s)"

i=0
while true; do
    i=$((i + 1))
    echo "$(date '+%Y-%m-%d %H:%M:%S') [INFO] evento_simulado_${i} payload=$(head -c 200 /dev/urandom | base64 | tr -d '\n')" >> "${LOG_FILE}"
    sleep "${INTERVAL}"
done
