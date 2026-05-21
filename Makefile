 	.PHONY: help build up down logs logs-backend logs-frontend logs-mysql \
	restart clean test lint db-access shell-backend shell-frontend shell-mysql

help:
	@echo "📋 Todo App - Commandes Disponibles"
	@echo ""
	@echo "🚀 Démarrage"
	@echo "  make up              - Démarrer l'application"
	@echo "  make down            - Arrêter l'application"
	@echo "  make restart         - Redémarrer l'application"
	@echo ""
	@echo "🏗️  Build"
	@echo "  make build           - Construire les images Docker"
	@echo "  make build-clean     - Reconstruire les images (sans cache)"
	@echo ""
	@echo "📊 Logs"
	@echo "  make logs            - Voir tous les logs"
	@echo "  make logs-backend    - Voir les logs du backend"
	@echo "  make logs-frontend   - Voir les logs du frontend"
	@echo "  make logs-mysql      - Voir les logs de MySQL"
	@echo ""
	@echo "🛠️  Shells"
	@echo "  make shell-backend   - Accéder au shell PHP"
	@echo "  make shell-frontend  - Accéder au shell Node.js"
	@echo "  make shell-mysql     - Accéder au shell MySQL"
	@echo ""
	@echo "💾 Base de Données"
	@echo "  make db-access       - Accéder à MySQL en ligne de commande"
	@echo "  make db-backup       - Sauvegarder la base de données"
	@echo "  make db-restore FILE=backup.sql - Restaurer une sauvegarde"
	@echo ""
	@echo "🧪 Tests & Qualité"
	@echo "  make test            - Lancer les tests"
	@echo "  make lint            - Vérifier la qualité du code"
	@echo ""
	@echo "🧹 Nettoyage"
	@echo "  make clean           - Arrêter et supprimer les conteneurs"
	@echo "  make clean-all       - Arrêter et supprimer conteneurs + volumes"
	@echo ""
	@echo "📡 API"
	@echo "  make health-check    - Vérifier la santé du serveur"
	@echo "  make test-api        - Tester l'API"
	@echo ""

# Démarrage
up:
	docker compose up -d
	@echo "✅ Application démarrée!"
	@echo "🌐 Frontend: http://localhost:3000"
	@echo "📡 Backend: http://localhost/api"
	@docker compose ps

down:
	docker compose down
	@echo "✅ Application arrêtée"

restart: down up

# Build
build:
	docker compose build

build-clean:
	docker compose build --no-cache

# Logs
logs:
	docker compose logs -f

logs-backend:
	docker compose logs -f backend

logs-frontend:
	docker compose logs -f frontend

logs-mysql:
	docker compose logs -f mysql

# Shells
shell-backend:
	docker compose exec backend bash

shell-frontend:
	docker compose exec frontend sh

shell-mysql:
	docker compose exec mysql bash

# Database
db-access:
	docker compose exec mysql mysql -u root -prootpassword todo_app

db-backup:
	@mkdir -p backups
	docker compose exec mysql mysqldump -u root -prootpassword todo_app > backups/todo_backup_$(shell date +%Y%m%d_%H%M%S).sql
	@echo "✅ Sauvegarde créée dans backups/"

db-restore:
	@if [ -z "$(FILE)" ]; then \
		echo "❌ Erreur: Spécifiez le fichier"; \
		echo "Usage: make db-restore FILE=backup.sql"; \
		exit 1; \
	fi
	docker compose exec mysql mysql -u root -prootpassword todo_app < $(FILE)
	@echo "✅ Base de données restaurée"

# Tests
test:
	@echo "🧪 Exécution des tests..."
	docker compose exec frontend npm test -- --watchAll=false
	@echo "✅ Tests frontend terminés"

lint:
	@echo "🔍 Vérification du code..."
	docker compose exec frontend npm run lint || true
	@echo "✅ Vérification terminée"

# Health
health-check:
	@curl -s http://localhost/api/health | jq . || echo "❌ Serveur non accessible"

test-api:
	@echo "🧪 Test de l'API..."
	@echo "1️⃣  Health check..."
	@curl -s http://localhost/api/health | jq .
	@echo "\n2️⃣  Récupérer les tâches..."
	@curl -s http://localhost/api/todos | jq .
	@echo "✅ Tests API terminés"

# Status
ps:
	@docker compose ps

# Nettoyage
clean:
	docker compose down
	@echo "✅ Conteneurs arrêtés et supprimés"

clean-all: clean
	docker compose down -v
	@echo "✅ Conteneurs, volumes et réseau supprimés"
	@echo "⚠️  Les données de la base sont supprimées!"

# Développement
dev-install-frontend:
	docker compose exec frontend npm install

dev-install-backend:
	# PHP n'utilise pas npm, utilisez composer si nécessaire

dev-logs-follow:
	docker compose logs -f --tail=50

dev-reset:
	@echo "⚠️  Réinitialisation complète..."
	docker compose down -v
	docker compose build --no-cache
	docker compose up -d
	@echo "✅ Application réinitialisée!"

# Info
info:
	@echo "📊 État du Système"
	@echo ""
	@echo "Conteneurs:"
	@docker compose ps
	@echo ""
	@echo "Utilisation des ressources:"
	@docker stats --no-stream --format "table {{.Container}}\t{{.CPUPerc}}\t{{.MemUsage}}" 2>/dev/null || echo "Stats non disponibles"
	@echo ""
	@echo "Volumes:"
	@docker volume ls | grep todo_app || echo "Aucun volume"

# Par défaut
.DEFAULT_GOAL := help
