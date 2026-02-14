# ==========================
# Variables
# ==========================
COMPOSE = docker compose

# ==========================
# Main Targets
# ==========================

# Build the image
build:
	COMPOSE_BAKE=true $(COMPOSE) build

# Build the image in detached mode (no cache)
build-d:
	COMPOSE_BAKE=true $(COMPOSE) build -d

# Start everything in the background
up:
	COMPOSE_BAKE=true $(COMPOSE) up -d

# Stop everything
down:
	$(COMPOSE) down

# Rebuild everything from scratch
rebuild:
	$(COMPOSE) down
	COMPOSE_BAKE=true $(COMPOSE) build --no-cache
	COMPOSE_BAKE=true $(COMPOSE) up -d

# Clean containers, volumes, and images of the project
clean:
	$(COMPOSE) down -v --remove-orphans

# Reset everything from scratch (FULL RESET)
reset:
	$(COMPOSE) down -v --remove-orphans
	COMPOSE_BAKE=true $(COMPOSE) build --no-cache
	COMPOSE_BAKE=true $(COMPOSE) up -d

# ==========================
# Django Targets
# ==========================

# Create a new Django app
startapp:
	@if [ -z "$(APP)" ]; then \
		echo "ERROR: You must provide the app name. Example:"; \
		echo "  make makemigrations APP=my_app"; \
		exit 1; \
	fi
	$(COMPOSE) exec backend python manage.py startapp $(APP)

# Make migrations for a specific app
makemigrations:
	@if [ -z "$(APP)" ]; then \
		echo "ERROR: You must provide the app name. Example:"; \
		echo "  make makemigrations APP=my_app"; \
		exit 1; \
	fi
	$(COMPOSE) exec backend python manage.py makemigrations $(APP)

# Apply migrations to the database
migrate:
	$(COMPOSE) exec backend python manage.py migrate

# Open the Django shell
dbshell:
	$(COMPOSE) exec backend python manage.py dbshell
