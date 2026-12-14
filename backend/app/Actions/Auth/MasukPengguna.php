<?php

namespace App\Actions\Auth;

use App\Exceptions\GalatDomain;
use App\Models\LogAudit;
use App\Models\Pengguna;
use App\Services\Captcha\VerifikasiCaptcha;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\ValidationException;

/**
 * Terbitkan token Sanctum satu per perangkat (docs/06 § Login, docs/21).
 * Pesan galat generik agar tidak membocorkan akun mana yang ada.
 */
class MasukPengguna
{
    public function __construct(private readonly VerifikasiCaptcha $captcha) {}

    /**
     * @param  string|null  $captcha  token widget; wajib dan diverifikasi bila $dariWeb
     * @return array{token: string, pengguna: Pengguna}
     */
    public function __invoke(
        string $login,
        string $password,
        string $perangkat,
        bool $dariWeb = false,
        ?string $captcha = null,
        ?string $ip = null,
    ): array {
        // Captcha diperiksa SEBELUM kata sandi: memeriksanya sesudah berarti setiap
        // percobaan bot tetap membayar satu Hash::check, dan — lebih buruk —
        // selisih waktunya memberi tahu penyerang apakah akunnya ada.
        $this->pastikanCaptcha($dariWeb, $captcha, $ip, $login);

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

    private function pastikanCaptcha(bool $dariWeb, ?string $captcha, ?string $ip, string $login): void
    {
        if (! $dariWeb) {
            // Klien tanpa captcha (aplikasi petugas) membayar dengan batas laju yang
            // lebih ketat; itu ditegakkan di rate limiter, bukan di sini.
            return;
        }

        if ($captcha === null || trim($captcha) === '' || ! $this->captcha->sah($captcha, $ip)) {
            // Dicatat tanpa token captcha maupun kata sandi (docs/20 butir 10).
            LogAudit::catat(
                aksi: 'captcha_ditolak',
                entitas: 'pengguna',
                perubahan: ['login' => $login],
                ip: $ip,
            );

            throw GalatDomain::captchaTidakSah();
        }
    }
}
