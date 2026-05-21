import React, { useState, useEffect } from 'react';
import axios from 'axios';
import './App.css';

const API_BASE_URL = process.env.REACT_APP_API_URL || 'http://localhost/api';

function App() {
  const [todos, setTodos] = useState([]);
  const [newTodo, setNewTodo] = useState('');
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  // Charger les todos au démarrage
  useEffect(() => {
    fetchTodos();
  }, []);

  const fetchTodos = async () => {
    try {
      setLoading(true);
      setError(null);
      const response = await axios.get(`${API_BASE_URL}/todos`);
      setTodos(response.data);
    } catch (err) {
      console.error('Erreur lors du chargement des todos:', err);
      setError('Impossible de charger les todos. Assurez-vous que le serveur est actif.');
    } finally {
      setLoading(false);
    }
  };

  const addTodo = async (e) => {
    e.preventDefault();
    if (!newTodo.trim()) return;

    try {
      const response = await axios.post(`${API_BASE_URL}/todos`, {
        title: newTodo,
        description: ''
      });
      setTodos([response.data, ...todos]);
      setNewTodo('');
    } catch (err) {
      console.error('Erreur lors de l\'ajout:', err);
      setError('Impossible d\'ajouter la todo');
    }
  };

  const toggleTodo = async (id, completed) => {
    try {
      const response = await axios.put(`${API_BASE_URL}/todos/${id}`, {
        completed: !completed
      });
      setTodos(todos.map(todo => todo.id === id ? response.data : todo));
    } catch (err) {
      console.error('Erreur lors de la mise à jour:', err);
      setError('Impossible de mettre à jour la todo');
    }
  };

  const deleteTodo = async (id) => {
    try {
      await axios.delete(`${API_BASE_URL}/todos/${id}`);
      setTodos(todos.filter(todo => todo.id !== id));
    } catch (err) {
      console.error('Erreur lors de la suppression:', err);
      setError('Impossible de supprimer la todo');
    }
  };

  if (loading) {
    return <div className="container"><p className="loading">Chargement...</p></div>;
  }

  return (
    <div className="container">
      <h1>📝 Todo App</h1>
      
      {error && <p className="error">⚠️ {error}</p>}
      
      <form onSubmit={addTodo} className="input-container">
        <input
          type="text"
          placeholder="Ajouter une nouvelle tâche..."
          value={newTodo}
          onChange={(e) => setNewTodo(e.target.value)}
        />
        <button type="submit">Ajouter</button>
      </form>

      {todos.length === 0 ? (
        <p className="empty-state">Aucune tâche pour le moment. Ajoutez-en une!</p>
      ) : (
        <ul className="todos-list">
          {todos.map((todo) => (
            <li key={todo.id} className={`todo-item ${todo.completed ? 'completed' : ''}`}>
              <input
                type="checkbox"
                className="checkbox"
                checked={todo.completed || false}
                onChange={() => toggleTodo(todo.id, todo.completed)}
              />
              <div className="todo-content">
                <div className="todo-text">{todo.title}</div>
                {todo.description && <div className="todo-description">{todo.description}</div>}
              </div>
              <button className="delete-btn" onClick={() => deleteTodo(todo.id)}>
                Supprimer
              </button>
            </li>
          ))}
        </ul>
      )}
    </div>
  );
}

export default App;
