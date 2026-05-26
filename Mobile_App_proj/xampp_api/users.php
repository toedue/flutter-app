<?php
require_once __DIR__ . '/bootstrap.php';

$method = $_SERVER['REQUEST_METHOD'];
$db = get_db();

if ($method === 'GET') {
    $rows = $db->query(
        'SELECT id, name, email, role, status, department, student_id, phone FROM users ORDER BY role, name'
    )->fetch_all(MYSQLI_ASSOC);
    foreach ($rows as &$r) {
        $r['id'] = (string) $r['id'];
        $r['role_label'] = ucfirst($r['role']);
        if ($r['student_id'] === null) {
            unset($r['student_id']);
        }
        if ($r['phone'] === null) {
            unset($r['phone']);
        }
    }
    json_response(['success' => true, 'data' => $rows]);
}

$body = read_json_body();

if ($method === 'POST') {
    $name = trim($body['name'] ?? '');
    $email = trim(strtolower($body['email'] ?? ''));
    $password = trim($body['password'] ?? 'astu123');
    $role = strtolower(trim($body['role'] ?? 'student'));
    $department = trim($body['department'] ?? '');
    $studentId = trim($body['student_id'] ?? '');
    $phone = trim($body['phone'] ?? '');
    $status = trim($body['status'] ?? 'Active');

    if ($name === '' || $email === '' || $department === '') {
        json_error('Name, email, and department are required');
    }
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        json_error('Invalid email address');
    }
    if (!in_array($role, ['student', 'instructor', 'admin'], true)) {
        json_error('Invalid role');
    }
    if ($role === 'student' && $studentId === '') {
        json_error('Student ID is required for students');
    }
    if ($password === '') {
        json_error('Password is required');
    }

    $check = $db->prepare('SELECT id FROM users WHERE email = ? LIMIT 1');
    $check->bind_param('s', $email);
    $check->execute();
    if ($check->get_result()->fetch_assoc()) {
        json_error('Email already registered');
    }

    $studentIdDb = $role === 'student' ? $studentId : null;
    $phoneDb = $phone !== '' ? $phone : null;

    $stmt = $db->prepare(
        'INSERT INTO users (name, email, password, role, department, student_id, phone, status)
         VALUES (?,?,?,?,?,?,?,?)'
    );
    $stmt->bind_param(
        'ssssssss',
        $name,
        $email,
        $password,
        $role,
        $department,
        $studentIdDb,
        $phoneDb,
        $status
    );
    $stmt->execute();

    json_response(['success' => true, 'id' => (string) $db->insert_id]);
}

if ($method === 'DELETE') {
    $id = (int) ($_GET['id'] ?? 0);
    if ($id <= 0) {
        json_error('User id required');
    }

    $stmt = $db->prepare('SELECT id, email, role FROM users WHERE id = ? LIMIT 1');
    $stmt->bind_param('i', $id);
    $stmt->execute();
    $user = $stmt->get_result()->fetch_assoc();
    if (!$user) {
        json_error('User not found', 404);
    }
    if ($user['role'] === 'admin') {
        json_error('Admin accounts cannot be deleted');
    }

    $del = $db->prepare('DELETE FROM users WHERE id = ?');
    $del->bind_param('i', $id);
    $del->execute();

    json_response(['success' => true]);
}

json_error('Method not allowed', 405);
