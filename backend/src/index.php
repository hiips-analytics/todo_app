<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization");
header("Content-Type: application/json");

// Gérer les requêtes OPTIONS
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

require_once __DIR__ . '/Database.php';
require_once __DIR__ . '/Todo.php';

$db = new Database();
$todo = new Todo($db);

// Parser l'URL
$request_uri = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
$request_method = $_SERVER['REQUEST_METHOD'];

// Router les requêtes
if (preg_match('/^\/api\/todos\/?$/', $request_uri)) {
    if ($request_method === 'GET') {
        echo json_encode($todo->getAll());
    } elseif ($request_method === 'POST') {
        $data = json_decode(file_get_contents('php://input'), true);
        if (isset($data['title'])) {
            echo json_encode($todo->create($data['title']));
        } else {
            http_response_code(400);
            echo json_encode(['error' => 'Title is required']);
        }
    }
} elseif (preg_match('/^\/api\/todos\/(\d+)\/?$/', $request_uri, $matches)) {
    $id = $matches[1];
    if ($request_method === 'GET') {
        echo json_encode($todo->getById($id));
    } elseif ($request_method === 'PUT') {
        $data = json_decode(file_get_contents('php://input'), true);
        echo json_encode($todo->update($id, $data));
    } elseif ($request_method === 'DELETE') {
        echo json_encode($todo->delete($id));
    }
} elseif ($request_uri === '/api/health') {
    echo json_encode(['status' => 'ok']);
} else {
    http_response_code(404);
    echo json_encode(['error' => 'Route not found']);
}
?>
