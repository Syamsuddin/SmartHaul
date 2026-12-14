<?php

namespace Tests;

use App\Models\Pengguna;
use Database\Seeders\DemoSeeder;
use Illuminate\Foundation\Testing\TestCase as BaseTestCase;

abstract class TestCase extends BaseTestCase
{
    /** Token Sanctum untuk akun demo (docs/11 § Seed demo). */
    protected function masuk(string $username): array
    {
        $pengguna = Pengguna::where('username', $username)->firstOrFail();
        $token = $pengguna->createToken('uji')->plainTextToken;
        // Satu instance aplikasi melayani banyak permintaan dalam satu tes; guard
        // di-reset agar tiap permintaan berperilaku seperti proses baru.
        $this->app['auth']->forgetGuards();

        return ['Authorization' => 'Bearer '.$token, 'Accept' => 'application/json'];
    }

    /**
     * JPEG 1x1 sungguhan untuk fixture unggahan. Sejak pemeriksaan berbasis isi
     * (docs/21) diberlakukan, base64 dari teks sembarang ditolak — dan memang harus.
     */
    protected function jpegPalsu(): string
    {
        $gambar = imagecreatetruecolor(1, 1);
        ob_start();
        imagejpeg($gambar);

        return base64_encode((string) ob_get_clean());
    }

    protected function sandiDemo(): string
    {
        return DemoSeeder::SANDI;
    }
}
