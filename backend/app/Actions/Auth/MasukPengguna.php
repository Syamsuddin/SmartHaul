<?php

namespace App\Actions\Auth;

use App\Models\Pengguna;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\ValidationException;

/**
 * Terbitkan token Sanctum satu per perangkat (docs/06 § Login, docs/21).
 * Pesan galat generik agar tidak membocorkan akun mana yang ada.
 */
class MasukPengguna
{
    /** @return array{token: string, pengguna: Pengguna} */
    public function __invoke(string $login, string $password, string $perangkat): array
    {
        $pengguna = Pengguna::where('username', $login)->orWhere('email', $login)->first();

        if (! $pengguna || ! Hash::check($password, $pengguna->password) || ! $pengguna->aktif) {
            throw ValidationException::withMessages([
                'login' => 'Nama pengguna atau kata sandi salah.',
            ])->status(401);
        }

        // Satu token per perangkat: terbitkan ulang menggantikan token lama perangkat itu.
        $pengguna->tokens()->where('name', $perangkat)->delete();
        $token = $pengguna->createToken(
            $perangkat,
            ['*'],
            now()->addDays((int) config('sanctum.expiration_days'))
        );

        $pengguna->forceFill(['last_login_at' => now()])->save();

        return ['token' => $token->plainTextToken, 'pengguna' => $pengguna];
    }
}
