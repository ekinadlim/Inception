FROM alpine:3.23.5

COPY ["main.sh", "/usr/local/bin/"]

USER root
RUN apk add --no-cache mariadb mariadb-client \
    && chmod +x /usr/local/bin/main.sh

ENTRYPOINT ["main.sh"]
