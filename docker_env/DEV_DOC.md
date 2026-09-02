# Developer Documentation

## 1. Setting up the environment from scratch

### Prerequisites
- Docker
- Docker Compose
- Make
- Linux Machine

### Project configuration files
The project relies on the following files:

- `srcs/docker-compose.yml`: defines the containers, dependencies, volumes and networks
- `init.sh`: creates .env and secrets if missing
- `srcs/.env`: stores environment variables
- `secrets/`: stores sensitive data
- `srcs/requirements/nginx/conf/nginx.conf`: configures the NGINX HTTPS server
- `srcs/requirements/mariadb/conf/my.cnf`: configures MariaDB networking, socket, and character set
- `srcs/requirements/wordpress/conf/www.conf`: configures the PHP-FPM pool used by WordPress

### Secrets
- `secrets/db_password.txt`: Password for MariaDB user
- `secrets/db_root_password.txt`: Password for MariaDB root 
- `secrets/wp_admin_password.txt`: WordPress admin password
- `secrets/wp_user_password.txt`: Wordpress normal user password

---

## 2. Build and launch the project using the Makefile and Docker Compose
The project is managed through the Makefile. From the project root, the most common commands are:

```bash
make build   # build the Docker images
make up      # start the project
make down    # stop and remove the containers
make stop    # stop the containers
make start   # start the stopped containers
make ps      # list running containers
make re      # rebuild and restart the project
make fclean  # full cleanup
```

The Makefile calls Docker Compose with the project environment file:

```bash
docker compose --env-file srcs/.env -f srcs/docker-compose.yml up -d
```

---

## 3. Use relevant commands to manage the containers and volumes
To inspect the running services:
```bash
make ps
```
To look at the existing volumes:
```bash
docker volume ls
docker volume inspect wordpress
docker volume inspect mariadb
```

To remove volumes and reset the data:
```bash
docker compose down -v
```

## 4. Identify where the project data is stored and how it persists
The project stores persistent data in Docker Named Volumes `wordpress` and `mariadb`.

These are declared in `docker-compose.yml` and mounted in each container.

The data persists additionally on the host machine at `/home/$(USER)/data/`

If you run `docker compose down -v` or `make fclean` the data directory will also get removed from the host machine.