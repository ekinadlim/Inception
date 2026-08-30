FROM alpine:3.23.5

RUN apk add --no-cache nginx openssl\
    && mkdir -p /etc/nginx/ssl /run/nginx

COPY conf/nginx.conf /etc/nginx/nginx.conf
COPY conf/server.crt /etc/nginx/ssl/server.crt
COPY conf/server.key /etc/nginx/ssl/server.key

RUN chown -R nginx:nginx /var/log/nginx \
    && chown -R nginx:nginx /var/lib/nginx \
    && chown -R nginx:nginx /run/nginx

EXPOSE 443

CMD ["nginx", "-g", "daemon off;"]