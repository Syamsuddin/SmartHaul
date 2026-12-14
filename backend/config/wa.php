<?php

// WhatsApp Business (docs/09, docs/21 § Webhook WA). Semua rahasia dari .env.
return [
    'app_secret' => env('WA_APP_SECRET'),
    'verify_token' => env('WA_VERIFY_TOKEN'),
    'access_token' => env('WA_ACCESS_TOKEN'),
    'nomor_id' => env('WA_PHONE_NUMBER_ID'),
    'endpoint' => env('WA_ENDPOINT', 'https://graph.facebook.com/v21.0'),

    // Pengiriman sungguhan hanya bila dinyalakan eksplisit (docs/13).
    'nyata' => (bool) env('WA_NYATA', false),
];
