<?php
// Trusted reverse proxies for UserSpice (users/classes/ClientIP.php).
// When this file exists it replaces the database proxy settings.
return [
    'enabled' => true,
    'trusted_proxies' => [
        '10.244.0.0/16', // AKS pod CIDR: Traefik's pod IP changes on restart
    ],
    'trusted_headers' => [
        'X-Forwarded-For' => 1,
    ],
];
