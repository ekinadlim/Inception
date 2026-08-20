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
    wget \
    mariadb-client

COPY conf/www.conf /etc/php83/php-fpm.d/www.conf
COPY tools/setup.sh /usr/local/bin/setup.sh

RUN chmod +x /usr/local/bin/setup.sh

WORKDIR /var/www/html

ENTRYPOINT [ "/usr/local/bin/setup.sh" ]