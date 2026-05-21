# 📡 Exemples d'Utilisation de l'API

Guide complet pour tester et utiliser l'API Todo.

## Base URL

```
http://localhost/api
```

## 1️⃣ Vérifier la Santé du Serveur

### Requête

```bash
curl http://localhost/api/health
```

### Réponse (200 OK)

```json
{
  "status": "ok"
}
```

## 2️⃣ Récupérer Toutes les Tâches

### Requête

```bash
curl http://localhost/api/todos
```

### Réponse (200 OK)

```json
[
  {
    "id": 1,
    "title": "Ma première tâche",
    "description": "Description optionnelle",
    "completed": false,
    "created_at": "2024-05-06 10:30:00",
    "updated_at": "2024-05-06 10:30:00"
  },
  {
    "id": 2,
    "title": "Deuxième tâche",
    "description": null,
    "completed": true,
    "created_at": "2024-05-06 10:35:00",
    "updated_at": "2024-05-06 10:40:00"
  }
]
```

### Réponse vide (200 OK)

```json
[]
```

## 3️⃣ Créer une Nouvelle Tâche

### Requête

```bash
curl -X POST http://localhost/api/todos \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Ma nouvelle tâche",
    "description": "Description optionnelle"
  }'
```

### Réponse (201 Created)

```json
{
  "id": 3,
  "title": "Ma nouvelle tâche",
  "description": "Description optionnelle",
  "completed": false,
  "created_at": "2024-05-06 11:00:00",
  "updated_at": "2024-05-06 11:00:00"
}
```

### Réponse d'erreur (400 Bad Request)

```json
{
  "error": "Title is required"
}
```

### Exemples supplémentaires

**Avec titre seulement:**
```bash
curl -X POST http://localhost/api/todos \
  -H "Content-Type: application/json" \
  -d '{"title":"Tâche simple"}'
```

**Avec description longue:**
```bash
curl -X POST http://localhost/api/todos \
  -H "Content-Type: application/json" \
  -d '{
    "title":"Projet important",
    "description":"Cette tâche nécessite:\n- Recherche\n- Analyse\n- Implémentation"
  }'
```

## 4️⃣ Récupérer une Tâche Spécifique

### Requête

```bash
curl http://localhost/api/todos/1
```

### Réponse (200 OK)

```json
{
  "id": 1,
  "title": "Ma première tâche",
  "description": "Description",
  "completed": false,
  "created_at": "2024-05-06 10:30:00",
  "updated_at": "2024-05-06 10:30:00"
}
```

### Réponse d'erreur - Tâche non trouvée (404 Not Found)

```json
{
  "error": "Todo not found"
}
```

## 5️⃣ Mettre à Jour une Tâche

### Mettre à jour le titre

```bash
curl -X PUT http://localhost/api/todos/1 \
  -H "Content-Type: application/json" \
  -d '{"title":"Titre modifié"}'
```

### Mettre à jour la description

```bash
curl -X PUT http://localhost/api/todos/1 \
  -H "Content-Type: application/json" \
  -d '{"description":"Nouvelle description"}'
```

### Marquer comme complétée

```bash
curl -X PUT http://localhost/api/todos/1 \
  -H "Content-Type: application/json" \
  -d '{"completed":true}'
```

### Mettre à jour plusieurs champs

```bash
curl -X PUT http://localhost/api/todos/1 \
  -H "Content-Type: application/json" \
  -d '{
    "title":"Titre modifié",
    "description":"Description modifiée",
    "completed":false
  }'
```

### Réponse (200 OK)

```json
{
  "id": 1,
  "title": "Titre modifié",
  "description": "Description modifiée",
  "completed": false,
  "created_at": "2024-05-06 10:30:00",
  "updated_at": "2024-05-06 11:05:00"
}
```

## 6️⃣ Supprimer une Tâche

### Requête

```bash
curl -X DELETE http://localhost/api/todos/1
```

### Réponse (200 OK)

```json
{
  "success": true,
  "message": "Todo deleted"
}
```

## 📝 Exemples avec JavaScript (Fetch API)

### Récupérer les tâches

```javascript
const API_URL = 'http://localhost/api';

// GET - Récupérer toutes les tâches
fetch(`${API_URL}/todos`)
  .then(response => response.json())
  .then(data => console.log('Todos:', data))
  .catch(error => console.error('Erreur:', error));
```

### Créer une tâche

```javascript
// POST - Créer une tâche
fetch(`${API_URL}/todos`, {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
  },
  body: JSON.stringify({
    title: 'Ma tâche',
    description: 'Description'
  })
})
.then(response => response.json())
.then(data => console.log('Nouvelle tâche:', data))
.catch(error => console.error('Erreur:', error));
```

### Mettre à jour une tâche

```javascript
// PUT - Mettre à jour une tâche
fetch(`${API_URL}/todos/1`, {
  method: 'PUT',
  headers: {
    'Content-Type': 'application/json',
  },
  body: JSON.stringify({
    title: 'Titre modifié',
    completed: true
  })
})
.then(response => response.json())
.then(data => console.log('Tâche modifiée:', data))
.catch(error => console.error('Erreur:', error));
```

### Supprimer une tâche

```javascript
// DELETE - Supprimer une tâche
fetch(`${API_URL}/todos/1`, {
  method: 'DELETE'
})
.then(response => response.json())
.then(data => console.log('Résultat:', data))
.catch(error => console.error('Erreur:', error));
```

## 📝 Exemples avec React (Axios)

L'application utilise déjà Axios. Voici les exemples de code:

### Hook personnalisé pour l'API

