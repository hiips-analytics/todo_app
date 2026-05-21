#!/usr/bin/env python3
"""
Script d'initialisation et de gestion de la Todo App
"""

import os
import subprocess
import sys
from pathlib import Path

class TodoApp:
    def __init__(self):
        self.root_dir = Path(__file__).parent
        self.project_name = "Todo App"
        
    def print_header(self, text):
        print(f"\n{'='*60}")
        print(f"  {text}")
        print(f"{'='*60}\n")
    
    def run_command(self, cmd, description=""):
        """Exécuter une commande shell"""
        if description:
            print(f"⏳ {description}...")
        try:
            result = subprocess.run(cmd, shell=True, capture_output=True, text=True)
            if result.returncode != 0:
                print(f"❌ Erreur: {result.stderr}")
                return False
            return True
        except Exception as e:
            print(f"❌ Exception: {e}")
            return False
    
    def check_requirements(self):
        """Vérifier que Docker et Docker Compose sont installés"""
        self.print_header("Vérification des Prérequis")
        
        # Vérifier Docker
        if not self.run_command("docker --version", "Vérification de Docker"):
            print("❌ Docker n'est pas installé")
            return False
        
        # Vérifier Docker Compose
        if not self.run_command("docker compose --version", "Vérification de Docker Compose"):
            print("❌ Docker Compose n'est pas installé")
            return False
        
        print("✅ Tous les prérequis sont satisfaits")
        return True
    
    def start(self):
        """Démarrer l'application"""
        self.print_header("Démarrage de la Todo App")
        
        if not self.run_command("docker compose up -d", "Démarrage des conteneurs"):
            return False
        
        print("✅ Application démarrée avec succès!")
        print("\n📱 Accès aux services:")
        print("   - Frontend: http://localhost:3000")
        print("   - Backend API: http://localhost/api")
        print("   - Health: http://localhost/api/health")
        
        return True
    
    def stop(self):
        """Arrêter l'application"""
        self.print_header("Arrêt de la Todo App")
        
        if self.run_command("docker compose down", "Arrêt des conteneurs"):
            print("✅ Application arrêtée")
            return True
        return False
    
    def status(self):
        """Afficher l'état des conteneurs"""
        self.print_header("État des Services")
        self.run_command("docker compose ps")
    
    def logs(self, service=None):
        """Afficher les logs"""
        self.print_header(f"Logs {f'- {service}' if service else ''}")
        cmd = "docker compose logs -f"
        if service:
            cmd += f" {service}"
        self.run_command(cmd)
    
    def build(self):
        """Construire les images"""
        self.print_header("Construction des Images Docker")
        self.run_command("docker compose build")
    
    def clean(self):
        """Nettoyer l'application"""
        self.print_header("Nettoyage")
        response = input("Êtes-vous sûr? (y/n): ").lower()
        
        if response == 'y':
            self.run_command("docker compose down -v", "Suppression des conteneurs et volumes")
            print("✅ Nettoyage terminé")
        else:
            print("❌ Opération annulée")
    
    def show_help(self):
        """Afficher l'aide"""
        help_text = f"""
╔════════════════════════════════════════════════════════╗
║             {self.project_name} - Guide de Démarrage             ║
╚════════════════════════════════════════════════════════╝

📋 COMMANDES DISPONIBLES:

  python setup.py check      - Vérifier les prérequis
  python setup.py start      - Démarrer l'application
  python setup.py stop       - Arrêter l'application
  python setup.py status     - Afficher l'état
  python setup.py logs       - Afficher tous les logs
  python setup.py logs backend   - Logs du backend
  python setup.py logs frontend  - Logs du frontend
  python setup.py logs mysql     - Logs de MySQL
  python setup.py build      - Construire les images
  python setup.py clean      - Nettoyer l'application

🚀 DÉMARRAGE RAPIDE:

  1. Vérifier les prérequis:
     python setup.py check

  2. Démarrer l'application:
     python setup.py start

  3. Accéder à l'application:
     - Frontend: http://localhost:3000
     - API: http://localhost/api

  4. Afficher les logs:
     python setup.py logs

  5. Arrêter l'application:
     python setup.py stop

📚 DOCUMENTATION:

  - README.md        - Vue d'ensemble
  - INSTALLATION.md  - Guide d'installation détaillé
  - DEVELOPMENT.md   - Guide de développement
  - ARCHITECTURE.md  - Documentation technique
  - API_EXAMPLES.md  - Exemples d'API

💡 COMMANDES UTILES AVEC DOCKER COMPOSE:

  docker compose ps              - État des conteneurs
  docker compose logs -f         - Logs en temps réel
  docker compose exec backend bash    - Shell PHP
  docker compose exec mysql mysql -u root -prootpassword todo_app
  
📞 BESOIN D'AIDE?

  1. Consultez la documentation
  2. Vérifiez les logs: python setup.py logs
  3. Redémarrez: python setup.py stop && python setup.py start
"""
        print(help_text)

def main():
    app = TodoApp()
    
    if len(sys.argv) < 2:
        app.show_help()
        return
    
    command = sys.argv[1]
    
    if command == "check":
        app.check_requirements()
    elif command == "start":
        if app.check_requirements():
            app.start()
    elif command == "stop":
        app.stop()
    elif command == "status":
        app.status()
    elif command == "logs":
        service = sys.argv[2] if len(sys.argv) > 2 else None
        app.logs(service)
    elif command == "build":
        app.build()
    elif command == "clean":
        app.clean()
    elif command == "help":
        app.show_help()
    else:
        print(f"❌ Commande inconnue: {command}")
        app.show_help()

if __name__ == "__main__":
    main()
