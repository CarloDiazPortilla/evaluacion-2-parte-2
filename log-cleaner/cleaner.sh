#!/bin/sh
set -e

LOG_DIR="/var/log/app"
MAX_AGE_MINUTES=10

echo "[$(date '+%Y-%m-%d %H:%M:%S')] [cleaner] Buscando .gz con más de ${MAX_AGE_MINUTES} minutos en ${LOG_DIR}"

FOUND=$(find "${LOG_DIR}" -maxdepth 1 -name "*.gz" -mmin +"${MAX_AGE_MINUTES}")

if [ -z "${FOUND}" ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [cleaner] No hay archivos .gz que superen ${MAX_AGE_MINUTES} minutos."
    exit 0
fi

echo "${FOUND}" | while read -r file; do
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [cleaner] Eliminando ${file}"
    rm -f "${file}"
done

echo "[$(date '+%Y-%m-%d %H:%M:%S')] [cleaner] Limpieza completada."
