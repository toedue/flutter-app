<?php
require_once __DIR__ . '/bootstrap.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    json_error('GET only', 405);
}

$db = get_db();
$rows = $db->query('SELECT * FROM staff ORDER BY name')->fetch_all(MYSQLI_ASSOC);
foreach ($rows as &$r) {
    $r['id'] = (string) $r['id'];
    $r['office_hours'] = explode('|', $r['office_hours']);
}
json_response(['success' => true, 'data' => $rows]);
