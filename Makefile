COMPOSE_FILE_LOCAL=docker-compose.local.yml
CONTAINER_APP_LOCAL=laravel-app-local

COMPOSE_FILE_DEV=docker-compose.dev.yml
CONTAINER_APP_DEV=laravel-app-dev


# Local
start-local:
	docker compose -f $(COMPOSE_FILE_LOCAL) up -d

start-local-watch:
	docker compose -f $(COMPOSE_FILE_LOCAL) up

build-local:
	docker compose -f $(COMPOSE_FILE_LOCAL) up --build --remove-orphans --force-recreate -d

build-local-watch:
	docker compose -f $(COMPOSE_FILE_LOCAL) up --build --remove-orphans --force-recreate

stop-local:
	docker compose -f $(COMPOSE_FILE_LOCAL) stop

down-local:
	docker compose -f $(COMPOSE_FILE_LOCAL) down

remove-local:
	docker compose -f $(COMPOSE_FILE_LOCAL) down --rmi all --volumes --remove-orphans

logs-local:
	docker compose -f $(COMPOSE_FILE_LOCAL) logs -f


# Development
start-dev:
	docker compose -f $(COMPOSE_FILE_DEV) up -d

start-dev-watch:
	docker compose -f $(COMPOSE_FILE_DEV) up

build-dev:
	docker compose -f $(COMPOSE_FILE_DEV) up --build --remove-orphans --force-recreate -d

build-dev-watch:
	docker compose -f $(COMPOSE_FILE_DEV) up --build --remove-orphans --force-recreate

stop-dev:
	docker compose -f $(COMPOSE_FILE_DEV) stop

down-dev:
	docker compose -f $(COMPOSE_FILE_DEV) down

remove-dev:
	docker compose -f $(COMPOSE_FILE_DEV) down --rmi all --volumes --remove-orphans

logs-dev:
	docker compose -f $(COMPOSE_FILE_DEV) logs -f


# Artisan Commands
docker-artisan-migrate:
	docker exec -it $(CONTAINER_APP_LOCAL) php artisan migrate

docker-artisan-migrate-fresh:
	docker exec -it $(CONTAINER_APP_LOCAL) php artisan migrate:fresh

docker-artisan-seed:
	docker exec -it $(CONTAINER_APP_LOCAL) php artisan db:seed

docker-artisan-storage-link:
	docker exec -it $(CONTAINER_APP_LOCAL) php artisan storage:link

docker-artisan-optimize:
	docker exec -it $(CONTAINER_APP_LOCAL) php artisan optimize

docker-artisan-route-cache:
	docker exec -it $(CONTAINER_APP_LOCAL) php artisan route:cache

docker-artisan-view-cache:
	docker exec -it $(CONTAINER_APP_LOCAL) php artisan view:cache

docker-artisan-config-cache:
	docker exec -it $(CONTAINER_APP_LOCAL) php artisan config:cache

docker-artisan-cache-clear:
	docker exec -it $(CONTAINER_APP_LOCAL) php artisan cache:clear

docker-artisan-route-clear:
	docker exec -it $(CONTAINER_APP_LOCAL) php artisan route:clear

docker-artisan-view-clear:
	docker exec -it $(CONTAINER_APP_LOCAL) php artisan view:clear

docker-artisan-route-list:
	docker exec -it $(CONTAINER_APP_LOCAL) php artisan route:list

docker-artisan-tinker:
	docker exec -it $(CONTAINER_APP_LOCAL) php artisan tinker
