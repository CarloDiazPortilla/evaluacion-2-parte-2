FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends cron findutils coreutils \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /usr/local/bin

COPY cleaner.sh /usr/local/bin/cleaner.sh
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
COPY crontab /etc/cron.d/cleaner-cron

RUN chmod +x /usr/local/bin/cleaner.sh /usr/local/bin/entrypoint.sh \
    && chmod 0644 /etc/cron.d/cleaner-cron

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
