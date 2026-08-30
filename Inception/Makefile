NAME = inception
COMPOSE_FILE = srcs/docker-compose.yml
ENV_FILE = srcs/.env
INIT = ./init

DATA_PATH = /home/$(USER)/data
WP_DATA_PATH = $(DATA_PATH)/wordpress
DB_DATA_PATH = $(DATA_PATH)/mariadb

all: up

data_setup:
	mkdir -p $(WP_DATA_PATH)
	mkdir -p $(DB_DATA_PATH)
	./init.sh

build: data_setup
	docker compose --env-file $(ENV_FILE) -f $(COMPOSE_FILE) build

up: data_setup
	docker compose --env-file $(ENV_FILE) -f $(COMPOSE_FILE) up -d

down:
	docker compose --env-file $(ENV_FILE) -f $(COMPOSE_FILE) down

stop:
	docker compose --env-file $(ENV_FILE) -f $(COMPOSE_FILE) stop

start:
	docker compose --env-file $(ENV_FILE) -f $(COMPOSE_FILE) start

restart:
	make down
	make up

rebuild:
	docker compose --env-file $(ENV_FILE) -f $(COMPOSE_FILE) build --no-cache
	docker compose --env-file $(ENV_FILE) -f $(COMPOSE_FILE) up -d

logs:
	docker compose --env-file $(ENV_FILE) -f $(COMPOSE_FILE) logs -file

ps:
	docker compose --env-file $(ENV_FILE) -f $(COMPOSE_FILE) ps

clean:
	docker compose --env-file $(ENV_FILE) -f $(COMPOSE_FILE) down

fclean:
	docker compose --env-file $(ENV_FILE) -f $(COMPOSE_FILE) down -v
	docker system prune -af
	sudo rm -rf $(DATA_PATH)
	rm -rf secrets
	rm srcs/.env

re: down build up

.PHONY: all data_setup build up down stop start restart rebuild logs ps clean fclean re