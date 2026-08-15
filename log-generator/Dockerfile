FROM alpine:3.19

RUN apk add --no-cache bash coreutils

COPY generator.sh /usr/local/bin/generator.sh
RUN chmod +x /usr/local/bin/generator.sh \
    && mkdir -p /var/log/app

ENTRYPOINT ["/usr/local/bin/generator.sh"]
