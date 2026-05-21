#!/bin/bash

# Script de démarrage de l'application Todo App

echo "🚀 Démarrage de l'application Todo App..."

# Vérifier si Docker et Docker Compose sont installés
if ! command -v docker &> /dev/null; then
    echo "❌ Docker n'est pas installé. Veuillez installer Docker."
    exit 1
fi

if ! command -v docker compose &> /dev/null; then
    echo "❌ Docker Compose n'est pas installé. Veuillez installer Docker Compose."
    exit 1
fi

# Démarrer les services
echo "📦 Démarrage des conteneurs..."
docker compose up -d

# Attendre que les services se lancent
echo "⏳ Attente du démarrage des services..."
sleep 5

# Vérifier l'état des services
echo "✅ Services lancés:"
docker compose ps

echo ""
echo "🎉 Application prête!"
echo ""
echo "📱 Accès aux services:"
echo "   - Frontend: http://localhost:3000"
echo "   - Backend API: http://localhost/api"
echo "   - MySQL: localhost:3306"
echo ""
echo "💡 Commandes utiles:"
echo "   - Voir les logs: docker compose logs -f"
echo "   - Arrêter: docker compose down"
echo "   - Arrêter et supprimer les données: docker compose down -v"
