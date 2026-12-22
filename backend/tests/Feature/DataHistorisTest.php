<?php

namespace Tests\Feature;

use App\Models\DataHistoris;
use App\Models\Haul;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

/** Kriteria docs/23 § P1 — angka haul terdahulu (F-14); POST/PATCH tanpa badan respons. */
class DataHistorisTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private function haulLalu(): Haul
    {
        return Haul::create([
            'ke' => 22, 'nama' => 'Haul ke-22',
            'tanggal_puncak' => now()->subYear()->toDateString(), 'status' => 'selesai',
        ]);
    }

    public function test_admin_menambah_dan_mengoreksi_angka(): void
    {
        $haul = $this->haulLalu();

        $this->postJson('/api/v1/data-historis', [
            'haul_id' => $haul->id, 'metrik' => 'porsi_dapur_puncak', 'nilai' => 9000, 'sumber' => 'Rekap 2025',
        ], $this->masuk('admin'))->assertCreated()->assertNoContent(201);

        $baris = DataHistoris::firstOrFail();
        $this->patchJson("/api/v1/data-historis/{$baris->id}", ['nilai' => 9500], $this->masuk('admin'))
            ->assertOk()->assertNoContent(200);

        $respons = $this->getJson('/api/v1/data-historis?haul_id='.$haul->id, $this->masuk('admin'))->assertOk();
        // 9500.0 di-encode JSON sebagai 9500 (int); yang dijamin kontrak adalah angka.
        $this->assertEquals(9500.0, $respons->json('data.0.nilai'));
        $this->assertSame('porsi_dapur_puncak', $respons->json('data.0.metrik'));
    }

    public function test_duplikat_metrik_berobjek_null_ditolak(): void
    {
        // docs/16: UNIQUE PostgreSQL meloloskan dua NULL — aplikasi wajib menolak.
        $haul = $this->haulLalu();
        $data = ['haul_id' => $haul->id, 'metrik' => 'jemaah_hadir', 'nilai' => 100000];

        $this->postJson('/api/v1/data-historis', $data, $this->masuk('admin'))->assertCreated();
        $this->postJson('/api/v1/data-historis', $data, $this->masuk('admin'))
            ->assertStatus(422)->assertJsonPath('error.code', 'validasi');

        $this->assertSame(1, DataHistoris::count());
    }

    public function test_koordinator_baca_petugas_ditolak(): void
    {
        $this->getJson('/api/v1/data-historis', $this->masuk('koord1'))->assertOk();
        $this->getJson('/api/v1/data-historis', $this->masuk('parkir1'))->assertStatus(403);
        $this->getJson('/api/v1/data-historis', $this->masuk('relawan1'))->assertStatus(403);
    }

    public function test_koordinator_tidak_boleh_menulis(): void
    {
        $haul = $this->haulLalu();

        $this->postJson('/api/v1/data-historis', [
            'haul_id' => $haul->id, 'metrik' => 'uji', 'nilai' => 1,
        ], $this->masuk('koord1'))->assertStatus(403);

        $baris = DataHistoris::create(['haul_id' => $haul->id, 'metrik' => 'uji', 'nilai' => 1]);
        $this->patchJson("/api/v1/data-historis/{$baris->id}", ['nilai' => 2], $this->masuk('koord1'))
            ->assertStatus(403);
    }

    public function test_filter_haul_membatasi_daftar(): void
    {
        $haul = $this->haulLalu();
        DataHistoris::create(['haul_id' => $haul->id, 'metrik' => 'a', 'nilai' => 1]);
        DataHistoris::create(['haul_id' => Haul::aktif()->id, 'metrik' => 'b', 'nilai' => 2]);

        $respons = $this->getJson('/api/v1/data-historis?haul_id='.$haul->id, $this->masuk('admin'))->assertOk();
        $this->assertCount(1, $respons->json('data'));
        $this->assertSame('a', $respons->json('data.0.metrik'));
    }
}
