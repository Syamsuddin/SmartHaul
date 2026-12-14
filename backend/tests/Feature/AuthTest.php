<?php

namespace Tests\Feature;

use App\Models\LogAudit;
use App\Models\Pengguna;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Testing\TestResponse;
use Tests\TestCase;

/** Kriteria docs/23 § F-16 — autentikasi & throttle (docs/21). */
class AuthTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    protected function setUp(): void
    {
        parent::setUp();
        RateLimiter::clear('masuk');
    }

    private function login(array $ubah = []): TestResponse
    {
        return $this->postJson('/api/v1/auth/login', array_merge([
            'login' => 'admin',
            'password' => $this->sandiDemo(),
            'perangkat' => 'uji-1',
        ], $ubah));
    }

    public function test_login_benar_menerbitkan_token_dan_profil(): void
    {
        $respons = $this->login()->assertOk();

        $this->assertNotEmpty($respons->json('token'));
        $this->assertSame('admin', $respons->json('pengguna.username'));
        $this->assertSame('admin', $respons->json('pengguna.peran'));
        $this->assertNull($respons->json('pengguna.password'), 'kata sandi tidak pernah keluar');
        $this->assertNotNull(Pengguna::where('username', 'admin')->value('last_login_at'));
    }

    public function test_kata_sandi_salah_ditolak_dengan_pesan_generik(): void
    {
        $respons = $this->login(['password' => 'salah'])->assertStatus(401);

        $this->assertSame('validasi', $respons->json('error.code'));
        $this->assertStringNotContainsString('admin', $respons->json('error.details.login.0'));
    }

    public function test_akun_nonaktif_tidak_bisa_masuk(): void
    {
        Pengguna::where('username', 'relawan1')->update(['aktif' => false]);

        $this->login(['login' => 'relawan1'])->assertStatus(401);
    }

    public function test_token_dibatasi_satu_per_perangkat(): void
    {
        $this->login()->assertOk();
        $this->login()->assertOk();

        $pengguna = Pengguna::where('username', 'admin')->firstOrFail();
        $this->assertSame(1, $pengguna->tokens()->where('name', 'uji-1')->count());
    }

    public function test_gagal_berulang_memicu_throttle(): void
    {
        for ($i = 0; $i < 5; $i++) {
            $this->login(['password' => 'salah'])->assertStatus(401);
        }

        $respons = $this->login(['password' => 'salah'])->assertStatus(429);
        $this->assertSame('terlalu_sering', $respons->json('error.code'));
    }

    public function test_lockout_tercatat_di_log_audit(): void
    {
        for ($i = 0; $i < 5; $i++) {
            $this->login(['password' => 'salah']);
        }
        $respons = $this->login(['password' => 'salah'])->assertStatus(429);
        $this->assertSame('terlalu_sering', $respons->json('error.code'));

        $jejak = LogAudit::where('aksi', 'login_terkunci')->first();
        $this->assertNotNull($jejak, 'lockout wajib tercatat (docs/21)');
        $this->assertSame('admin', $jejak->perubahan['login']);
        $this->assertArrayNotHasKey('password', $jejak->perubahan, 'kata sandi tidak pernah ke log');
    }

    public function test_me_butuh_token(): void
    {
        $this->getJson('/api/v1/me')->assertStatus(401)
            ->assertJsonPath('error.code', 'tidak_sah');

        $this->getJson('/api/v1/me', $this->masuk('koord1'))->assertOk()
            ->assertJsonPath('username', 'koord1')
            ->assertJsonPath('peran', 'koordinator');
    }

    public function test_logout_mencabut_token(): void
    {
        $header = $this->masuk('admin');
        $pengguna = Pengguna::where('username', 'admin')->firstOrFail();
        $this->assertSame(1, $pengguna->tokens()->count());

        $this->postJson('/api/v1/auth/logout', [], $header)->assertNoContent();

        $this->assertSame(0, $pengguna->tokens()->count(), 'baris token dihapus');
        // Guard di-reset agar permintaan berikutnya berperilaku seperti proses baru.
        $this->app['auth']->forgetGuards();
        $this->getJson('/api/v1/me', $header)->assertStatus(401);
    }

    public function test_captcha_wajib_untuk_dasbor_web(): void
    {
        $this->postJson('/api/v1/auth/login', [
            'login' => 'admin', 'password' => $this->sandiDemo(), 'perangkat' => 'web-1',
        ], ['X-Client' => 'web'])->assertStatus(422)->assertJsonPath('error.code', 'validasi');
    }

    /**
     * Temuan review B1 (T3). `aktif` semula hanya diperiksa saat login, sehingga
     * token yang telanjur terbit tetap berlaku sampai TTL 30 hari habis. Pada haul,
     * akun dinonaktifkan justru karena perangkatnya hilang — dan 30 hari adalah
     * selamanya (docs/21 butir 6).
     */
    public function test_token_akun_yang_dinonaktifkan_langsung_tidak_berlaku(): void
    {
        $header = $this->masuk('parkir1');
        $this->getJson('/api/v1/me', $header)->assertOk();

        Pengguna::where('username', 'parkir1')->firstOrFail()->forceFill(['aktif' => false])->save();
        $this->app['auth']->forgetGuards();

        $this->getJson('/api/v1/me', $header)
            ->assertStatus(401)
            ->assertJsonPath('error.code', 'tidak_sah');
    }

    public function test_akun_yang_diaktifkan_kembali_memakai_token_lamanya_lagi(): void
    {
        $header = $this->masuk('dapur1');
        $pengguna = Pengguna::where('username', 'dapur1')->firstOrFail();

        $pengguna->forceFill(['aktif' => false])->save();
        $this->app['auth']->forgetGuards();
        $this->getJson('/api/v1/me', $header)->assertStatus(401);

        // Kait ini menolak, bukan menghapus: pengaktifan kembali tidak boleh
        // memaksa seluruh petugas login ulang di tengah haul.
        $pengguna->forceFill(['aktif' => true])->save();
        $this->app['auth']->forgetGuards();
        $this->getJson('/api/v1/me', $header)->assertOk();
    }
}
