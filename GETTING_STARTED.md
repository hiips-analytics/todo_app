# 🎯 Bienvenue dans la Todo App!

Merci de vous intéresser à ce projet! 👋

Voici un guide pour bien démarrer:

## 🚀 Démarrage en 3 Étapes

### 1️⃣ Vérifier les Prérequis

```bash
# Vous devez avoir Docker et Docker Compose installés
docker --version
docker compose --version
```

**Pas installé?** → Consultez [INSTALLATION.md](INSTALLATION.md)

### 2️⃣ Lancer l'Application

```bash
# Option 1: Avec make (recommandé)
make up

# Option 2: Avec docker compose directement
docker compose up -d

# Option 3: Avec le script shell
./start.sh

# Option 4: Avec Python
python setup.py start
```

### 3️⃣ Accéder à l'Application

Ouvrez votre navigateur:
- **Frontend**: http://localhost:3000
- **API**: http://localhost/api

## 📚 Documentation

| Document | Description |
|----------|-------------|
| [README.md](README.md) | Vue d'ensemble du projet |
| [INSTALLATION.md](INSTALLATION.md) | Guide d'installation détaillé |
| [DEVELOPMENT.md](DEVELOPMENT.md) | Guide pour développeurs |
| [ARCHITECTURE.md](ARCHITECTURE.md) | Architecture technique |
| [API_EXAMPLES.md](API_EXAMPLES.md) | Exemples d'utilisation de l'API |

## 🛠️ Commandes Utiles

### Avec Make (Linux/macOS)

```bash
make up              # Démarrer
make down            # Arrêter
make logs            # Voir les logs
make logs-backend    # Logs backend
make shell-backend   # Shell PHP
make db-access       # Accès MySQL
make clean-all       # Nettoyer tout
```

**Plus de commandes?** → `make help`

### Avec Docker Compose

```bash
docker compose up -d              # Démarrer
docker compose down               # Arrêter
docker compose logs -f            # Logs
docker compose ps                 # État
docker compose exec backend bash  # Shell backend
```

### Avec Python

```bash
python setup.py check      # Vérifier les prérequis
python setup.py start      # Démarrer
python setup.py stop       # Arrêter
python setup.py logs       # Logs
```

## 📁 Structure du Projet

```
todo_app/
├── backend/              # API PHP
│   ├── src/
│   │   ├── index.php    # Router API
│   │   ├── Database.php # Classe BD
│   │   └── Todo.php     # Logique métier
│   └── Dockerfile
├── frontend/             # Interface React
│   ├── src/
│   │   ├── App.js       # Composant principal
│   │   └── ...
│   └── Dockerfile
├── data/                 # Volume MySQL
├── docker compose.yml    # Orchestration
└── Documentation
    ├── README.md        # Vue d'ensemble
    ├── INSTALLATION.md  # Installation
    ├── DEVELOPMENT.md   # Développement
    ├── ARCHITECTURE.md  # Architecture
    └── API_EXAMPLES.md  # Exemples API
```

## 🎯 Cas d'Utilisation

### Je veux juste l'utiliser

1. Lancez: `make up`
2. Allez sur: http://localhost:3000
3. Commencez à créer des tâches!

### Je veux développer une nouvelle fonctionnalité

1. Lisez [DEVELOPMENT.md](DEVELOPMENT.md)
2. Créez une branche: `git checkout -b feature/ma-fonctionnalite`
3. Modifiez les fichiers (frontend/src/ ou backend/src/)
4. Testez vos changements
5. Créez une Pull Request

### Je veux déployer en production

1. Consultez [INSTALLATION.md](INSTALLATION.md#-sécurité-en-production)
2. Modifiez les variables d'environnement
3. Configurez les ports et domaines
4. Lancez sur votre serveur

### Je veux comprendre l'architecture

Lisez [ARCHITECTURE.md](ARCHITECTURE.md) pour:
- Diagramme d'architecture
- Flux de communication
- Technologies utilisées
- Possibilités d'extension

## 🧪 Tester l'API

### Avec cURL

```bash
# Santé du serveur
curl http://localhost/api/health

# Récupérer les tâches
curl http://localhost/api/todos

# Créer une tâche
curl -X POST http://localhost/api/todos \
  -H "Content-Type: application/json" \
  -d '{"title":"Ma tâche"}'
```

**Plus d'exemples?** → [API_EXAMPLES.md](API_EXAMPLES.md)

### Avec Postman

1. Créez une nouvelle collection
2. Importez les endpoints
3. Testez l'API

## ⚠️ Dépannage

### L'application ne démarre pas

```bash
# 1. Vérifiez Docker
docker ps

# 2. Vérifiez les logs
docker compose logs

# 3. Nettoyez et redémarrez
docker compose down -v
docker compose up -d
```

### Port déjà utilisé

```bash
# Trouvez le processus
lsof -i :3000

# Tuez-le
kill -9 <PID>

# Ou modifiez les ports dans docker compose.yml
```

### Erreur de connexion à la BD

```bash
# Vérifiez que MySQL a démarré
docker compose logs mysql

# Redémarrez MySQL
docker compose restart mysql
```

**Toujours des problèmes?** → Consultez [INSTALLATION.md](INSTALLATION.md#-dépannage)

## 💡 Prochaines Étapes

1. ✅ **Démarrer l'app**: `make up`
2. 📝 **Créer des tâches**: http://localhost:3000
3. 📚 **Lire la doc**: Consultez les fichiers ci-dessus
4. 👨‍💻 **Développer**: Modifiez le code et testez
5. 🚀 **Déployer**: En production (si nécessaire)

## 📞 Support et Questions

Si vous avez des questions:

1. **Consultez d'abord la documentation** - La réponse y est probablement
2. **Vérifiez les logs** - `make logs`
3. **Testez l'API** - [API_EXAMPLES.md](API_EXAMPLES.md)
4. **Redémarrez l'app** - `make restart`

## 🎓 Pour Apprendre

- [Documentation React](https://react.dev)
- [Documentation PHP](https://www.php.net/docs.php)
- [Documentation MySQL](https://dev.mysql.com/doc/)
- [Documentation Docker](https://docs.docker.com/)
- [Documentation Compose](https://docs.docker.com/compose/)

## 📋 Checklist Rapide

- [ ] Docker installé ✓
- [ ] Docker Compose installé ✓
- [ ] Application démarrée ✓
- [ ] Frontend accessible (http://localhost:3000) ✓
- [ ] API accessible (http://localhost/api/health) ✓
- [ ] Pouvez créer une tâche ✓
- [ ] Pouvez modifier une tâche ✓
- [ ] Pouvez supprimer une tâche ✓

## 🎉 Bravo!

Vous êtes prêt à utiliser la Todo App! Bonne chance! 🚀

---

**Questions fréquentes?** Consultez [INSTALLATION.md](INSTALLATION.md#-dépannage)

**Besoin de plus d'infos?** Lisez [README.md](README.md)

**Prêt à coder?** Consultez [DEVELOPMENT.md](DEVELOPMENT.md)
