DC = docker compose
EXEC = docker exec -it
LOGS = docker logs
ENV_FILE = .env
APP_FILE = docker_compose/app.yml
APP_CONTAINER = main-app
PROJECT_DIR = .

.PHONY: run run-down run-logs run-stop run-shell

run:
	cd $(PROJECT_DIR) && $(DC) -f $(APP_FILE) --env-file $(ENV_FILE) up --build -d

run-down:
	cd $(PROJECT_DIR) && $(DC) -f $(APP_FILE) --env-file $(ENV_FILE) down -v

run-logs:
	$(LOGS) $(APP_CONTAINER) -f

run-shell:
	$(EXEC) $(APP_CONTAINER) bash

run-stop:
	cd $(PROJECT_DIR) && $(DC) -f $(APP_FILE) --env-file $(ENV_FILE) stop