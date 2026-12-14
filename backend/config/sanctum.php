<?php

use Illuminate\Cookie\Middleware\EncryptCookies;
use Illuminate\Foundation\Http\Middleware\ValidateCsrfToken;
use Laravel\Sanctum\Http\Middleware\AuthenticateSession;

return [
    'stateful' => [],
    'guard' => ['web'],
    // Token per perangkat berumur terbatas (docs/21 § Auth).
    'expiration' => (int) env('SANCTUM_TOKEN_TTL_DAYS', 30) * 24 * 60,
    'expiration_days' => (int) env('SANCTUM_TOKEN_TTL_DAYS', 30),
    'token_prefix' => env('SANCTUM_TOKEN_PREFIX', ''),
    'middleware' => [
        'authenticate_session' => AuthenticateSession::class,
        'encrypt_cookies' => EncryptCookies::class,
        'validate_csrf_token' => ValidateCsrfToken::class,
    ],
];
