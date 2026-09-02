#!/bin/sh

set -e

mkdir -p /run/mysqld
chown -R mysql:mysql /run/mysqld

DB_PASSWORD=$(cat /run/secrets/db_password)
ROOT_PASSWORD=$(cat /run/secrets/db_root_password)

if [ ! -d "/var/lib/mysql/mysql" ]; then

    mariadb-install-db --user=mysql --datadir=/var/lib/mysql

    mysqld \
        --user=mysql \
        --skip-networking \
        --socket=/run/mysqld/mysqld.sock &
    
    until mariadb \
        --socket=/run/mysqld/mysqld.sock \
        -u root \
        -e "SELECT 1" >/dev/null 2>&1
    do
        sleep 1
    done

    mariadb \
        --socket=/run/mysqld/mysqld.sock \
        -u root << EOF
ALTER USER 'root'@'localhost' IDENTIFIED BY '${ROOT_PASSWORD}';

CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;

CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';

GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO '${MYSQL_USER}'@'%';

FLUSH PRIVILEGES;
EOF

    mariadb-admin \
        --socket=/run/mysqld/mysqld.sock \
        -u root \
        -p"${ROOT_PASSWORD}" \
        shutdown
fi

exec mysqld --user=mysql --skip-networking=0