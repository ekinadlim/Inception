*This project has been created as part of the 42 curriculum by eadlim.*

# Description
Inception is a project that builds a web stack with containers using Docker Compose on a Virtual Machine. The goal is to set up a complete environment with Nginx, MariaDB and WordPress. The project teaches Docker, (in this case) Alpine Linux system administration, volumes, networking and handling secrets.

# Instructions
Requirements:
- Docker
- Docker Compose
- Make (for running Makefile)
- A Linux Machine (for sh scripts)
```
git clone <git repo> <repo name>
cd <repo name>
make
```
 Then open a browser and enter `https://localhost` / `https://127.0.0.1` / `https://eadlim.42.fr`to access the website as a guest. If you add `/wp-login.php`to the the URL you get to the login page.

Makefile rules:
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
 
# Resources
- [Docker Documentation](https://docs.docker.com)
- [Stack Overflow](https://stackoverflow.com)
- [Docker Volumes Explained](https://dev.to/lovestaco/docker-volumes-explained-with-docker-compose-2p3f)
- [NGINX Documentation](https://nginx.org/en/docs)
- [MariaDB Documentation](https://mariadb.com/kb/en/documentation)
- [WordPress Documentation](https://developer.wordpress.org)
- [OpenSSL](https://www.openssl.org/docs)
- AI usage:
	- Co-planning the process of building the docker environment
	- Asking for clarification and explanation of syntax from config files, MySQL and sh scripts
	- Best practice recommendations
	- Debugging after struggling to find it myself

# Project description
### Virtual Machines vs Docker
VMs are full instances with there own operating system, binaries and libraries, taking up more space, resources and time on startup, which is mostly recommended for an active use of the Desktop, to be able to run a different OS or to have a Desktop with strict security isolation. Dockers are more efficient in every way and exist for running services just like in this project.
### Secrets vs Environment Variables
Secrets are data that should not be available to anyone but the host, like passwords, keys (API, SSH, ...) or any kind of credentials. Environment Variables are used by scripts or any other files to access recurring need of the same values, which are not secrets.
### Docker Network vs Host Network
Docker (/Bridge) Network gives each container their own IP and makes it possible to communicate with each other and since in this project we only want NGINX to connect to the internet directly, the Bridge Network is more suitable. Host Network makes the containers share the same host IP, removing the isolation that we want.
### Docker Volumes vs Bind Mounts
Both are used for keeping persistent data for the containers. Docker Volumes are a safer and more portable option and are managed by the Docker itself. Bind Mounts are a reference to an absolute path on the host machine and apply changes to the Docker if there are any on the host.