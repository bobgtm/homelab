<?php
header('Content-Type: text/plain');
header('Cache-Control: no-store'); 

try {
    $pdo = new PDO(
        'mysql:host=' . getenv('DB_HOST') . ';dbname=' . getenv('DB_NAME') . ';charset=utf8mb4', getenv('DB_USER'), getenv('DB_PASSWORD'),
        [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_TIMEOUT => 2, 
        ]
    );
    $pdo->query('SELECT 1');
    http_response_code(200);
    echo "ok\n";
} catch (Throwable $e) {
    error_log('healthz: ' . $e->getMessage()); 
    http_response_code(503); 
    echo "unavailable\n";
}