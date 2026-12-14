<?php

namespace Tests\Feature;

use App\Models\DataHistoris;
use App\Models\Haul;
use App\Models\PemakaianAi;
use App\Models\Pengguna;
use App\Models\Prediksi;
use App\Models\RingkasanAi;
use App\Services\Claude\ClaudePalsu;
use App\Services\Claude\TanyaClaude;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

/** Kriteria docs/23 § F-13 F-14 — ringkasan AI dan prediksi lewat endpoint komando. */
class AiTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private function claude(): ClaudePalsu
    {
        /** @var ClaudePalsu $claude */
        $claude = $this->app->make(TanyaClaude::class);

        return $claude;
    }

    private function ringkasanPalsu(): void
    {
        $this->claude()->balasJson([
            'isi' => 'Beban parkir masih di bawah separuh kapasitas; laporan medis meningkat tipis.',
            'rekomendasi' => [
                ['teks' => 'Tambah petugas di KP-01 menjelang puncak.', 'modul' => 'parkir', 'objek_id' => null],
                ['teks' => 'Siapkan tandu cadangan di posko kesehatan.', 'modul' => 'kesehatan'],
            ],
        ]);
    }

    public function test_minta_ringkasan_dijawab_202_dan_job_menyelesaikannya(): void
    {
        $this->ringkasanPalsu();

        $respons = $this->postJson('/api/v1/ai/ringkasan', ['lingkup' => 'semua'], $this->masuk('admin'))
            ->assertStatus(202);

        $ringkasan = RingkasanAi::findOrFail($respons->json('id'));
        $this->assertSame('selesai', $ringkasan->status);
        $this->assertGreaterThanOrEqual(1, count($ringkasan->rekomendasi));
        $this->assertSame('parkir', $ringkasan->rekomendasi[0]['modul']);
        $this->assertNotNull($ringkasan->periode_mulai);
        $this->assertSame(1, PemakaianAi::where('fitur', 'ringkasan')->count());
        $this->assertGreaterThan(0, (float) PemakaianAi::where('fitur', 'ringkasan')->value('biaya_usd'));
    }

    public function test_rekomendasi_dengan_objek_id_bukan_uuid_dibuang(): void
    {
        $this->claude()->balasJson([
            'isi' => 'Ringkasan.',
            'rekomendasi' => [
                ['teks' => 'Periksa KP-07.', 'modul' => 'parkir', 'objek_id' => 'KP-07'],
                ['teks' => '', 'modul' => 'parkir'],
            ],
        ]);

        $respons = $this->postJson('/api/v1/ai/ringkasan', ['lingkup' => 'semua'], $this->masuk('admin'))
            ->assertStatus(202);

        $rekomendasi = RingkasanAi::findOrFail($respons->json('id'))->rekomendasi;
        $this->assertCount(1, $rekomendasi);
        $this->assertArrayNotHasKey('objek_id', $rekomendasi[0]);
    }

    public function test_ai_mati_menjadikan_ringkasan_gagal_bukan_500(): void
    {
        $this->claude()->matikan();

        $respons = $this->postJson('/api/v1/ai/ringkasan', ['lingkup' => 'semua'], $this->masuk('admin'))
            ->assertStatus(202);

        $this->assertSame('gagal', RingkasanAi::findOrFail($respons->json('id'))->status);
    }

    public function test_batas_biaya_harian_menolak_permintaan_ringkasan_dengan_503(): void
    {
        PemakaianAi::create(['fitur' => 'ringkasan', 'biaya_usd' => (float) config('ai.batas_biaya_harian_usd')]);
        $this->ringkasanPalsu();

        $this->postJson('/api/v1/ai/ringkasan', ['lingkup' => 'semua'], $this->masuk('admin'))
            ->assertStatus(503)
            ->assertJsonPath('error.code', 'ai_tidak_tersedia');

        // Tidak ada baris antre yang ditinggalkan: permintaannya memang ditolak.
        $this->assertSame(0, RingkasanAi::count());
        $this->assertSame([], $this->claude()->panggilan);
    }

    public function test_koordinator_tidak_boleh_meminta_ringkasan_semua_zona(): void
    {
        $this->postJson('/api/v1/ai/ringkasan', ['lingkup' => 'semua'], $this->masuk('koord1'))
            ->assertStatus(403)
            ->assertJsonPath('error.code', 'di_luar_lingkup');

        $this->assertSame(0, RingkasanAi::count());
    }

    public function test_koordinator_tidak_boleh_meminta_ringkasan_zona_lain(): void
    {
        $lain = Pengguna::where('username', 'koord2')->firstOrFail();

        $this->postJson(
            '/api/v1/ai/ringkasan',
            ['lingkup' => 'zona_koordinasi', 'lingkup_id' => $lain->zona_koordinasi_id],
            $this->masuk('koord1'),
        )->assertStatus(403);
    }

    public function test_koordinator_hanya_membaca_ringkasan_lingkupnya(): void
    {
        $koord = Pengguna::where('username', 'koord1')->firstOrFail();
        $lain = Pengguna::where('username', 'koord2')->firstOrFail();
        $haul = Haul::aktif();

        RingkasanAi::create(['haul_id' => $haul->id, 'lingkup' => 'semua', 'status' => 'selesai', 'isi' => 'pusat']);
        RingkasanAi::create(['haul_id' => $haul->id, 'lingkup' => 'zona_koordinasi', 'lingkup_id' => $lain->zona_koordinasi_id, 'status' => 'selesai', 'isi' => 'zona lain']);
        RingkasanAi::create(['haul_id' => $haul->id, 'lingkup' => 'zona_koordinasi', 'lingkup_id' => $koord->zona_koordinasi_id, 'status' => 'selesai', 'isi' => 'zona saya']);

        $isi = $this->getJson('/api/v1/ai/ringkasan', $this->masuk('koord1'))->assertOk()->json('data');

        $this->assertCount(1, $isi);
        $this->assertSame('zona saya', $isi[0]['isi']);
    }

    public function test_relawan_tidak_boleh_membaca_ringkasan(): void
    {
        $this->getJson('/api/v1/ai/ringkasan', $this->masuk('relawan1'))->assertStatus(403);
    }

    public function test_prediksi_tanpa_data_historis_ditolak_409(): void
    {
        $this->postJson('/api/v1/prediksi', [], $this->masuk('admin'))
            ->assertStatus(409)
            ->assertJsonPath('error.code', 'data_historis_kurang');
    }

    public function test_prediksi_dengan_satu_haul_historis_menulis_baris_per_objek(): void
    {
        $this->siapkanHistoris();
        $this->claude()->balasJson([]);

        $this->postJson('/api/v1/prediksi', [], $this->masuk('admin'))->assertStatus(202);

        $data = $this->getJson('/api/v1/prediksi', $this->masuk('admin'))->assertOk()->json('data');

        $this->assertNotEmpty($data);
        foreach ($data as $satu) {
            $this->assertSame('median_historis', $satu['metode']);
            $this->assertLessThanOrEqual($satu['nilai'], $satu['rentang_bawah']);
            $this->assertLessThanOrEqual($satu['rentang_atas'], $satu['nilai']);
        }
    }

    public function test_hanya_admin_yang_boleh_menghitung_ulang_prediksi(): void
    {
        $this->siapkanHistoris();

        $this->postJson('/api/v1/prediksi', [], $this->masuk('koord1'))->assertStatus(403);
        $this->assertSame(0, Prediksi::count());

        // Membaca tetap boleh bagi koordinator.
        $this->getJson('/api/v1/prediksi', $this->masuk('koord1'))->assertOk();
    }

    private function siapkanHistoris(): void
    {
        $haulLalu = Haul::create([
            'ke' => 22,
            'nama' => 'Haul ke-22',
            'tanggal_puncak' => now()->subYear()->toDateString(),
            'status' => 'selesai',
        ]);

        DataHistoris::create([
            'haul_id' => $haulLalu->id,
            'metrik' => 'porsi_dapur_puncak',
            'objek_id' => null,
            'nilai' => 12000,
        ]);
    }
}
