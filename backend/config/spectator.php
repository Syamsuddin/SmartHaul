<?php

return [
    'default' => env('SPEC_SOURCE', 'local'),

    'sources' => [
        'local' => [
            'source' => 'local',
            // Rumah tunggal endpoint berada di luar paket (docs/27).
            'base_path' => env('SPEC_PATH', '../kontrak'),
        ],
    ],

    // Server menyajikan di /api/v1; kontrak menulis path tanpa prefix (servers.url).
    'path_prefix' => env('SPEC_PATH_PREFIX', '/api/v1'),

    'middleware' => ['api'],

    'suppress_errors' => false,
];
