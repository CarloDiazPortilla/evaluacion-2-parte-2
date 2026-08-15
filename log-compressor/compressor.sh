#!/bin/sh
set -e

LOG_DIR="/var/log/app"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] [compressor] Buscando logs rotados en ${LOG_DIR}"

FOUND=0
for file in "${LOG_DIR}"/app_*.log; do
    [ -e "${file}" ] || continue 
    FOUND=1

    PERMS=$(stat -c%a "${file}")
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [compressor] Comprimiendo ${file} (permisos originales: ${PERMS})"

    gzip -f "${file}"

    chmod "${PERMS}" "${file}.gz"

    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [compressor] Generado ${file}.gz (permisos: $(stat -c%a "${file}.gz"))"
done

if [ "${FOUND}" -eq 0 ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [compressor] No hay logs rotados pendientes de comprimir."
fi
