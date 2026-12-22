<?php

namespace Tests\Feature;

use App\Models\Haul;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

/** Kriteria docs/23 § P1 — periode haul & aturan tepat satu aktif (docs/06 § P-10). */
class HaulTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    public function test_semua_peran_boleh_membaca_haul(): void
    {
        foreach (['admin', 'koord1', 'parkir1', 'relawan1'] as $akun) {
            $respons = $this->getJson('/api/v1/haul', $this->masuk($akun))->assertOk();
            $this->assertSame(23, collect($respons->json('data'))->firstWhere('status', 'aktif')['ke']);
        }
    }

    public function test_admin_membuat_haul_persiapan(): void
    {
        $respons = $this->postJson('/api/v1/haul', [
            'ke' => 24, 'nama' => 'Haul ke-24', 'tanggal_puncak' => now()->addYear()->toDateString(),
        ], $this->masuk('admin'))->assertCreated();

        $this->assertSame('persiapan', $respons->json('status'));
        $this->assertNull($respons->json('fase_aktif'));
    }

    public function test_selain_admin_tidak_boleh_menulis_haul(): void
    {
        $this->postJson('/api/v1/haul', ['ke' => 24, 'nama' => 'Haul ke-24'], $this->masuk('koord1'))
            ->assertStatus(403)->assertJsonPath('error.code', 'di_luar_lingkup');

        $this->patchJson('/api/v1/haul/'.Haul::aktif()->id, ['nama' => 'Ubah'], $this->masuk('koord1'))
            ->assertStatus(403);
    }

    public function test_mengaktifkan_haul_kedua_ditolak_409(): void
    {
        $baru = $this->postJson('/api/v1/haul', ['ke' => 24, 'nama' => 'Haul ke-24'], $this->masuk('admin'))->json('id');

        $this->patchJson("/api/v1/haul/{$baru}", ['status' => 'aktif'], $this->masuk('admin'))
            ->assertStatus(409)
            ->assertJsonPath('error.code', 'status_tidak_sesuai')
            ->assertJsonPath('error.details.haul_aktif_id', Haul::aktif()->id);

        $this->assertSame(1, Haul::where('status', 'aktif')->count());
    }

    public function test_menyelesaikan_haul_menghapus_fase_dan_membuka_aktivasi_berikutnya(): void
    {
        $lama = Haul::aktif();
        $baru = $this->postJson('/api/v1/haul', ['ke' => 24, 'nama' => 'Haul ke-24'], $this->masuk('admin'))->json('id');

        $respons = $this->patchJson("/api/v1/haul/{$lama->id}", ['status' => 'selesai'], $this->masuk('admin'))->assertOk();
        $this->assertNull($respons->json('fase_aktif'), 'haul nonaktif tidak membawa fase lama');

        $this->patchJson("/api/v1/haul/{$baru}", ['status' => 'aktif', 'fase_aktif' => 'kedatangan'], $this->masuk('admin'))
            ->assertOk()->assertJsonPath('fase_aktif', 'kedatangan');
    }

    public function test_fase_hanya_untuk_haul_aktif(): void
    {
        $baru = $this->postJson('/api/v1/haul', ['ke' => 24, 'nama' => 'Haul ke-24'], $this->masuk('admin'))->json('id');

        $this->patchJson("/api/v1/haul/{$baru}", ['fase_aktif' => 'kedatangan'], $this->masuk('admin'))
            ->assertStatus(409)->assertJsonPath('error.code', 'status_tidak_sesuai');
    }

    public function test_nomor_haul_duplikat_ditolak(): void
    {
        $this->postJson('/api/v1/haul', ['ke' => 23, 'nama' => 'Duplikat'], $this->masuk('admin'))
            ->assertStatus(422)->assertJsonPath('error.code', 'validasi');
    }
}
