<?php
require_once __DIR__ . '/bootstrap.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    json_error('POST required', 405);
}

$body = read_json_body();
$email = trim($body['email'] ?? '');
$password = $body['password'] ?? '';

if ($email === '' || $password === '') {
    json_error('Email and password required');
}

try {
    $db = get_db();
    $stmt = $db->prepare('SELECT id, name, email, password, role, department, student_id, phone, status FROM users WHERE email = ? LIMIT 1');
    $stmt->bind_param('s', $email);
    $stmt->execute();
    $row = $stmt->get_result()->fetch_assoc();

    if (!$row || $row['password'] !== $password) {
        json_error('Invalid email or password', 401);
    }
    if ($row['status'] === 'Suspended') {
        json_error('Account suspended', 403);
    }

    unset($row['password']);
    $row['id'] = (string) $row['id'];
    json_response(['success' => true, 'user' => $row]);
} catch (Throwable $e) {
    json_error($e->getMessage(), 500);
}
