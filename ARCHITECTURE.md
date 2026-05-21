# 🏗️ Architecture et Documentation Technique

## Vue d'ensemble de l'Architecture

```
┌─────────────────────────────────────────────────────────┐
│                    Navigateur (Client)                   │
│              http://localhost:3000                      │
└────────────────────────────┬────────────────────────────┘
                             │
                    React JS (Frontend)
                     Nginx (reverse proxy)
                             │
┌────────────────────────────┴────────────────────────────┐
│                    Docker Network                       │
│                  (todo_network bridge)                 │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  ┌──────────────────┐  ┌──────────────────────────┐    │
│  │   Frontend       │  │   Backend API            │    │
│  │   Container      │  │   Container              │    │
│  │   (Nginx)        │  │   (PHP Apache)           │    │
│  │ :3000            │  │   :80                    │    │
│  └──────────┬───────┘  └─────────────┬────────────┘    │
│             │                        │                  │
│             └────────────┬───────────┘                  │
│                          │                              │
│                    REST API Calls                       │
│                   (http://localhost)                    │
│                          │                              │
│             ┌────────────▼──────────────┐               │
│             │   MySQL Container        │               │
│             │   (MySQL 8.0)            │               │
│             │   :3306                  │               │
│             │   Database: todo_app     │               │
│             │   Table: todos           │               │
│             └──────────────────────────┘               │
│                          │                              │
│             ┌────────────▼──────────────┐               │
│             │   Volume: ./data         │               │
│             │   (Persistance MySQL)    │               │
│             └──────────────────────────┘               │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

## Composants Détaillés

### 1. Frontend (React + Nginx)

**Localisation**: `/frontend`

**Fichiers importants**:
- `src/App.js` - Composant principal React
- `src/index.js` - Point d'entrée React
- `public/index.html` - HTML de base
- `nginx.conf` - Configuration Nginx
- `package.json` - Dépendances npm

**Fonctionnalités**:
- Interface utilisateur réactive
- Communication avec l'API via Axios
- Gestion de l'état avec React Hooks (useState, useEffect)
- Style CSS moderne et responsive

**Flux utilisateur**:
```
1. Utilisateur accède http://localhost:3000
2. Nginx sert le fichier index.html
3. React charge (src/index.js → App.js)
4. useEffect() récupère les todos via /api/todos
5. Affichage de la liste des todos
6. Utilisateur interagit (ajouter, modifier, supprimer)
7. Requêtes axios vers l'API backend
8. Mise à jour de l'interface
```

### 2. Backend (PHP + Apache)

**Localisation**: `/backend`

**Fichiers importants**:
- `src/index.php` - Router et contrôleur principal
- `src/Database.php` - Classe de connexion PDO
- `src/Todo.php` - Classe métier pour les todos
- `Dockerfile` - Configuration conteneur PHP
- `php.ini` - Configuration PHP

**Architecture**:
```
index.php (Router)
├── Parse la requête (URL + Méthode)
├── Route vers les handlers
└── Retourne JSON

Todo.php (Métier)
├── getAll() → SELECT * FROM todos
├── getById(id) → SELECT * FROM todos WHERE id
├── create(title) → INSERT INTO todos
├── update(id, data) → UPDATE todos SET ...
└── delete(id) → DELETE FROM todos WHERE id

Database.php (Connexion)
├── Connexion PDO à MySQL
├── Initialisation de la table todos
└── Gestion des erreurs
```

**Routes API**:

| Méthode | URL | Fonction |
|---------|-----|----------|
| GET | /api/todos | Récupère toutes les tâches |
| POST | /api/todos | Crée une nouvelle tâche |
| GET | /api/todos/{id} | Récupère une tâche |
| PUT | /api/todos/{id} | Met à jour une tâche |
| DELETE | /api/todos/{id} | Supprime une tâche |
| GET | /api/health | Vérification santé |

### 3. Base de Données (MySQL)

**Localisation**: Service `mysql` dans docker compose

**Structure de la table `todos`**:

```sql
CREATE TABLE todos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

**Opérations de base**:

```sql
-- Insérer une tâche
INSERT INTO todos (title, description) 
VALUES ('Ma première tâche', 'Description');

-- Récupérer toutes les tâches
SELECT * FROM todos ORDER BY created_at DESC;

-- Marquer comme complétée
UPDATE todos SET completed = 1 WHERE id = 1;

-- Supprimer une tâche
DELETE FROM todos WHERE id = 1;
```

## Flux de Communication

### Création d'une nouvelle tâche:

