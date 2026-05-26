<?php
require_once __DIR__ . '/bootstrap.php';

$method = $_SERVER['REQUEST_METHOD'];
$db = get_db();

if ($method === 'GET') {
    $userId = (int) ($_GET['user_id'] ?? 0);
    $sql = 'SELECT a.*, CASE WHEN r.user_id IS NULL THEN 0 ELSE 1 END AS is_read
            FROM announcements a
            LEFT JOIN announcement_reads r ON r.announcement_id = a.id AND r.user_id = ?
            ORDER BY a.is_pinned DESC, a.published_at DESC';
    $stmt = $db->prepare($sql);
    $stmt->bind_param('i', $userId);
    $stmt->execute();
    $rows = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
    foreach ($rows as &$r) {
        $r['id'] = (string) $r['id'];
        $r['is_pinned'] = (bool) $r['is_pinned'];
        $r['is_read'] = (bool) $r['is_read'];
    }
    json_response(['success' => true, 'data' => $rows]);
}

$body = read_json_body();

if ($method === 'POST') {
    $title = trim($body['title'] ?? '');
    $text = trim($body['body'] ?? '');
    $department = trim($body['department'] ?? '');
    $author = trim($body['author'] ?? '');
    $pin = !empty($body['is_pinned']) ? 1 : 0;
    $audience = $body['target_audience'] ?? 'student';

    $stmt = $db->prepare('INSERT INTO announcements (title, body, department, author, is_pinned, target_audience) VALUES (?,?,?,?,?,?)');
    $stmt->bind_param('ssssis', $title, $text, $department, $author, $pin, $audience);
    $stmt->execute();
    json_response(['success' => true, 'id' => (string) $db->insert_id]);
}

if ($method === 'PUT') {
    $action = $body['action'] ?? '';
    if ($action === 'mark_read') {
        $uid = (int) ($body['user_id'] ?? 0);
        $aid = (int) ($body['announcement_id'] ?? 0);
        $stmt = $db->prepare('INSERT IGNORE INTO announcement_reads (user_id, announcement_id) VALUES (?,?)');
        $stmt->bind_param('ii', $uid, $aid);
        $stmt->execute();
        json_response(['success' => true]);
    }
    if ($action === 'mark_all_read') {
        $uid = (int) ($body['user_id'] ?? 0);
        $db->query("INSERT IGNORE INTO announcement_reads (user_id, announcement_id)
                    SELECT $uid, id FROM announcements");
        json_response(['success' => true]);
    }
    if ($action === 'toggle_pin') {
        $aid = (int) ($body['announcement_id'] ?? 0);
        $db->query("UPDATE announcements SET is_pinned = NOT is_pinned WHERE id = $aid");
        json_response(['success' => true]);
    }
    json_error('Unknown action');
}

if ($method === 'DELETE') {
    $aid = (int) ($_GET['id'] ?? 0);
    $stmt = $db->prepare('DELETE FROM announcements WHERE id = ?');
    $stmt->bind_param('i', $aid);
    $stmt->execute();
    json_response(['success' => true]);
}

json_error('Method not allowed', 405);
