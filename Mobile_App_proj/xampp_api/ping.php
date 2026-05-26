<?php
require_once __DIR__ . '/bootstrap.php';
try {
    $db = get_db();
    $db->query('SELECT 1');
    json_response(['success' => true, 'message' => 'ASTU Campus API is running', 'database' => DB_NAME]);
} catch (Throwable $e) {
    json_error('Database not ready: ' . $e->getMessage(), 500);
}
