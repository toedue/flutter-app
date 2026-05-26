<?php
require_once __DIR__ . '/bootstrap.php';

$method = $_SERVER['REQUEST_METHOD'];
$db = get_db();

if ($method === 'GET' && ($_GET['action'] ?? '') === 'students') {
    $rows = $db->query("SELECT name, student_id, status FROM users WHERE role='student' ORDER BY name")->fetch_all(MYSQLI_ASSOC);
    json_response(['success' => true, 'data' => $rows]);
}

if ($method === 'GET') {
    $sessions = $db->query('SELECT * FROM attendance_sessions ORDER BY session_date DESC')->fetch_all(MYSQLI_ASSOC);
    $result = [];
    foreach ($sessions as $s) {
        $sid = (int) $s['id'];
        $stmt = $db->prepare('SELECT student_id, student_name, is_present FROM attendance_records WHERE session_id = ?');
        $stmt->bind_param('i', $sid);
        $stmt->execute();
        $records = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        foreach ($records as &$r) {
            $r['is_present'] = (bool) $r['is_present'];
        }
        $s['id'] = (string) $s['id'];
        $s['records'] = $records;
        $result[] = $s;
    }
    json_response(['success' => true, 'data' => $result]);
}

if ($method === 'POST') {
    $body = read_json_body();
    $stmt = $db->prepare('INSERT INTO attendance_sessions (course_code, course_name, session_date) VALUES (?,?,NOW())');
    $stmt->bind_param('ss', $body['course_code'], $body['course_name']);
    $stmt->execute();
    $sessionId = $db->insert_id;

    $recStmt = $db->prepare('INSERT INTO attendance_records (session_id, student_id, student_name, is_present) VALUES (?,?,?,?)');
    foreach ($body['records'] as $rec) {
        $present = !empty($rec['is_present']) ? 1 : 0;
        $recStmt->bind_param('issi', $sessionId, $rec['student_id'], $rec['student_name'], $present);
        $recStmt->execute();
    }
    json_response(['success' => true, 'id' => (string) $sessionId]);
}

json_error('Method not allowed', 405);
