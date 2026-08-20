NAME = inception
COMPOSE_FILE = srcs/docker-compose.yml
ENV_FILE = srcs/.env

all: up

build:
	docker compose --env-file $(ENV_FILE) -f $(COMPOSE_FILE) build

up:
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

re: fclean all

.PHONY: all build up down stop start restart rebuild logs ps clean fclean re