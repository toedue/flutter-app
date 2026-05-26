<?php
require_once __DIR__ . '/bootstrap.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    json_error('GET only', 405);
}

$db = get_db();
$rows = $db->query('SELECT * FROM schedules ORDER BY FIELD(day,"Monday","Tuesday","Wednesday","Thursday","Friday","Saturday","Sunday"), start_time')->fetch_all(MYSQLI_ASSOC);
foreach ($rows as &$r) {
    $r['id'] = (string) $r['id'];
}
json_response(['success' => true, 'data' => $rows]);
