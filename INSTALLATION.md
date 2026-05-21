# 🚀 GUIDE D'INSTALLATION DÉTAILLÉ - Todo App

## 📋 Prérequis

### Système d'exploitation
- Linux, macOS ou Windows (avec WSL2)

### Logiciels requis
1. **Docker** (v20.10+)
   - [Installation Docker](https://docs.docker.com/install/)
   
2. **Docker Compose** (v1.29+)
   - [Installation Docker Compose](https://docs.docker.com/compose/install/)

3. **Git** (optionnel, pour cloner le projet)
   - [Installation Git](https://git-scm.com/download)

## 📥 Installation

### Étape 1: Récupérer le projet

```bash
# Option A: Cloner depuis Git
git clone https://github.com/votre-repo/todo_app.git
cd todo_app

# Option B: Télécharger le ZIP et extraire
# Puis naviguer dans le dossier
cd todo_app
```

### Étape 2: Préparer les permissions (Linux/macOS)

```bash
# Rendre les scripts exécutables
chmod +x start.sh stop.sh
```

### Étape 3: Vérifier Docker

```bash
# Vérifier Docker
docker --version
docker ps

# Vérifier Docker Compose
docker compose --version
```

## 🚀 Lancement de l'Application

### Option 1: Utiliser les scripts (Linux/macOS)

```bash
# Démarrer
./start.sh

# Arrêter
./stop.sh
```

### Option 2: Utiliser Docker Compose directement

```bash
# Démarrer en arrière-plan
docker compose up -d

# Voir les logs
docker compose logs -f

# Arrêter
docker compose down
```

### Option 3: Démarrage en mode développement

```bash
# Voir les logs en temps réel
docker compose up

# Appuyer sur Ctrl+C pour arrêter
```

## ✅ Vérification du Démarrage

Une fois lancée, vérifiez que tous les services sont actifs:

```bash
docker compose ps
```

Vous devriez voir:
```
NAME                   STATUS      PORTS
todo_app_mysql       Up (healthy)  3306/tcp
todo_app_backend     Up            80/tcp
todo_app_frontend    Up            3000/tcp
```

## 🌐 Accès à l'Application

Ouvrez votre navigateur et accédez à:

| Service | URL | Fonction |
|---------|-----|----------|
| Frontend | http://localhost:3000 | Interface utilisateur |
| API Backend | http://localhost/api | Endpoint API |
| Santé API | http://localhost/api/health | Statut serveur |

## 🧪 Test de Fonctionnement

### Test 1: Vérifier la santé de l'API

```bash
curl http://localhost/api/health
```

Réponse attendue:
```json
{"status":"ok"}
```

### Test 2: Récupérer les tâches

```bash
curl http://localhost/api/todos
```

Réponse attendue:
```json
[]
```

### Test 3: Créer une tâche

```bash
curl -X POST http://localhost/api/todos \
  -H "Content-Type: application/json" \
  -d '{"title":"Ma première tâche","description":""}'
```

### Test 4: Interface Frontend

Ouvrez http://localhost:3000 et testez:
- ✅ Ajouter une nouvelle tâche
- ✅ Marquer comme complétée
- ✅ Supprimer une tâche

## 🔧 Configuration Avancée

### Modifier les Ports

Éditez `docker compose.yml`:

```yaml
services:
  backend:
    ports:
      - "8080:80"  # Changez le port 80 à 8080
  
  frontend:
    ports:
      - "3001:3000"  # Changez le port 3000 à 3001
  
  mysql:
    ports:
      - "3307:3306"  # Changez le port 3306 à 3307
```

Puis redémarrez:
```bash
docker compose down
docker compose up -d
```

### Modifier les Identifiants MySQL

Éditez `docker compose.yml` (section `mysql`):

```yaml
mysql:
  environment:
    MYSQL_ROOT_PASSWORD: votre_nouveau_mot_de_passe
    MYSQL_DATABASE: votre_base_de_donnees
```

Et mettez à jour [backend/src/Database.php](backend/src/Database.php):

```php
private $host = 'mysql';
private $db_name = 'votre_base_de_donnees';
private $db_user = 'root';
private $db_pass = 'votre_nouveau_mot_de_passe';
```

## 📊 Inspection de la Base de Données

### Accéder à MySQL

```bash
docker compose exec mysql mysql -u root -prootpassword todo_app
```

Commandes SQL utiles:

```sql
-- Voir les tables
SHOW TABLES;

-- Voir la structure de la table todos
DESCRIBE todos;

-- Voir toutes les tâches
SELECT * FROM todos;

-- Compter les tâches
SELECT COUNT(*) FROM todos;

-- Quitter
EXIT;
```

### Via un client GUI

Utilisez un client MySQL comme:
- [MySQL Workbench](https://dev.mysql.com/downloads/workbench/)
- [phpMyAdmin](https://www.phpmyadmin.net/)
- [DataGrip](https://www.jetbrains.com/datagrip/)

Connexion:
- Host: `localhost`
- Port: `3306`
- User: `root`
- Password: `rootpassword`
- Database: `todo_app`

## 🐛 Dépannage

### Problème: "Port déjà utilisé"

```bash
# Trouver le processus utilisant le port
lsof -i :3000
lsof -i :80
lsof -i :3306

# Tuer le processus (exemple pour port 3000)
kill -9 <PID>

# Ou modifier les ports dans docker compose.yml
```

### Problème: "Erreur de connexion à la base de données"

```bash
# Vérifier les logs MySQL
docker compose logs mysql

# Attendez que MySQL soit prêt (peut prendre 30s)
docker compose logs mysql | grep "ready for connections"

# Redémarrer MySQL
docker compose restart mysql
```

### Problème: "Frontend ne communique pas avec l'API"

1. Vérifiez que l'API répond:
```bash
curl http://localhost/api/health
```

2. Vérifiez la configuration dans le navigateur (F12 > Console):
```javascript
// Dans la console du navigateur
fetch('http://localhost/api/health')
  .then(r => r.json())
  .then(d => console.log(d))
```

3. Vérifiez les logs du backend:
```bash
docker compose logs backend
```

### Problème: "Conteneur qui ne démarre pas"

```bash
# Voir les erreurs détaillées
docker compose logs

# Reconstruire les images
docker compose build --no-cache

# Redémarrer
docker compose up -d
```

### Problème: Permissions insuffisantes (Linux)

```bash
# Ajouter votre utilisateur au groupe docker
sudo usermod -aG docker $USER

# Recharger les permissions (reconnexion requise)
newgrp docker
```

## 📝 Gestion des Données

### Sauvegarder les données

```bash
# Les données sont dans ./data/
tar -czf backup_todo.tar.gz data/

# Ou avec Docker
docker compose exec mysql mysqldump -u root -prootpassword todo_app > backup.sql
```

### Restaurer les données

```bash
# Restaurer depuis le fichier SQL
docker compose exec mysql mysql -u root -prootpassword todo_app < backup.sql
```

### Réinitialiser la base de données

```bash
# Attention! Cela supprimera toutes les données
docker compose down -v
docker compose up -d
```

## 📈 Monitorage

### Voir les ressources utilisées

```bash
docker stats
```

### Voir les logs détaillés

```bash
# Tous les services
docker compose logs -f

# Dernier 100 lignes
docker compose logs --tail=100

# Depuis une heure
docker compose logs --since 1h

# Un service spécifique
docker compose logs -f backend
```

## 🔐 Sécurité en Production

⚠️ **Ne pas utiliser les configurations par défaut en production!**

1. **Modifier tous les mots de passe** dans `docker compose.yml`
2. **Activer HTTPS** avec un reverse proxy (Nginx, Traefik)
3. **Configurer les variables d'environnement** correctement
4. **Limiter l'accès aux ports** via firewall
5. **Utiliser un .env** au lieu de valeurs en dur

Exemple avec variables d'environnement:

```bash
# Créer un fichier .env
cp .env.example .env

# Éditer .env avec vos valeurs
nano .env
```

## 📚 Documentation Supplémentaire

- [README.md](README.md) - Documentation générale
- [docker compose.yml](docker compose.yml) - Configuration Docker
- [Backend API](backend/src/) - Code PHP
- [Frontend](frontend/src/) - Code React

## ✨ Étapes Suivantes

1. Personnalisez l'interface frontend
2. Ajoutez des fonctionnalités (catégories, priorités, dates limite)
3. Implémentez l'authentification utilisateur
4. Déployez en production
5. Configurez CI/CD

## 💬 Support

Pour toute question ou problème:
1. Consultez les logs: `docker compose logs`
2. Vérifiez la section Dépannage
3. Consultez la documentation officielle de Docker

---

**Bonne utilisation! 🎉**
