#!/bin/bash
set -e

echo "[entrypoint] Registrando crontab del compresor..."
crontab /etc/cron.d/compressor-cron

echo "[entrypoint] Iniciando cron en primer plano..."
touch /var/log/cron.log
cron -f &
tail -f /var/log/cron.log
