#!/bin/sh

DB_PASSWORD=$(cat /run/secrets/db_password)
ADMIN_PASSWORD=$(cat /run/secrets/wp_admin_password)
USER_PASSWORD=$(cat /run/secrets/wp_user_password)

if [ ! -f /var/www/html/wp-config.php ]; then
    wget https://wordpress.org/wordpress-7.0.4.tar.gz -O /tmp/wordpress.tar.gz
    tar -xzf /tmp/wordpress.tar.gz -C /tmp
    
    cp -a /tmp/wordpress/. /var/www/html/
    rm -rf /tmp/wordpress /tmp/wordpress.tar.gz

    wp config create \
        --path=/var/www/html \
        --dbname="$WORDPRESS_DB_NAME" \
        --dbuser="$WORDPRESS_DB_USER" \
        --dbpass="$DB_PASSWORD" \
        --dbhost="$WORDPRESS_DB_HOST" \
        --dbprefix="$WORDPRESS_TABLE_PREFIX" \
        --allow-root
    
    until mariadb \
        -h "$WORDPRESS_DB_HOST" \
        -u "$WORDPRESS_DB_USER" \
        -p "$DB_PASSWORD" "$WORDPRESS_DB_NAME"
        -e "SELECT 1" >/dev/null 2>&1
    do
        sleep 2
    done

    wp core install \
        --path=/var/www/html \
        --url="https://$DOMAIN_NAME" \
        --title="Inception WordPress" \
        --admin_user="$WORDPRESS_ADMIN_USER" \
        --admin_password="$ADMIN_PASSWORD" \
        --admin_email="admin@$DOMAIN_NAME" \
        --allow-root

    wp user create \
        "$WORDPRESS_USER" \
        "$WORDPRESS_USER_EMAIL" \
        --user_pass="$USER_PASSWORD" \
        --path=/var/www/html \
        --allow-root
fi

exec php-fpm83 -F