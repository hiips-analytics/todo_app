<?php
class Todo {
    private $pdo;
    private $table = 'todos';

    public function __construct(Database $db) {
        $this->pdo = $db->getConnection();
    }

    public function getAll() {
        $stmt = $this->pdo->query("SELECT * FROM {$this->table} ORDER BY created_at DESC");
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    public function getById($id) {
        $stmt = $this->pdo->prepare("SELECT * FROM {$this->table} WHERE id = ?");
        $stmt->execute([$id]);
        $result = $stmt->fetch(PDO::FETCH_ASSOC);
        
        if (!$result) {
            return ['error' => 'Todo not found'];
        }
        
        return $result;
    }

    public function create($title, $description = null) {
        $stmt = $this->pdo->prepare("INSERT INTO {$this->table} (title, description) VALUES (?, ?)");
        $stmt->execute([$title, $description]);
        
        $id = $this->pdo->lastInsertId();
        return $this->getById($id);
    }

    public function update($id, $data) {
        $updates = [];
        $values = [];

        if (isset($data['title'])) {
            $updates[] = "title = ?";
            $values[] = $data['title'];
        }

        if (isset($data['description'])) {
            $updates[] = "description = ?";
            $values[] = $data['description'];
        }

        if (isset($data['completed'])) {
            $updates[] = "completed = ?";
            $values[] = (bool)$data['completed'] ? 1 : 0;
        }

        if (empty($updates)) {
            return ['error' => 'No fields to update'];
        }

        $values[] = $id;
        $sql = "UPDATE {$this->table} SET " . implode(", ", $updates) . " WHERE id = ?";
        
        $stmt = $this->pdo->prepare($sql);
        $stmt->execute($values);

        return $this->getById($id);
    }

    public function delete($id) {
        $stmt = $this->pdo->prepare("DELETE FROM {$this->table} WHERE id = ?");
        $stmt->execute([$id]);
        
        return ['success' => true, 'message' => 'Todo deleted'];
    }
}
?>
