<?php

namespace App\Console\Commands;

use App\Models\LogAudit;
use App\Models\Pengguna;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Validator;
use Illuminate\Validation\Rule;

/**
 * Bootstrap admin pertama (G-02, docs/21): satu-satunya jalan membuat admin
 * tanpa akun admin yang sudah ada. Interaktif di server; sandi lewat prompt
 * tersembunyi, tidak pernah lewat argumen yang terekam riwayat shell.
 * Menolak berjalan bila sudah ada admin — pembuatan admin berikutnya lewat API.
 */
class BuatAdmin extends Command
{
    protected $signature = 'smarthaul:buat-admin';

    protected $description = 'Buat akun admin pertama (hanya bila belum ada admin; sandi diminta tersembunyi)';

    public function handle(): int
    {
        if (Pengguna::where('peran', 'admin')->exists()) {
            $this->error('Sudah ada akun admin. Buat admin berikutnya lewat API /pengguna sebagai admin.');

            return self::FAILURE;
        }

        $nama = $this->ask('Nama lengkap');
        $username = $this->ask('Username');

        $sah = Validator::make(
            ['nama' => $nama, 'username' => $username],
            [
                'nama' => ['required', 'string', 'max:255'],
                'username' => ['required', 'string', 'max:50', Rule::unique('pengguna', 'username')],
            ],
        );

        if ($sah->fails()) {
            foreach ($sah->errors()->all() as $pesan) {
                $this->error($pesan);
            }

            return self::FAILURE;
        }

        $sandi = $this->secret('Kata sandi (minimal 10 karakter)');
        $ulang = $this->secret('Ulangi kata sandi');

        if ($sandi !== $ulang || strlen((string) $sandi) < 10) {
            $this->error('Kata sandi tidak cocok atau kurang dari 10 karakter.');

            return self::FAILURE;
        }

        $admin = Pengguna::create([
            'nama' => $nama,
            'username' => $username,
            'password' => $sandi,
            'peran' => 'admin',
            'aktif' => true,
        ]);

        LogAudit::catat(
            aksi: 'buat_admin_pertama',
            entitas: 'pengguna',
            entitasId: $admin->id,
            perubahan: ['username' => $username, 'peran' => 'admin'],
            penggunaId: $admin->id,
        );

        $this->info("Akun admin '{$username}' dibuat. Simpan sandinya di tempat aman.");

        return self::SUCCESS;
    }
}
