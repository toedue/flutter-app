<?php
require_once __DIR__ . '/bootstrap.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    json_error('GET only', 405);
}

$db = get_db();
$rows = $db->query('SELECT * FROM campus_locations ORDER BY name')->fetch_all(MYSQLI_ASSOC);

// Only ASTU university places (drop legacy generic names like "Innovation Hub", "Main Library")
$rows = array_values(array_filter($rows, static function (array $r): bool {
    $name = (string) ($r['name'] ?? '');
    $building = (string) ($r['building'] ?? '');
    if (stripos($name, 'ASTU') !== false) {
        return true;
    }
    if (stripos($name, 'Main Gate') !== false && stripos($building, 'ASTU') !== false) {
        return true;
    }
    return false;
}));

usort($rows, static function (array $a, array $b): int {
    $aGate = stripos((string) ($a['name'] ?? ''), 'Main Gate') !== false;
    $bGate = stripos((string) ($b['name'] ?? ''), 'Main Gate') !== false;
    if ($aGate !== $bGate) {
        return $aGate ? -1 : 1;
    }
    return strcasecmp((string) ($a['name'] ?? ''), (string) ($b['name'] ?? ''));
});

foreach ($rows as &$r) {
    $r['id'] = (string) $r['id'];
    $r['latitude'] = (float) $r['latitude'];
    $r['longitude'] = (float) $r['longitude'];
}
json_response(['success' => true, 'data' => $rows]);
