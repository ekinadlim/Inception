FROM alpine:3.23.5

RUN apk add --no-cache mariadb mariadb-client

COPY conf/mariadb.conf /etc/mariadb.conf

COPY tools/init-db.sh /usr/local/bin/init-db.sh
RUN chmod +x /usr/local/bin/init-db.sh

ENTRYPOINT ["/usr/local/bin/init-db.sh"]