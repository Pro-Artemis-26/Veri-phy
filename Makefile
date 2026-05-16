SHELL := /bin/bash
COMPOSE = docker compose
ENV_SOURCE = Veri-phy-backend/.env.example
ENV_TARGET = Veri-phy-backend/.env

.PHONY: help up down build logs backend frontend mobile demo env clean

help:
	@echo "Usage: make <target>"
	@echo "Available targets:"
	@echo "  up         Build and start all services"
	@echo "  down       Stop all services and remove networks"
	@echo "  build      Build all service images"
	@echo "  logs       Follow logs for all services"
	@echo "  backend    Start only the backend service"
	@echo "  frontend   Start only the frontend service"
	@echo "  mobile     Start only the mobile service"
	@echo "  demo       Start only the demo service"
	@echo "  env        Create backend .env from example if missing"
	@echo "  clean      Remove built images and dangling resources"

up:
	$(COMPOSE) up --build

down:
	$(COMPOSE) down --volumes

build:
	$(COMPOSE) build

logs:
	$(COMPOSE) logs --tail=200 -f

backend:
	$(COMPOSE) up --build -d backend

frontend:
	$(COMPOSE) up --build -d frontend

mobile:
	$(COMPOSE) up --build -d mobile

demo:
	$(COMPOSE) up --build -d demo

env:
	@if [ ! -f "$(ENV_TARGET)" ]; then cp "$(ENV_SOURCE)" "$(ENV_TARGET)" && echo "Created $(ENV_TARGET) from example."; else echo "$(ENV_TARGET) already exists."; fi

clean:
	$(COMPOSE) down --rmi local --volumes --remove-orphans
