FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends cron coreutils \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /usr/local/bin

COPY rotator.sh /usr/local/bin/rotator.sh
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
COPY crontab /etc/cron.d/rotator-cron

RUN chmod +x /usr/local/bin/rotator.sh /usr/local/bin/entrypoint.sh \
    && chmod 0644 /etc/cron.d/rotator-cron

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
