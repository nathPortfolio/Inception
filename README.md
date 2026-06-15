# INCEPTION

## What is Docker ?

Is a platform that allows to automate the deployment, scalling, and management of
applications in lightweight, portable containers, providing consistency across
different environments.

## Docker's basic function :

Create, manage, and run containers that package applications and their dependencies,
ensuring consistent and isolated environments across different systems.

## docker-compose :

Is a tool that defines and manages multi-container Docker applications using a
YAML file, allowing to start, stop, and configure all containers with a single
command.

## docker-compose's basic function :

Define, configure, and manage multi-container Docker applications.

## Difference between a Docker image used with & without docker-compose :

Without :

1. **Standalone Usage :** a Docker image can be run directly using the 'docker run'
command, creating a single container instance.

2. **Manual conf :** each container's conf (networking, environment variables, ports,
volimes, etc.) needs to be specified manually for every run.

3. **Individual management :** each container has to be manage separately, which can
be cunbersome when dealing with multiple containers.

With :

- **Multi-container orchestration :** docker compose allows to define and manage 
multiple Docker images as services in a single 'docker-compose.yml' file.

- **Simplified conf :** all container conf, dependencies, networking, volumes, and
environment variables are centralized in the YAML file.

- **Unified management :** with one command 'docker-compose up', is possible to 
build, start, stop, and manage all containers and their interactions, making it
easier to handle complex applications with multiple services.

## Advantage of Docker over VMs :

Docker offers faster startup, lower resource usage, better portability, and
simpler deployement compared to VMs.

## Advantages of the project's structure :

1. **Modularity and Organization :** Each service (MariaDB, NGINX, WordPress) has 
its own directory under srcs/requirements/, keeping related Dockerfiles, 
configuration files, and other resources organized. This separation makes it easy 
to manage, update, or debug specific services without impacting others.

2. **Reusability and Maintainability :** By organizing service-specific files into 
separate directories, it becomes easier to reuse components or update them 
independently. For example, you can modify the nginx configuration or upgrade 
WordPress without affecting the database configuration.

3. **Environment Management :** The .env file is stored in srcs/, which keeps 
environment variables centralized. It allows you to easily change variables 
(e.g., passwords, domain names) in one place. This also enhances security by keeping 
sensitive information out of the main docker-compose.yml file.

4. **Security and Compliance :** Sensitive credentials and environment variables 
are stored in a .env file that is ignored by git, ensuring they are not exposed in 
version control. This practice prevents accidental leaks of credentials or API 
keys, which is crucial for both security and compliance.

5. **Simplified Docker Compose Configuration :** The docker-compose.yml file is kept 
at the root of the srcs/ directory, making it the central point for managing and 
orchestrating all containers. This ensures that the setup and teardown of services 
can be handled with a single command (docker-compose up/down).

6. **Scalability and Collaboration :** The clear structure facilitates collaboration 
among team members. Each team member can work on different services or configurations 
without causing conflicts. It also makes scaling the project easier as new services 
can be added by following the same structure.

## nginx

Is a high-performance, open-source web server and reverse proxy server. It was
created to handle high numbers of concurrent connections with low ressource
consumption.

The way nginx and its modules work is determined in the configuration file.
By default, the configuration file is named nginx.conf and placed in the directory
`/usr/local/nginx/conf`, `/etc/nginx`, or `/usr/local/etc/nginx`.

In the context of WordPress, NGINX acts as the web server that handles incoming user 
requests.

### PHP_FPM

Is a PHP process manager designed to handle a large number of PHP scripts 
simultaneously. In this project's configuration, NGINX will send PHP request to 
PHP_FPM for processing.

## WordPress

Is a content management system (CMS) that allows to create and manage websites. It 
works with PHP and needs a database to store its content.

### WP-CLI

The **WordPress Command Line Interface** is a command line tool that allows you to 
interact and manage a WordPress installation without using the web interface.
WP-CLI is extremely useful for automating tasks, performing configurations, and 
managing WordPress quickly and efficiently.

