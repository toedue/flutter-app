<?php
require_once __DIR__ . '/bootstrap.php';

$method = $_SERVER['REQUEST_METHOD'];
$db = get_db();

if ($method === 'GET') {
    $rows = $db->query('SELECT * FROM assignments ORDER BY due_date')->fetch_all(MYSQLI_ASSOC);
    foreach ($rows as &$r) {
        $r['id'] = (string) $r['id'];
    }
    json_response(['success' => true, 'data' => $rows]);
}

$body = read_json_body();

if ($method === 'POST') {
    $title = $body['title'] ?? '';
    $code = $body['course_code'] ?? '';
    $cname = $body['course_name'] ?? '';
    $due = $body['due_date'] ?? '';
    $desc = $body['description'] ?? '';
    $stmt = $db->prepare('INSERT INTO assignments (title, course_code, course_name, due_date, description, submitted_count, total_students) VALUES (?,?,?,?,?,0,5)');
    $stmt->bind_param('sssss', $title, $code, $cname, $due, $desc);
    $stmt->execute();
    json_response(['success' => true, 'id' => (string) $db->insert_id]);
}

if ($method === 'DELETE') {
    $id = (int) ($_GET['id'] ?? 0);
    $stmt = $db->prepare('DELETE FROM assignments WHERE id = ?');
    $stmt->bind_param('i', $id);
    $stmt->execute();
    json_response(['success' => true]);
}

json_error('Method not allowed', 405);
