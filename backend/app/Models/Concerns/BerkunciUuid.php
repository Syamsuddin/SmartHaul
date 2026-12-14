<?php

namespace App\Models\Concerns;

use Illuminate\Support\Str;

/**
 * Primary key UUID bertipe string (docs/07 § Konvensi umum).
 * Untuk tabel kejadian, id dibuat klien dan dikirim sebagai client_uuid.
 */
trait BerkunciUuid
{
    public static function bootBerkunciUuid(): void
    {
        static::creating(function ($model) {
            if (blank($model->getKey())) {
                $model->setAttribute($model->getKeyName(), (string) Str::uuid());
            }
        });
    }

    public function getIncrementing(): bool
    {
        return false;
    }

    public function getKeyType(): string
    {
        return 'string';
    }
}
