#!/bin/bash

# Script pour arrêter l'application Todo App

echo "🛑 Arrêt de l'application Todo App..."

# Vérifier si des conteneurs sont en cours d'exécution
if [ -z "$(docker compose ps -q)" ]; then
    echo "ℹ️  Aucun conteneur en cours d'exécution."
    exit 0
fi

# Arrêter les services
docker compose down

echo "✅ Application arrêtée"
echo ""
echo "💾 Les données sont conservées dans le dossier ./data/"
echo ""
echo "💡 Pour supprimer aussi les données, exécutez:"
echo "   docker compose down -v"
