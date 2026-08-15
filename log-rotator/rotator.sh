#!/bin/sh
set -e

LOG_DIR="/var/log/app"
LOG_FILE="${LOG_DIR}/app.log"
MAX_BYTES=$((5 * 1024 * 1024))  # 5MB

echo "[$(date '+%Y-%m-%d %H:%M:%S')] [rotator] Verificando tamaño de ${LOG_FILE}"

if [ ! -f "${LOG_FILE}" ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [rotator] ${LOG_FILE} no existe todavía, nada que rotar."
    exit 0
fi

SIZE=$(stat -c%s "${LOG_FILE}")

echo "[$(date '+%Y-%m-%d %H:%M:%S')] [rotator] Tamaño actual: ${SIZE} bytes (límite ${MAX_BYTES})"

if [ "${SIZE}" -gt "${MAX_BYTES}" ]; then
    TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
    ROTATED_FILE="${LOG_DIR}/app_${TIMESTAMP}.log"

    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [rotator] Límite superado. Rotando -> ${ROTATED_FILE}"

    mv "${LOG_FILE}" "${ROTATED_FILE}"

    truncate -s 0 "${LOG_FILE}" 2>/dev/null || : > "${LOG_FILE}"
    chmod 644 "${LOG_FILE}"

    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [rotator] Rotación completada: ${ROTATED_FILE}"
else
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [rotator] No se requiere rotación."
fi
