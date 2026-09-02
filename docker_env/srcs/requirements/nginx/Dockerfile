FROM alpine:3.23.5

RUN apk add --no-cache nginx openssl

RUN mkdir -p /etc/nginx/ssl /run/nginx /var/www/html

RUN openssl req -x509 -nodes -days 365 \
	-newkey rsa:2048 \
	-keyout /etc/nginx/ssl/server.key \
	-out /etc/nginx/ssl/server.crt \
	-subj "/CN=localhost"

COPY conf/nginx.conf /etc/nginx/nginx.conf

RUN chown -R nginx:nginx /var/log/nginx \
    && chown -R nginx:nginx /var/lib/nginx \
    && chown -R nginx:nginx /run/nginx

EXPOSE 443

CMD ["nginx", "-g", "daemon off;"]