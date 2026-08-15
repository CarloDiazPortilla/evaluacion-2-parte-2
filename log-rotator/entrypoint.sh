#!/bin/bash
set -e

echo "[entrypoint] Registrando crontab del rotador..."
crontab /etc/cron.d/rotator-cron

echo "[entrypoint] Iniciando cron en primer plano..."
touch /var/log/cron.log
cron -f &
tail -f /var/log/cron.log
