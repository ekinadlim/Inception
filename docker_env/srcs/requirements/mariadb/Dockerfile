FROM alpine:3.23.5

RUN apk add --no-cache mariadb mariadb-client

COPY conf/my.cnf /etc/my.cnf.d/my.cnf
COPY tools/init-db.sh /usr/local/bin/init-db.sh

RUN chmod +x /usr/local/bin/init-db.sh

EXPOSE 3306

ENTRYPOINT ["/usr/local/bin/init-db.sh"]