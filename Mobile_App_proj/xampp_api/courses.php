<?php
require_once __DIR__ . '/bootstrap.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    json_error('GET only', 405);
}

$db = get_db();
$rows = $db->query(
    'SELECT DISTINCT course_code, course_name FROM schedules ORDER BY course_code'
)->fetch_all(MYSQLI_ASSOC);

json_response(['success' => true, 'data' => $rows]);