```javascript
import { useState, useEffect } from 'react';
import axios from 'axios';

function useTodos() {
  const [todos, setTodos] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  const API_URL = 'http://localhost/api';

  // Récupérer les tâches
  const fetchTodos = async () => {
    try {
      const response = await axios.get(`${API_URL}/todos`);
      setTodos(response.data);
    } catch (err) {
      setError(err.message);
    } finally {
      setLoading(false);
    }
  };

  // Créer une tâche
  const addTodo = async (title, description = '') => {
    try {
      const response = await axios.post(`${API_URL}/todos`, {
        title,
        description
      });
      setTodos([response.data, ...todos]);
      return response.data;
    } catch (err) {
      setError(err.message);
      throw err;
    }
  };

  // Mettre à jour une tâche
  const updateTodo = async (id, updates) => {
    try {
      const response = await axios.put(`${API_URL}/todos/${id}`, updates);
      setTodos(todos.map(t => t.id === id ? response.data : t));
      return response.data;
    } catch (err) {
      setError(err.message);
      throw err;
    }
  };

  // Supprimer une tâche
  const deleteTodo = async (id) => {
    try {
      await axios.delete(`${API_URL}/todos/${id}`);
      setTodos(todos.filter(t => t.id !== id));
    } catch (err) {
      setError(err.message);
      throw err;
    }
  };

  useEffect(() => {
    fetchTodos();
  }, []);

  return { todos, loading, error, addTodo, updateTodo, deleteTodo };
}

export default useTodos;
```

## 🧪 Test avec Postman

### Importer la collection

1. Créez une nouvelle collection "Todo API"
2. Ajoutez ces endpoints:

| Nom | Méthode | URL | Body |
|-----|---------|-----|------|
| Health | GET | http://localhost/api/health | - |
| Get All Todos | GET | http://localhost/api/todos | - |
| Create Todo | POST | http://localhost/api/todos | {"title":"...","description":"..."} |
| Get Todo | GET | http://localhost/api/todos/{{todo_id}} | - |
| Update Todo | PUT | http://localhost/api/todos/{{todo_id}} | {"title":"...","completed":true} |
| Delete Todo | DELETE | http://localhost/api/todos/{{todo_id}} | - |

### Variables Postman

```json
{
  "api_url": "http://localhost/api",
  "todo_id": "1"
}
```

## 🐚 Test avec cURL (Bash)

### Script de test complet

```bash
#!/bin/bash

API="http://localhost/api"

echo "=== Test de l'API Todo ==="

# 1. Vérifier la santé
echo -e "\n1. Vérifier la santé du serveur"
curl -s $API/health | jq .

# 2. Récupérer les tâches (initiales)
echo -e "\n2. Récupérer les tâches"
curl -s $API/todos | jq .

# 3. Créer une tâche
echo -e "\n3. Créer une tâche"
RESPONSE=$(curl -s -X POST $API/todos \
  -H "Content-Type: application/json" \
  -d '{"title":"Tâche de test","description":"Ceci est un test"}')
echo $RESPONSE | jq .
TODO_ID=$(echo $RESPONSE | jq -r '.id')

# 4. Récupérer la tâche créée
echo -e "\n4. Récupérer la tâche créée"
curl -s $API/todos/$TODO_ID | jq .

# 5. Mettre à jour la tâche
echo -e "\n5. Mettre à jour la tâche"
curl -s -X PUT $API/todos/$TODO_ID \
  -H "Content-Type: application/json" \
  -d '{"title":"Tâche modifiée","completed":true}' | jq .

# 6. Récupérer toutes les tâches
echo -e "\n6. Récupérer toutes les tâches"
curl -s $API/todos | jq .

# 7. Supprimer la tâche
echo -e "\n7. Supprimer la tâche"
curl -s -X DELETE $API/todos/$TODO_ID | jq .

# 8. Vérifier que la tâche est supprimée
echo -e "\n8. Vérifier que la tâche est supprimée"
curl -s $API/todos | jq .

echo -e "\n=== Test terminé ==="
```

Exécutez:
```bash
bash test_api.sh
```

## 📊 Scénarios de Test

### Scénario 1: Flux complet

```bash
# 1. Créer 3 tâches
curl -X POST http://localhost/api/todos -H "Content-Type: application/json" -d '{"title":"Tâche 1"}'
curl -X POST http://localhost/api/todos -H "Content-Type: application/json" -d '{"title":"Tâche 2"}'
curl -X POST http://localhost/api/todos -H "Content-Type: application/json" -d '{"title":"Tâche 3"}'

# 2. Récupérer la liste
curl http://localhost/api/todos

# 3. Marquer la 1ère comme complétée
curl -X PUT http://localhost/api/todos/1 -H "Content-Type: application/json" -d '{"completed":true}'

# 4. Supprimer la 3ème
curl -X DELETE http://localhost/api/todos/3

# 5. Vérifier le résultat final
curl http://localhost/api/todos
```

### Scénario 2: Gestion d'erreurs

```bash
# Tâche inexistante
curl http://localhost/api/todos/99999

# Sans title (erreur)
curl -X POST http://localhost/api/todos -H "Content-Type: application/json" -d '{}'

# JSON invalide
curl -X POST http://localhost/api/todos -H "Content-Type: application/json" -d '{invalid}'

# Route inexistante
curl http://localhost/api/invalid-route
```

## ✅ Codes de Réponse HTTP

| Code | Signification | Exemple |
|------|---------------|---------|
| 200 | OK | GET, PUT, DELETE réussis |
| 201 | Created | POST réussi |
| 400 | Bad Request | Titre manquant |
| 404 | Not Found | Tâche inexistante |
| 500 | Server Error | Erreur serveur |

---

**Prêt à tester? 🚀**
