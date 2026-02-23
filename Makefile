# ==============================================================
# Variables generales
# ==============================================================

ENV_FILE := .env
DOCKER_COMPOSE := docker compose

# Colors
BLUE := \033[0;34m
GREEN := \033[0;32m
RED := \033[0;31m
RESET := \033[0m

# Cargar variables del .env
ifneq (,$(wildcard $(ENV_FILE)))
    include $(ENV_FILE)
    export
endif

# ==============================================================
# Ayuda y comandos disponibles
# ==============================================================

.PHONY: help init up down logs rebuild clean

help:
	@echo ""
	@echo "Proyecto Plantilla - Comandos disponibles:"
	@echo ""
	@echo "Inicialización:"
	@echo "  make init           - Crea .env e instala dependencias"
	@echo ""
	@echo "Ejecución:"
	@echo "  make up             - Levanta todos los servicios"
	@echo "  make down           - Detiene todos los servicios"
	@echo "  make rebuild        - Reconstruye imágenes y levanta contenedores"
	@echo ""
	@echo "Logs:"
	@echo "  make logs           - Logs de todos los servicios"
	@echo "  make logs-backend   - Logs del backend"
	@echo "  make logs-frontend  - Logs del frontend"
	@echo "  make logs-postgres  - Logs de PostgreSQL"
	@echo ""
	@echo "Acceso a contenedores:"
	@echo "  make in-backend     - Entrar al contenedor backend"
	@echo "  make in-frontend    - Entrar al contenedor frontend"
	@echo ""
	@echo "Migraciones:"
	@echo "  make migrate        - Ejecutar migraciones pendientes"
	@echo "  make revert         - Revertir última migración"
	@echo ""
	@echo "Mantenimiento:"
	@echo "  make clean          - Limpia contenedores y volúmenes"
	@echo ""

# ==============================================================
# Inicialización
# ==============================================================

init:
	@echo "$(BLUE)Inicializando proyecto...$(RESET)"
	@if [ ! -f .env ]; then cp .env.example .env && echo "$(GREEN).env creado desde .env.example$(RESET)"; else echo "$(BLUE).env ya existe$(RESET)"; fi
	@echo "$(GREEN)✓ Proyecto inicializado$(RESET)"
	@echo "$(BLUE)Edita el archivo .env con tus configuraciones$(RESET)"
	@echo "$(BLUE)Luego ejecuta 'make up' para levantar los servicios$(RESET)"

# ==============================================================
# Ejecución principal
# ==============================================================

up:
	@echo "$(BLUE)Levantando servicios...$(RESET)"
	@if [ ! -f $(ENV_FILE) ]; then \
		echo "$(RED)Error: No existe el archivo .env. Ejecuta 'make init' primero$(RESET)"; \
		exit 1; \
	fi
	@if [ ! -d src/frontend/node_modules ]; then \
		echo "$(BLUE)Instalando dependencias del frontend...$(RESET)"; \
		docker run --rm -u $(shell id -u):$(shell id -g) -v $(PWD)/src/frontend:/app -w /app node:22-alpine3.20 npm install; \
	fi
	@if [ ! -d src/backend/node_modules ]; then \
		echo "$(BLUE)Instalando dependencias del backend...$(RESET)"; \
		docker run --rm -u $(shell id -u):$(shell id -g) -v $(PWD)/src/backend:/app -w /app node:22-alpine3.20 npm install; \
	fi
	@$(DOCKER_COMPOSE) build
	@$(DOCKER_COMPOSE) up -d
	@echo "$(GREEN)✓ Servicios levantados$(RESET)"
	@echo ""
	@echo "URLs disponibles:"
	@echo "   - Backend:  http://localhost:$(BACKEND_PORT)"
	@echo "   - Frontend: http://localhost:$(FRONTEND_PORT)"
	@echo "   - Postgres: localhost:$(POSTGRES_EXTERNAL_PORT)"

down:
	@echo "$(BLUE)Deteniendo servicios...$(RESET)"
	@$(DOCKER_COMPOSE) down
	@echo "$(GREEN)✓ Servicios detenidos$(RESET)"

# ==============================================================
# Logs
# ==============================================================

logs:
	@$(DOCKER_COMPOSE) logs -f

logs-backend:
	@$(DOCKER_COMPOSE) logs -f backend

logs-frontend:
	@$(DOCKER_COMPOSE) logs -f frontend

logs-postgres:
	@$(DOCKER_COMPOSE) logs -f postgres

# ==============================================================
# Ingresar dentro de los servicios
# ==============================================================

in-backend:
	@echo "$(BLUE)Ingresando al contenedor backend...$(RESET)"
	@$(DOCKER_COMPOSE) exec backend sh

in-frontend:
	@echo "$(BLUE)Ingresando al contenedor frontend...$(RESET)"
	@$(DOCKER_COMPOSE) exec frontend sh

# ==============================================================
# Migraciones
# ==============================================================

migrate:
	@echo "$(BLUE)Ejecutando migraciones pendientes...$(RESET)"
	@$(DOCKER_COMPOSE) exec backend npm run typeorm:run

revert:
	@echo "$(BLUE)Revirtiendo última migración...$(RESET)"
	@$(DOCKER_COMPOSE) exec backend npm run typeorm:revert

# ==============================================================
# Limpieza
# ==============================================================

clean:
	@echo "$(BLUE)Limpiando contenedores, volúmenes y caché...$(RESET)"
	@$(DOCKER_COMPOSE) down -v --remove-orphans
	@docker system prune -f
	@echo "$(GREEN)✓ Limpieza completada$(RESET)"