```
1. Utilisateur saisit "Ma tâche" et clique "Ajouter"
   ↓
2. Frontend: App.js → addTodo()
   ↓
3. Frontend: axios.post('http://localhost/api/todos', {title: 'Ma tâche'})
   ↓
4. Backend: index.php reçoit la requête POST
   ↓
5. Backend: Todo::create('Ma tâche') 
   ↓
6. Backend: INSERT INTO todos (title) VALUES ('Ma tâche')
   ↓
7. MySQL: Crée un nouvel enregistrement
   ↓
8. Backend: Retourne l'objet créé en JSON
   ↓
9. Frontend: Reçoit la réponse et ajoute à l'état
   ↓
10. Interface: Affiche la nouvelle tâche
```

### Marquage d'une tâche comme complétée:

```
1. Utilisateur clique sur la checkbox
   ↓
2. Frontend: toggleTodo(id, completed)
   ↓
3. Frontend: axios.put('http://localhost/api/todos/1', {completed: true})
   ↓
4. Backend: index.php reçoit la requête PUT
   ↓
5. Backend: Todo::update(1, {completed: true})
   ↓
6. Backend: UPDATE todos SET completed = 1 WHERE id = 1
   ↓
7. MySQL: Met à jour l'enregistrement
   ↓
8. Backend: Retourne l'objet mis à jour
   ↓
9. Frontend: Met à jour l'état
   ↓
10. Interface: Affiche la tâche barrée
```

## Technologies Utilisées

### Frontend
- **React** 18.2.0 - Bibliothèque UI
- **Axios** - Client HTTP
- **Nginx** - Serveur web (production)
- **Node.js** - Runtime JavaScript (build)

### Backend
- **PHP** 8.2 - Langage serveur
- **Apache** - Serveur HTTP
- **PDO** - Abstraction de base de données
- **CORS** - Autorisation requêtes cross-origin

### Database
- **MySQL** 8.0 - SGBDR
- **Docker Volumes** - Persistance des données

### DevOps
- **Docker** - Conteneurisation
- **Docker Compose** - Orchestration
- **Nginx** - Reverse proxy (frontend)

## Cycle de Développement

### Build et Démarrage

1. **Construction des images**:
```bash
docker compose build
```

2. **Démarrage des conteneurs**:
```bash
docker compose up -d
```

3. **Vérification du statut**:
```bash
docker compose ps
```

### Développement

**Frontend** (hot reload):
```bash
# Éditer les fichiers React
# Les changements apparaissent automatiquement en F5
```

**Backend** (volume monté):
```bash
# Éditer backend/src/*.php
# Les changements sont appliqués immédiatement
```

**Database**:
```bash
# Les modifications persisten automatiquement
```

### Debugging

**Frontend (Navigateur)**:
- Ouvrir DevTools (F12)
- Console pour les erreurs JavaScript
- Network pour voir les requêtes API
- Application pour voir le state React

**Backend**:
```bash
docker compose logs -f backend
```

**Database**:
```bash
docker compose exec mysql mysql -u root -prootpassword todo_app
```

## Considérations de Performance

### Frontend
- Images React pré-compilées
- Nginx pour servir les assets statiques
- Cache navigateur pour les assets

### Backend
- Connexion PDO persistante (dans la requête)
- Requêtes SQL optimisées
- CORS headers pour éviter les pré-requêtes inutiles

### Database
- Index sur la clé primaire
- Requêtes paramétrées (prévention SQL Injection)
- Logs dans les timestamps

## Sécurité

### Frontend
- Validation côté client
- HTTPS recommandé en production
- CSP (Content Security Policy) à configurer

### Backend
- Requêtes paramétrées (PDO prepared statements)
- CORS contrôlé
- Gestion des erreurs appropriée
- Validation des entrées

### Database
- Mot de passe MySQL à changer en production
- Pas d'exposition du port MySQL en production
- Backups réguliers

## Extension Possible

### Fonctionnalités futures:
1. **Authentification**: Ajouter login/register
2. **Catégories**: Grouper les todos par catégorie
3. **Priorités**: Ajouter niveaux de priorité
4. **Dates limites**: Ajouter des due dates
5. **Filtrage**: Filtrer par statut, date, etc.
6. **Tags**: Ajouter des tags/labels
7. **Partage**: Partager des todos
8. **Notifications**: Rappels pour les tâches

### Améliorations techniques:
1. **Tests unitaires**: Jest, PHPUnit
2. **CI/CD**: GitHub Actions, GitLab CI
3. **Monitoring**: Prometheus, Grafana
4. **Logging**: ELK stack
5. **Rate limiting**: Limiter les requêtes
6. **Caching**: Redis pour le cache

---

**Architecture modulaire et extensible** 🚀
