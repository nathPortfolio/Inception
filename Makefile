# Vars
DOCKER_COMPOSE = docker-compose -f srcs/docker-compose.yml

# Lift application
up:
	$(DOCKER_COMPOSE) up -d
#	DOCKER_BUILDKIT=0 $(DOCKER_COMPOSE) up -d

# Relaunch application (rebuilds containers & lifts services)
rebuild:
	$(DOCKER_COMPOSE) up --build -d

# Stop application without removing containers
stop:
	$(DOCKER_COMPOSE) stop

# Stop application & delete containers & networks
down:
	$(DOCKER_COMPOSE) down --volumes

# Eliminate containers, nets & volumes (useful for cleaning everything)
clean:
	$(DOCKER_COMPOSE) down --volumes --remove-orphans

# Delete images built by Docker
clean-images:
	docker rmi -f $(docker images -q)

# Eliminate unused volumes
clean-volumes:
	docker volume prune -f

# Clean everything (containers, images, volumes, networks)
clean-all:
	$(DOCKER_COMPOSE) down --rmi all --volumes --remove-orphans
	docker system prune -af
	docker volume prune -f
	docker network prune -f

# Show service logs
logs:
	$(DOCKER_COMPOSE) logs -f

# View running containers' status
ps:
	$(DOCKER_COMPOSE) ps

# View stoped & in execution containers' status
ps+:
	$(DOCKER_COMPOSE) ps -a

# NGINX container console access
sh-nginx:
	docker exec -it nginx /bin/sh

# WordPress container console access
sh-wordpress:
	docker exec -it wordpress /bin/sh

# MariaDB container console access
sh-mariadb:
	docker exec -it mariadb /bin/sh

# Statement of false objectives (in case of having files with names equal to make rules)
.PHONY: up rebuild stop down clean clean-images clean-volumes clean-all logs ps shell-nginx shell-wordpress shell-mariadb
