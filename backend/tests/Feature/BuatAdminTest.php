<?php

namespace Tests\Feature;

use App\Models\LogAudit;
use App\Models\Pengguna;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Hash;
use Tests\TestCase;

/** G-02 (docs/03): jalan produksi membuat admin pertama, hanya bila belum ada admin. */
class BuatAdminTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    public function test_menolak_bila_sudah_ada_admin(): void
    {
        $this->artisan('smarthaul:buat-admin')
            ->expectsOutputToContain('Sudah ada akun admin')
            ->assertFailed();

        $this->assertSame(1, Pengguna::where('peran', 'admin')->count());
    }

    public function test_membuat_admin_pertama_dengan_sandi_tersembunyi(): void
    {
        Pengguna::where('peran', 'admin')->delete();

        $this->artisan('smarthaul:buat-admin')
            ->expectsQuestion('Nama lengkap', 'Admin Produksi')
            ->expectsQuestion('Username', 'adminproduksi')
            ->expectsQuestion('Kata sandi (minimal 10 karakter)', 'sandi-panjang-sekali')
            ->expectsQuestion('Ulangi kata sandi', 'sandi-panjang-sekali')
            ->assertSuccessful();

        $admin = Pengguna::where('username', 'adminproduksi')->firstOrFail();
        $this->assertSame('admin', $admin->peran);
        $this->assertTrue($admin->aktif);
        $this->assertTrue(Hash::check('sandi-panjang-sekali', $admin->password));
        $this->assertTrue(LogAudit::where('aksi', 'buat_admin_pertama')->where('entitas_id', $admin->id)->exists());

        $jejak = json_encode(LogAudit::where('aksi', 'buat_admin_pertama')->value('perubahan'));
        $this->assertStringNotContainsString('sandi-panjang-sekali', $jejak);
    }

    public function test_sandi_tidak_cocok_ditolak(): void
    {
        Pengguna::where('peran', 'admin')->delete();

        $this->artisan('smarthaul:buat-admin')
            ->expectsQuestion('Nama lengkap', 'Admin Gagal')
            ->expectsQuestion('Username', 'admingagal')
            ->expectsQuestion('Kata sandi (minimal 10 karakter)', 'sandi-panjang-sekali')
            ->expectsQuestion('Ulangi kata sandi', 'beda-sandi-panjang')
            ->assertFailed();

        $this->assertSame(0, Pengguna::where('peran', 'admin')->count());
    }

    public function test_sandi_pendek_ditolak(): void
    {
        Pengguna::where('peran', 'admin')->delete();

        $this->artisan('smarthaul:buat-admin')
            ->expectsQuestion('Nama lengkap', 'Admin Pendek')
            ->expectsQuestion('Username', 'adminpendek')
            ->expectsQuestion('Kata sandi (minimal 10 karakter)', 'pendek')
            ->expectsQuestion('Ulangi kata sandi', 'pendek')
            ->assertFailed();

        $this->assertSame(0, Pengguna::where('peran', 'admin')->count());
    }

    public function test_username_duplikat_ditolak(): void
    {
        Pengguna::where('peran', 'admin')->delete();

        $this->artisan('smarthaul:buat-admin')
            ->expectsQuestion('Nama lengkap', 'Admin Kembar')
            ->expectsQuestion('Username', 'koord1')
            ->assertFailed();

        $this->assertSame(0, Pengguna::where('peran', 'admin')->count());
    }
}
