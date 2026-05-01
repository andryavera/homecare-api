DOCKER = docker
COMPOSE = $(DOCKER) compose
PHP = php
EXEC = $(COMPOSE) exec app
ARTISAN = $(EXEC) $(PHP) artisan

.PHONY: up down build rebuild logs ps bash restart migrate

up:
	$(COMPOSE) up -d

down:
	$(COMPOSE) down

build:
	$(COMPOSE) build

rebuild:
	$(COMPOSE) build --no-cache

logs:
	$(COMPOSE) logs -f

ps:
	$(COMPOSE) ps

bash:
	$(COMPOSE) exec app bash

restart:
	$(COMPOSE) restart

migrate:
	$(ARTISAN) migrate

db-seed:
	$(ARTISAN) db:seed

db-reset:
	$(ARTISAN) migrate:reset