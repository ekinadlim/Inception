FROM alpine:3.23.5

RUN apk add --no-cache \
    php83 \
    php83-fpm \
    php83-mysqli \
    php83-gd \
    php83-curl \
    php83-mbstring \
    php83-dom \
    php83-exif \
    php83-fileinfo \
    php83-opcache \
    php83-zip \
    php83-phar \
    wget \
    mariadb-client

RUN ln -s /usr/bin/php83 /usr/bin/php && \
    wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar -O /usr/local/bin/wp && \
    chmod +x /usr/local/bin/wp


COPY conf/www.conf /etc/php83/php-fpm.d/www.conf
COPY tools/setup.sh /usr/local/bin/setup.sh

RUN chmod +x /usr/local/bin/setup.sh

WORKDIR /var/www/html

ENTRYPOINT [ "/usr/local/bin/setup.sh" ]