<?php

namespace App\Casts;

use Illuminate\Contracts\Database\Eloquent\CastsAttributes;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Crypt;

/**
 * NIK terenkripsi pada kolom `bytea` (docs/07 § Relawan, docs/21).
 *
 * Cast bawaan `encrypted` tidak cukup di PostgreSQL: nilai yang ditulis sebagai
 * teks ke kolom bytea dibaca kembali dalam bentuk escape heksadesimal `\x...`,
 * sehingga dekripsi langsung gagal dengan "The payload is invalid". Di sini
 * bentuk itu dikembalikan ke teks dulu, baru didekripsi.
 *
 * Payload Laravel hanya memakai karakter base64, jadi aman ditulis apa adanya
 * ke bytea tanpa escape tambahan.
 *
 * @implements CastsAttributes<string|null, string|null>
 */
class NikTerenkripsi implements CastsAttributes
{
    /** @param array<string, mixed> $attributes */
    public function get(Model $model, string $key, mixed $value, array $attributes): ?string
    {
        if ($value === null || $value === '') {
            return null;
        }

        // PDO pgsql menyajikan bytea sebagai stream, dan stream hanya bisa dibaca
        // sekali: tanpa rewind, pembacaan kedua (mis. setelah refresh()) menghasilkan
        // potongan yang tak bisa didekripsi.
        if (is_resource($value)) {
            rewind($value);
            $value = (string) stream_get_contents($value);
        }

        $value = (string) $value;

        if (str_starts_with($value, '\x')) {
            $value = (string) hex2bin(substr($value, 2));
        }

        return Crypt::decryptString($value);
    }

    /** @param array<string, mixed> $attributes */
    public function set(Model $model, string $key, mixed $value, array $attributes): ?string
    {
        if ($value === null || $value === '') {
            return null;
        }

        return Crypt::encryptString((string) $value);
    }
}
