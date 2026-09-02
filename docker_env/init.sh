#!/bin/sh

ENV_DIR="srcs"
ENV_FILE="$ENV_DIR/.env"

SECRETS="./secrets"
DB_PW_FILE="$SECRETS/db_password.txt"
DB_ROOT_PW_FILE="$SECRETS/db_root_password.txt"
WP_ADMIN_PW_FILE="$SECRETS/wp_admin_password.txt"
WP_USER_PW_FILE="$SECRETS/wp_user_password.txt"

DB_PW="password"
DB_ROOT_PW="password"
WP_ADMIN_PW="password"
WP_USER_PW="password"

mkdir -p $SECRETS

if [ ! -f "$ENV_FILE" ]; then
	cat > "$ENV_FILE" << "EOF"
DOMAIN_NAME=eadlim.42.fr
DATA_PATH=/home/ekin/data

MYSQL_USER=wp_user
MYSQL_DATABASE=wordpress

WORDPRESS_ADMIN_USER=poweruser
WORDPRESS_ADMIN_EMAIL=power@eadlim.42.fr
WORDPRESS_USER=eadlim
WORDPRESS_USER_EMAIL=eadlim@eadlim.42.fr

WORDPRESS_TABLE_PREFIX=wp_
WORDPRESS_DB_NAME=wordpress
WORDPRESS_DB_HOST=mariadb:3306
WORDPRESS_DB_USER=wp_user

WP_CONFIG_PATH=/var/www/html/wp-config.php
EOF
fi

if [ ! -f "$DB_PW_FILE" ]; then
	echo -n $DB_PW > $DB_PW_FILE
fi

if [ ! -f "$DB_ROOT_PW_FILE" ]; then
	echo -n $DB_ROOT_PW > $DB_ROOT_PW_FILE
fi

if [ ! -f "$WP_ADMIN_PW_FILE" ]; then
	echo -n $WP_ADMIN_PW > $WP_ADMIN_PW_FILE
fi

if [ ! -f "$WP_USER_PW_FILE" ]; then
	echo -n $WP_USER_PW > $WP_USER_PW_FILE
fi
