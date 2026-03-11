SHELL := /bin/bash

.PHONY: preflight setup up down restart logs ps validate

preflight:
	./scripts/preflight.sh

setup: preflight
	./scripts/setup-network.sh

up: setup
	docker compose up -d

down:
	docker compose down

restart:
	docker compose down && docker compose up -d

logs:
	docker compose logs -f --tail=150

ps:
	docker compose ps

validate:
	@test -f .env || (echo ".env not found. Run: make setup" && exit 1)
	@test -f data/velocity/velocity.toml || (echo "Velocity config missing. Run: make setup" && exit 1)
	@test -f data/velocity/forwarding.secret || (echo "Forwarding secret missing. Run: make setup" && exit 1)
	@test -d templates/anarchy1 || (echo "Anarchy template missing" && exit 1)
	@echo "Validation OK"
