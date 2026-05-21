# 📝 Todo App - Application Conteneurisée

Une application Todo complète avec:
- **Backend**: PHP 8.2 avec Apache
- **Frontend**: React JS
- **Database**: MySQL 8.0
- **Orchestration**: Docker Compose

## 📋 Structure du Projet

```
todo_app/
├── backend/
│   ├── src/
│   │   ├── index.php          # Point d'entrée API
│   │   ├── Database.php       # Classe de connexion BD
│   │   └── Todo.php           # Classe métier Todo
│   ├── Dockerfile
│   └── php.ini
├── frontend/
│   ├── public/
│   │   └── index.html
│   ├── src/
│   │   ├── App.js             # Composant principal
│   │   ├── index.js
│   │   ├── index.css
│   │   └── App.css
│   ├── Dockerfile
│   ├── nginx.conf
│   └── package.json
├── docker compose.yml
├── README.md
└── data/                      # Volume MySQL
```

## 🚀 Démarrage Rapide

### Prérequis
- Docker
- Docker Compose

### Installation et Lancement

```bash
# Cloner/accéder au dossier du projet
cd todo_app

# Démarrer tous les services
docker compose up -d

# Vérifier le statut des conteneurs
docker compose ps
```

### Accès aux Services

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost/api
- **MySQL**: localhost:3306

## 🛠️ API Endpoints

### GET /api/todos
Récupère la liste de toutes les tâches.

```bash
curl http://localhost/api/todos
```

### POST /api/todos
Crée une nouvelle tâche.

```bash
curl -X POST http://localhost/api/todos \
  -H "Content-Type: application/json" \
  -d '{"title":"Ma tâche","description":""}'
```

### GET /api/todos/{id}
Récupère une tâche spécifique.

```bash
curl http://localhost/api/todos/1
```

### PUT /api/todos/{id}
Met à jour une tâche.

```bash
curl -X PUT http://localhost/api/todos/1 \
  -H "Content-Type: application/json" \
  -d '{"title":"Tâche modifiée","completed":true}'
```

### DELETE /api/todos/{id}
Supprime une tâche.

```bash
curl -X DELETE http://localhost/api/todos/1
```

### GET /api/health
Vérifie la santé du serveur.

```bash
curl http://localhost/api/health
```

## 🗄️ Base de Données

### Table: todos

| Colonne | Type | Description |
|---------|------|-------------|
| id | INT | Clé primaire auto-incrémentée |
| title | VARCHAR(255) | Titre de la tâche (obligatoire) |
| description | TEXT | Description de la tâche (optionnel) |
| completed | BOOLEAN | Statut de completion (défaut: false) |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de dernière modification |

## 📱 Fonctionnalités Frontend

- ✅ Ajouter une nouvelle tâche
- ✅ Marquer une tâche comme complétée
- ✅ Supprimer une tâche
- ✅ Affichage en temps réel
- ✅ Interface responsive et élégante
- ✅ Gestion des erreurs

## 🔧 Commandes Utiles

### Voir les logs

```bash
# Tous les services
docker compose logs -f

# Un service spécifique
docker compose logs -f backend
docker compose logs -f frontend
docker compose logs -f mysql
```

### Arrêter les services

```bash
# Arrêter les conteneurs (données conservées)
docker compose down

# Arrêter et supprimer les volumes
docker compose down -v
```

### Reconstruire les images

```bash
docker compose build --no-cache
```

### Accéder au shell d'un conteneur

```bash
# Backend PHP
docker compose exec backend bash

# MySQL
docker compose exec mysql bash

# Frontend
docker compose exec frontend sh
```

## 💾 Persistance des Données

Les données MySQL sont stockées dans le dossier `./data/` qui est mappé en tant que volume Docker. Cela garantit la persistance des données même après l'arrêt des conteneurs.

## 🌐 Variables d'Environnement

Les services utilisent les variables d'environnement suivantes:

- `MYSQL_ROOT_PASSWORD`: rootpassword
- `MYSQL_DATABASE`: todo_app
- `MYSQL_USER`: todo_user
- `MYSQL_PASSWORD`: todo_password
- `REACT_APP_API_URL`: http://localhost/api

Pour modifier ces valeurs, éditez le fichier `docker compose.yml`.

## 🐛 Dépannage

### Erreur de connexion à la base de données
Assurez-vous que le service MySQL est en cours d'exécution:
```bash
docker compose ps
docker compose logs mysql
```

### Frontend ne se charge pas
Vérifiez que le backend est accessible:
```bash
curl http://localhost/api/health
```

### Port déjà utilisé
Si un port est déjà en utilisation, modifiez les ports dans `docker compose.yml`.

## 📝 Notes

- L'API utilise CORS pour accepter les requêtes du frontend
- Le code PHP auto-crée la table `todos` au premier démarrage
- Le frontend est servi par Nginx en production
- La BD est initialisée automatiquement avec la table `todos`

## 📄 Licence

Projet créé à titre éducatif.