### Database

Is an organized collection of information or data, which is stored and managed so 
that it can easily accessed, manipulated and updated.
In the case of WordPress, the database stores all site information, such as :
* Posts & pages.
* Comments.
* Site configurations.
* User information.
* Meta data (such as plugin & the theme configuration).

### Realtional Database

Is a type of database that organaizes and stores data in a form of thables, which 
are related to each other by a set of rules. This type of database follows the 
relational model, where data is structured in tables (or relations) that are composed 
of rows and columns.

**Tables:** are like spreadsheets. Each table stores related data, organized in rows 
and columns.
**Rows:** represent a single record in the table. For example: in a table of users, 
each row could represent a different user.
**Columns:** represent a specific type of data that is stored for each record (name, 
email, password, etc).

## mariaDB

Is a realtional database management system (RDBMS), derived form MySQL. It is used to
store and manage information in a structured way using tables.
It works using a language called SQL (Structured Query Language), which allows queries 
to insert, update, delete and retrieve data.

___________________________________________________________________________________

## LINKS

### Nginx

** Nginx for beginners **
https://nginx.org/en/docs/beginners_guide.html

** location explanations **
https://www.digitalocean.com/community/tutorials/nginx-location-directive

** Nginx definitions **
https://nginx.org/en/docs/http/ngx_http_core_module.html

## Project Overview

Inception is the 42-school project that builds a multi-container Docker stack to host a PHP/WordPress application. The repository contains Dockerfiles, configuration and orchestration for services commonly required in a production-like environment: NGINX, PHP-FPM (WordPress), MariaDB, Redis, Adminer, FTP, Maildev and static site/web server components.

## Prerequisites

- Docker Engine (Docker Desktop or Docker CE)
- docker-compose (v1 or v2 compatible) or the `docker compose` plugin
- GNU Make
- A POSIX shell (bash/zsh) to run `env_script.sh` (optional)

## Quick Start / Usage

1. Create an environment file for `docker-compose` variables (recommended path: `srcs/.env`). You can generate a template interactively with the helper script:

```bash
bash env_script.sh
# when prompted, enter: srcs/.env
```

2. Build and start the whole stack (detached):

```bash
make up
```

3. Rebuild containers and restart (useful after changes to Dockerfiles or configs):

```bash
make rebuild
```

4. Stop the services (containers remain):

```bash
make stop
```

5. Stop and remove containers, networks and volumes defined by compose:

```bash
make down
```

6. Full cleanup (containers, images, volumes, networks):

```bash
make clean-all
```

7. Useful commands:

```bash
make logs        # follow logs
make ps          # show running services
make ps+         # show all containers
make sh-nginx    # open a shell inside the nginx container
make sh-wordpress
make sh-mariadb
```

## Where files live

- Docker Compose: `srcs/docker-compose.yml`
- Environment file: `srcs/.env` (create from `env_script.sh`)
- Service Dockerfiles & configs: `srcs/requirements/*`

## Services included

- `nginx` — reverse proxy / web server
- `wordpress` — PHP / WordPress + PHP-FPM
- `mariadb` — database for WordPress
- `redis` — caching (WP Redis)
- `adminer` — database GUI
- `ftp` — FTP service for file uploads
- `maildev` — SMTP testing UI
- `site` / `webserv` — static / custom webserver components

## Notes & Troubleshooting

- Ensure Docker is running and you have sufficient permissions to run Docker commands.
- If ports are already in use, update `NGINX_PORT` or other port variables in `srcs/.env` before `make up`.
- Use `make logs` to inspect service startup errors.
- If WordPress cannot connect to the database, verify `MYSQL_HOST`, `MYSQL_USER`, `MYSQL_PASSWORD` and `MYSQL_DATABASE` in `srcs/.env`.
- To rebuild a single service manually, use `docker-compose -f srcs/docker-compose.yml build <service>` and then `make up`.

If you want, I can also add examples showing how to customise `srcs/.env` values or include sample `docker-compose` excerpts.
