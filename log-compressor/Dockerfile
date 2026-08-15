FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends cron coreutils gzip \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /usr/local/bin

COPY compressor.sh /usr/local/bin/compressor.sh
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
COPY crontab /etc/cron.d/compressor-cron

RUN chmod +x /usr/local/bin/compressor.sh /usr/local/bin/entrypoint.sh \
    && chmod 0644 /etc/cron.d/compressor-cron

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
