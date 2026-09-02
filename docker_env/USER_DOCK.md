# User Documentation

## 1. Understand what services are provided by the stack
This project deploys a small web platform in Docker containers. It includes three services:
- NGINX: Reverse Proxy between website and Internet through port 443
- WordPress: Content Management System (CMS) of the website
- MariaDB: Database of the website

## 2. Start and stop the project
From the project root, use the provided Makefile commands:
 ```
 make # This builds and starts the containers
 make up # (builds and) starts containers
 make down # stops and removes containers
 make build # only builds containers
 make stop # only stops containers
 make start # only starts containers
 make re # rebuild and restart the containers
 make fclean # removes containers, unused resources, secrets and .env
 ```

You can also check the running containers with:
 ```
 docker ps
 docker compose ps
 ```

## 3. Access the website and the administration panel
After the project is running, open the site in your browser with any of these URLs:

`https://localhost` / `https://127.0.0.1` / `https://eadlim.42.fr`

The NGINX server is configured to server the WordPress site through HTTPS.
To access the WordPress administration panel add to the existing URL `/wp-admin` or `/wp-login.php` to login even with a normal user.

## 4. Locate and manage credentials
The credentials are defined in the environment file and in the secrets directory after they have been generated from the `init.sh` file after the Makefile build the project. `init.sh` basically only runs if the necessary files are not present, so after the the file creations the secrets and Environment Variables can be changed before rebuilding.

## 5. Check that the services are running correctly
Use these commands to confirm that everything started properly:
```
docker ps
docker compose ps
docker logs nginx
docker logs mariadb
docker logs wordpress
```
