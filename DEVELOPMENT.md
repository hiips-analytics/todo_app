# 👨‍💻 Guide de Développement

## Configuration du Développement Local

### 1. Cloner et Configurer

```bash
# Cloner le projet
git clone <repo-url>
cd todo_app

# Configurer Git
git config user.email "votre@email.com"
git config user.name "Votre Nom"

# Créer une branche de développement
git checkout -b feature/ma-fonctionnalite
```

### 2. Démarrer l'Environment

```bash
# Lancer les conteneurs
docker compose up -d

# Vérifier que tout fonctionne
docker compose ps
docker compose logs -f
```

## Structure du Projet

```
todo_app/
├── backend/                 # API PHP
│   ├── src/
│   │   ├── index.php       # Router principal
│   │   ├── Database.php    # Connexion BD
│   │   └── Todo.php        # Logique métier
│   ├── Dockerfile
│   └── php.ini
├── frontend/                # App React
│   ├── public/
│   │   └── index.html
│   ├── src/
│   │   ├── index.js        # Point d'entrée
│   │   ├── App.js          # Composant principal
│   │   ├── index.css       # Styles globaux
│   │   └── App.css
│   ├── nginx.conf
│   ├── Dockerfile
│   └── package.json
├── data/                    # Volume MySQL
│   └── .gitkeep
├── docker compose.yml       # Orchestration
├── README.md                # Documentation
├── INSTALLATION.md          # Guide installation
├── ARCHITECTURE.md          # Architecture technique
├── DEVELOPMENT.md           # Ce fichier
├── .env.example             # Exemple variables
├── .gitignore
├── start.sh                 # Script démarrage
└── stop.sh                  # Script arrêt
```

## Développement Frontend

### Modifier l'Interface

Les fichiers React se trouvent dans `frontend/src/`:

```bash
# Les fichiers s'éditent en temps réel
nano frontend/src/App.js        # Composant principal
nano frontend/src/index.css     # Styles
nano frontend/src/App.js        # Logique
```

### Ajouter une Dépendance

```bash
# Connectez-vous au conteneur frontend
docker compose exec frontend sh

# Installez le package
npm install nom-package

# Vérifiez les dépendances
npm list
```

Puis mettez à jour `package.json` et relancez le build.

### Débugging Frontend

```bash
# Ouvrez DevTools: F12 dans le navigateur
# Console pour voir les erreurs
# Network pour inspecter les requêtes API
# Application pour voir le state React
```

Exemple de debugging:
```javascript
// Dans App.js
useEffect(() => {
  console.log('Todos changées:', todos);
}, [todos]);
```

## Développement Backend

### Modifier l'API

Les fichiers PHP se trouvent dans `backend/src/`:

```bash
# Fichiers de développement
backend/src/index.php       # Router
backend/src/Database.php    # Classe BD
backend/src/Todo.php        # Logique métier
```

### Voir les Logs PHP

```bash
# Temps réel
docker compose logs -f backend

# Erreurs PHP
docker compose exec backend tail -f /var/log/apache2/error.log
```

### Debugger le Backend

Ajoutez du logging:

```php
<?php
// Exemple dans index.php
error_log("DEBUG: Requête reçue - Méthode: " . $_SERVER['REQUEST_METHOD']);
error_log("DEBUG: Data: " . json_encode($data));
?>
```

Puis visualisez:
```bash
docker compose logs backend | grep DEBUG
```

## Développement Database

### Accéder MySQL

```bash
# Terminal MySQL
docker compose exec mysql mysql -u root -prootpassword todo_app

# Requêtes courantes
SHOW TABLES;
DESCRIBE todos;
SELECT * FROM todos;
```

### Créer des Migrations

Créez un fichier `backend/migrations/001_initial.sql`:

```sql
-- Migration initiale
CREATE TABLE IF NOT EXISTS todos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

## Tests

### Test Frontend

```bash
# Dans le conteneur frontend
docker compose exec frontend npm test

# Mode watch
docker compose exec frontend npm test -- --watch
```

### Test Backend

Créez un fichier `backend/tests/TodoTest.php`:

```bash
# Pour tester manuellement
curl -X GET http://localhost/api/todos
curl -X POST http://localhost/api/todos -H "Content-Type: application/json" -d '{"title":"Test"}'
```

### Test de l'API avec Postman

1. Ouvrez Postman
2. Créez une collection "Todo App"
3. Ajoutez les endpoints:

```
GET http://localhost/api/todos
POST http://localhost/api/todos
  Body: {"title":"Ma tâche"}

