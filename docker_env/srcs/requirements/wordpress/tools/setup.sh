#!/bin/sh

set -e

DB_PASSWORD=$(cat /run/secrets/db_password)
ADMIN_PASSWORD=$(cat /run/secrets/wp_admin_password)
USER_PASSWORD=$(cat /run/secrets/wp_user_password)



if [ ! -f "$WP_CONFIG_PATH" ]; then
    wget https://wordpress.org/wordpress-7.0.4.tar.gz -O /tmp/wordpress.tar.gz
    tar -xzf /tmp/wordpress.tar.gz -C /tmp
    
    cp -a /tmp/wordpress/. /var/www/html/
    rm -rf /tmp/wordpress /tmp/wordpress.tar.gz

    cp  /var/www/html/wp-config-sample.php \
        "$WP_CONFIG_PATH"

    echo "Config copied"

    sed -i "s/database_name_here/${WORDPRESS_DB_NAME}/" "$WP_CONFIG_PATH"
    sed -i "s/username_here/${WORDPRESS_DB_USER}/" "$WP_CONFIG_PATH"
    sed -i "s/password_here/${DB_PASSWORD}/" "$WP_CONFIG_PATH"
    sed -i "s/localhost/${WORDPRESS_DB_HOST}/" "$WP_CONFIG_PATH"

    echo "Config overwritten"
fi

if ! wp is-installed --allow-root --path=/var/www/html >/dev/null 2>&1; then
    wp core install \
        --path=/var/www/html \
        --allow-root \
        --url=http://${DOMAIN_NAME} \
        --title=Inception \
        --admin_user=${WORDPRESS_ADMIN_USER} \
        --admin_password=${ADMIN_PASSWORD} \
        --admin_email=${WORDPRESS_ADMIN_EMAIL}

		if ! wp user get "${WORDPRESS_USER}" --allow-root --path=/var/www/html >/dev/nll 2>&1; then
			wp user create \
				"${WORDPRESS_USER}" \
				"${WORDPRESS_USER_EMAIL}" \
				--role=subscriber \
				--user_pass="${USER_PASSWORD}" \
				--allow-root \
				--path=/var/www/html
		fi	
fi

exec php-fpm83 -F

echo "Wordpress setup done"
