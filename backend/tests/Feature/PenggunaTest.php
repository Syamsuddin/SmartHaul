<?php

namespace Tests\Feature;

use App\Models\Pengguna;
use App\Models\ZonaKoordinasi;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Hash;
use Tests\TestCase;

/** Kriteria docs/23 § P1 — akun & peran; koordinator hanya petugas/relawan lingkupnya. */
class PenggunaTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    public function test_admin_melihat_semua_akun_tanpa_password(): void
    {
        $respons = $this->getJson('/api/v1/pengguna', $this->masuk('admin'))->assertOk();

        $this->assertSame(7, $respons->json('meta.total'));
        foreach ($respons->json('data') as $akun) {
            $this->assertArrayNotHasKey('password', $akun);
        }
    }

    public function test_koordinator_hanya_melihat_akun_lingkupnya(): void
    {
        $koord = Pengguna::where('username', 'koord1')->firstOrFail();

        $respons = $this->getJson('/api/v1/pengguna', $this->masuk('koord1'))->assertOk();
        foreach ($respons->json('data') as $akun) {
            $this->assertSame($koord->zona_koordinasi_id, $akun['zona_koordinasi_id']);
        }

        $this->getJson('/api/v1/pengguna', $this->masuk('parkir1'))->assertStatus(403);
        $this->getJson('/api/v1/pengguna', $this->masuk('relawan1'))->assertStatus(403);
    }

    public function test_admin_membuat_petugas_dengan_sandi_terhash(): void
    {
        $respons = $this->postJson('/api/v1/pengguna', [
            'nama' => 'Petugas Baru', 'username' => 'petugasbaru', 'password' => 'sandi-panjang-sekali',
            'peran' => 'petugas', 'modul' => ['kesehatan'],
        ], $this->masuk('admin'))->assertCreated();

        $this->assertSame('petugas', $respons->json('peran'));
        $this->assertTrue($respons->json('aktif'));
        $this->assertTrue(Hash::check('sandi-panjang-sekali', Pengguna::where('username', 'petugasbaru')->value('password')));
    }

    public function test_bentuk_akun_yang_melanggar_check_ditolak_422_bukan_500(): void
    {
        $kepala = $this->masuk('admin');
        $dasar = ['nama' => 'Uji', 'password' => 'sandi-panjang-sekali'];

        $this->postJson('/api/v1/pengguna', [...$dasar, 'username' => 'koordx', 'peran' => 'koordinator'], $kepala)
            ->assertStatus(422)->assertJsonPath('error.code', 'validasi');

        $this->postJson('/api/v1/pengguna', [
            ...$dasar, 'username' => 'koorddua', 'peran' => 'koordinator',
            'organisasi_id' => Pengguna::where('username', 'koordmitra')->value('organisasi_id'),
            'zona_koordinasi_id' => ZonaKoordinasi::value('id'),
        ], $kepala)->assertStatus(422);

        $this->postJson('/api/v1/pengguna', [...$dasar, 'username' => 'petugasx', 'peran' => 'petugas'], $kepala)
            ->assertStatus(422);

        $this->postJson('/api/v1/pengguna', [...$dasar, 'username' => 'admin', 'peran' => 'admin'], $kepala)
            ->assertStatus(422);

        $this->postJson('/api/v1/pengguna', [
            'nama' => 'Pendek', 'username' => 'pendek', 'password' => 'pendek', 'peran' => 'relawan',
        ], $kepala)->assertStatus(422);
    }

    public function test_koordinator_membuat_petugas_wajib_membawa_lingkupnya(): void
    {
        $koord = Pengguna::where('username', 'koord1')->firstOrFail();
        $dasar = ['nama' => 'Petugas Koord', 'username' => 'petugaskoord', 'password' => 'sandi-panjang-sekali', 'peran' => 'petugas', 'modul' => ['parkir']];

        $this->postJson('/api/v1/pengguna', [...$dasar, 'zona_koordinasi_id' => $koord->zona_koordinasi_id], $this->masuk('koord1'))
            ->assertCreated()->assertJsonPath('zona_koordinasi_id', $koord->zona_koordinasi_id);

        $this->postJson('/api/v1/pengguna', [...$dasar, 'username' => 'tanpalingkup'], $this->masuk('koord1'))
            ->assertStatus(403)->assertJsonPath('error.code', 'di_luar_lingkup');
    }

    public function test_koordinator_tidak_boleh_membuat_admin_atau_koordinator(): void
    {
        $koord = Pengguna::where('username', 'koord1')->firstOrFail();

        foreach (['admin', 'koordinator'] as $peran) {
            $this->postJson('/api/v1/pengguna', [
                'nama' => 'Terlarang', 'username' => 'terlarang-'.$peran, 'password' => 'sandi-panjang-sekali',
                'peran' => $peran, 'zona_koordinasi_id' => $koord->zona_koordinasi_id,
            ], $this->masuk('koord1'))->assertStatus(403)->assertJsonPath('error.code', 'di_luar_lingkup');
        }
    }

    public function test_koordinator_tidak_menyentuh_akun_luar_lingkup_atau_menaikkan_peran(): void
    {
        $koord = Pengguna::where('username', 'koord1')->firstOrFail();
        $petugas = $this->postJson('/api/v1/pengguna', [
            'nama' => 'Petugas Lingkup', 'username' => 'petugaslingkup', 'password' => 'sandi-panjang-sekali',
            'peran' => 'petugas', 'modul' => ['parkir'], 'zona_koordinasi_id' => $koord->zona_koordinasi_id,
        ], $this->masuk('koord1'))->json('id');

        $this->patchJson("/api/v1/pengguna/{$petugas}", ['modul' => ['parkir', 'dapur']], $this->masuk('koord1'))
            ->assertOk()->assertJsonPath('modul', ['parkir', 'dapur']);

        $this->patchJson("/api/v1/pengguna/{$petugas}", ['peran' => 'admin'], $this->masuk('koord1'))
            ->assertStatus(403)->assertJsonPath('error.code', 'di_luar_lingkup');

        $admin = Pengguna::where('username', 'admin')->firstOrFail();
        $this->patchJson("/api/v1/pengguna/{$admin->id}", ['nama' => 'Admin Palsu'], $this->masuk('koord1'))
            ->assertStatus(403);

        $parkir1 = Pengguna::where('username', 'parkir1')->firstOrFail();
        $this->patchJson("/api/v1/pengguna/{$parkir1->id}", ['nama' => 'Bukan Lingkup'], $this->masuk('koord1'))
            ->assertStatus(403);
    }

    public function test_menonaktifkan_akun_mencabut_token_seketika(): void
    {
        $id = $this->postJson('/api/v1/pengguna', [
            'nama' => 'Petugas Nonaktif', 'username' => 'nonaktifkan', 'password' => 'sandi-panjang-sekali',
            'peran' => 'petugas', 'modul' => ['parkir'],
        ], $this->masuk('admin'))->json('id');

        $kepala = $this->masuk('nonaktifkan');
        $this->getJson('/api/v1/me', $kepala)->assertOk();

        $this->patchJson("/api/v1/pengguna/{$id}", ['aktif' => false], $this->masuk('admin'))
            ->assertOk()->assertJsonPath('aktif', false);

        $this->assertSame(0, Pengguna::find($id)->tokens()->count());
        $this->app['auth']->forgetGuards();
        $this->getJson('/api/v1/me', $kepala)->assertStatus(401);
    }

    public function test_patch_koordinator_tanpa_lingkup_tetap_memenuhi_check(): void
    {
        $koord = Pengguna::where('username', 'koord1')->firstOrFail();

        $this->patchJson("/api/v1/pengguna/{$koord->id}", ['zona_koordinasi_id' => null], $this->masuk('admin'))
            ->assertStatus(422)->assertJsonPath('error.code', 'validasi');
    }
}