GET http://localhost/api/todos/1
PUT http://localhost/api/todos/1
  Body: {"completed":true}

DELETE http://localhost/api/todos/1
```

## Workflow Git

### Avant de commencer

```bash
# Récupérer les dernières modifications
git pull origin main

# Créer une branche
git checkout -b feature/nom-fonctionnalite
```

### Faire des commits

```bash
# Voir les modifications
git status
git diff

# Ajouter les fichiers modifiés
git add .

# Commit avec message descriptif
git commit -m "feat: ajouter la fonctionnalité X"

# Messages recommandés:
# feat: ajout de nouvelle fonctionnalité
# fix: correction de bug
# docs: mise à jour documentation
# style: formatage de code
# refactor: refactorisation du code
# test: ajout de tests
```

### Envoyer vos changements

```bash
# Push vers votre branche
git push origin feature/nom-fonctionnalite

# Créer une Pull Request sur GitHub
```

## Conventions de Code

### Frontend (React/JavaScript)

```javascript
// Noms en camelCase
const myVariable = 'value';

// Fonctions avec description
function handleAddTodo(title) {
  // Corps de la fonction
}

// Composants avec majuscule
function MyComponent() {
  return <div>Contenu</div>;
}

// Destructuring recommandé
const { title, description } = todo;
```

### Backend (PHP)

```php
<?php
// Noms de classe en PascalCase
class TodoController {
    // Méthodes en camelCase
    public function handleRequest() {
        // ...
    }
}

// Variables en snake_case ou camelCase
$request_method = $_SERVER['REQUEST_METHOD'];
$todoId = $matches[1];
?>
```

## Linting et Formatage

### Frontend (ESLint + Prettier)

```bash
# Install
docker compose exec frontend npm install --save-dev eslint prettier

# Format
docker compose exec frontend npx prettier --write src/

# Lint
docker compose exec frontend npm run lint
```

### Backend (PHP CodeSniffer)

```bash
# Install dans le conteneur
docker compose exec backend pecl install php_codesniffer

# Vérifier
phpcs backend/src/

# Fixer
phpcbf backend/src/
```

## Performance

### Frontend

- Analyser avec DevTools Lighthouse
- Vérifier les Core Web Vitals
- Minimiser les re-renders React

### Backend

- Analyser les queries MySQL
- Utiliser l'APCu pour le cache
- Monitorer la mémoire PHP

### Database

```bash
# Voir les slow queries
docker compose exec mysql mysql -u root -prootpassword -e "SHOW PROCESSLIST;"

# Indexes
ALTER TABLE todos ADD INDEX idx_completed (completed);
```

## Déploiement (Production)

### Avant de déployer

```bash
# Vérifier tous les tests passent
docker compose exec frontend npm test
docker compose exec backend phpunit

# Vérifier le linting
docker compose exec frontend npm run lint

# Vérifier la build
docker compose build --no-cache
```

### Variables d'Environment en Production

Créer un `.env` à partir de `.env.example`:

```bash
cp .env.example .env

# Éditer avec les vrais credentials
nano .env
```

### Build et Push Docker

```bash
# Tag l'image
docker tag todo_app_backend:latest registre.com/todo_app_backend:1.0.0

# Push
docker push registre.com/todo_app_backend:1.0.0
```

## Troubleshooting

### Erreur: "Cannot connect to Docker daemon"

```bash
# Vérifier que Docker est lancé
docker ps

# Ou redémarrer Docker
sudo systemctl restart docker
```

### Frontend ne se compile pas

```bash
# Nettoyer et relancer
docker compose down -v
docker compose up --build frontend
```

### Erreur MySQL "Connection refused"

```bash
# Vérifier les logs
docker compose logs mysql

# Redémarrer
docker compose restart mysql

# Vérifier la santé
docker compose exec mysql mysqladmin ping
```

### Port déjà utilisé

```bash
# Identifier le processus
lsof -i :3000

# Arrêter le processus
kill -9 <PID>

# Ou modifier les ports dans docker compose.yml
```

## Ressources Utiles

- [Documentation React](https://react.dev)
- [Documentation PHP](https://www.php.net/docs.php)
- [Documentation MySQL](https://dev.mysql.com/doc/)
- [Documentation Docker](https://docs.docker.com/)
- [MDN Web Docs](https://developer.mozilla.org/)

## Contact et Support

Pour les questions sur le développement:
1. Consultez ce guide
2. Vérifiez les logs
3. Consultez la documentation technique
4. Ouvrez une issue sur GitHub

---

**Happy coding! 🎉**
