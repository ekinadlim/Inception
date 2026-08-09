NGINX_DIR = srcs/requirements/nginx
NGINX_NAME = my-nginx
NGINX_NETWORK = nginx-network
NGINX_PORT = 8080
NGINX_HTML_VOL = /usr/share/nginx/html
NGINX_CONF_VOL = /etc/nginx/conf
NGINX_LOGS_VOL = /var/log/nginx
NGINX_IMG = my-nginx-image
NGINX_TAG = latest

MARIADB_DIR = srcs/requirements/mariadb
MARIADB_NAME = my-mariadb
MARIADB_USER = mysql
MARIADB_NETWORK = mariadb-network
MARIADB_PORT = 3306
MARIADB_DATA_VOL = /var/lib/mysql
MARIADB_CONF_VOL = /etc/mysql/conf.d
MARIADB_LOGS_VOL = /var/log/mysql
MARIADB_SOCKET_VOL = /var/run/mariadb
MARIADB_IMG = my-mariadb-image
MARIADB_TAG = latest

all: build run

rebuild: clean build run

full-rebuild: full-clean build run

run: build run-nginx run-mariadb

run-mariadb-init:
	docker run \
		--rm \
		--name ${MARIADB_NAME}_initialize \
		--user ${MARIADB_USER} \
		--env REQUEST=initialize \
		--env USER=${MARIADB_USER} \
		--env DIR_DATA="${MARIADB_DATA_VOL}/${MARIADB_USER}" \
		-v /${MARIADB_IMG}/config/mariadb.conf:${MARIADB_DATA_VOL} \
		-v /${MARIADB_IMG}/config/mariadb.conf.d/:${MARIADB_CONF_VOL} \
		-v /${MARIADB_IMG}/logs/:${MARIADB_LOGS_VOL} \
		-v /${MARIADB_IMG}/socket/:${MARIADB_SOCKET_VOL} \
		${MARIADB_IMG}:${MARIADB_TAG}

run-mariadb:
	docker run -d \
		--name ${MARIADB_NAME}_detach \
		--network ${MARIADB_NETWORK} \
		--restart=always \
		--user ${MARIADB_USER} \
		--env REQUEST=run \
		-v mariadb-data:${MARIADB_DATA_VOL} \
		-v mariadb-conf:${MARIADB_CONF_VOL} \
		-v mariadb-logs:${MARIADB_LOGS_VOL} \
		-v mariadb-socket:${MARIADB_SOCKET_VOL} \
		${MARIADB_IMG}:${MARIADB_TAG}

run-nginx:
	docker run -d \
		-p ${NGINX_PORT}:80 \
		--name ${NGINX_NAME} \
		--network ${NGINX_NETWORK} \
		-v nginx-html:${NGINX_HTML_VOL} \
		-v nginx-conf:${NGINX_CONF_VOL} \
		-v nginx-logs:${NGINX_LOGS_VOL} \
		--restart=always \
		--user root \
		${NGINX_IMG}:${NGINX_TAG}

build: build-nginx build-mariadb

build-nginx: create-nginx-volumes create-nginx-network
	docker build -t ${NGINX_IMG}:${NGINX_TAG} ${NGINX_DIR}

build-mariadb: create-mariadb-volumes create-mariadb-network
	docker build -t ${MARIADB_IMG}:${MARIADB_TAG} ${MARIADB_DIR}

create-nginx-volumes:
	@docker volume create nginx-html || true
	@docker volume create nginx-conf || true
	@docker volume create nginx-logs || true

create-nginx-network:
	@docker network create ${NGINX_NETWORK} || true
	@docker network inspect ${NGINX_NETWORK} >/dev/null 2>&1 || true

create-mariadb-volumes:
	@docker volume create mariadb-data || true
	@docker volume create mariadb-conf || true
	@docker volume create mariadb-logs || true
	@docker volume create mariadb-socket || true

create-mariadb-network:
	@docker network create ${MARIADB_NETWORK} || true

clean: clean-nginx clean-mariadb

clean-nginx:
	docker stop ${NGINX_NAME} || true
	docker rm ${NGINX_NAME} || true
	docker rmi ${NGINX_IMG}:${NGINX_TAG} || true

clean-mariadb:
	docker stop ${MARIADB_NAME}_detach || true
	docker rm ${MARIADB_NAME}_detach || true
	docker stop ${MARIADB_NAME}_initialize || true
	docker rmi ${MARIADB_IMG}:${MARIADB_TAG} || true

full-clean: clean full-clean-nginx full-clean-mariadb

full-clean-nginx: clean-nginx
	docker system prune -a --volumes -f
	docker network rm ${NGINX_NETWORK} || true
	docker volume rm nginx-html || true
	docker volume rm nginx-conf || true
	docker volume rm nginx-logs || true

full-clean-mariadb: clean-mariadb
	docker system prune -a --volumes -f
	docker network rm ${MARIADB_NETWORK} || true
	docker rm -f ${MARIADB_NAME}_detach || true
	docker rm -f ${MARIADB_NAME}_initialize || true
	docker volume rm mariadb-data || true
	docker volume rm mariadb-conf || true
	docker volume rm mariadb-logs || true
	docker volume rm mariadb-socket || true

stop: stop-nginx stop-mariadb

stop-nginx:
	docker stop ${NGINX_NAME} || true
	docker rm ${NGINX_NAME} || true

stop-mariadb:
	docker stop ${MARIADB_NAME}_detach || true
	docker rm ${MARIADB_NAME}_detach || true

restart: stop run

logs:
	docker logs -f ${NGINX_NAME} || true

status:
	docker ps --filter "name=${NGINX_NAME}" --format "{{.ID}}\t{{.Image}}\t{{.Status}}\t{{.Names}}"

.PHONY: all stop restart logs status \
		build build-nginx build-mariadb \
		run run-nginx run-mariadb \
		create-nginx-volumes create-nginx-network \
		create-mariadb-volumes create-mariadb-network \
		clean clean-nginx clean-mariadb \
		full-clean full-clean-nginx full-clean-mariadb \
		rebuild full-rebuild \
		