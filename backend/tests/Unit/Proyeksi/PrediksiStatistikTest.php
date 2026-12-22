<?php

namespace Tests\Unit\Proyeksi;

use App\Actions\Ai\HitungPrediksi;
use App\Exceptions\GalatDomain;
use App\Models\DataHistoris;
use App\Models\Haul;
use App\Models\KantongParkir;
use App\Models\Prediksi;
use App\Services\Claude\ClaudePalsu;
use App\Services\Claude\TanyaClaude;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

/**
 * Kriteria docs/23 § F-13 F-14 — inti statistik prediksi.
 *
 * Yang diuji di sini bukan AI melainkan ARITMETIKANYA: median, rentang, dan
 * jaminan `rentang_bawah ≤ nilai ≤ rentang_atas`. Angka inilah yang dipakai
 * memesan nasi dan menyiapkan lahan, jadi ia harus benar tanpa bergantung pada
 * tersedianya layanan luar.
 */
class PrediksiStatistikTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private function claude(): ClaudePalsu
    {
        /** @var ClaudePalsu $claude */
        $claude = $this->app->make(TanyaClaude::class);

        return $claude;
    }

    private function haulLalu(int $ke): Haul
    {
        return Haul::create([
            'ke' => $ke,
            'nama' => 'Haul ke-'.$ke,
            'tanggal_puncak' => now()->subYears(24 - $ke)->toDateString(),
            'status' => 'selesai',
        ]);
    }

    private function kp(): KantongParkir
    {
        return KantongParkir::where('kode', '!=', '')->orderBy('kode')->firstOrFail();
    }

    public function test_tanpa_data_historis_menolak_dengan_409(): void
    {
        $this->expectException(GalatDomain::class);

        try {
            $this->app->make(HitungPrediksi::class)(Haul::aktif());
        } catch (GalatDomain $e) {
            $this->assertSame('data_historis_kurang', $e->kode);
            $this->assertSame(409, $e->status);

            throw $e;
        }
    }

    public function test_satu_haul_historis_menghasilkan_rentang_yang_melingkupi_nilai(): void
    {
        $kp = $this->kp();
        DataHistoris::create([
            'haul_id' => $this->haulLalu(22)->id,
            'metrik' => 'kp_r4_puncak',
            'objek_id' => $kp->id,
            'nilai' => 100,
        ]);

        $jumlah = $this->app->make(HitungPrediksi::class)(Haul::aktif());

        $this->assertSame(1, $jumlah);
        $prediksi = Prediksi::where('objek', 'kp_r4_puncak:'.$kp->kode)->firstOrFail();
        $this->assertSame('median_historis', $prediksi->metode);
        $this->assertSame(100.0, $prediksi->nilai);
        $this->assertSame(80.0, $prediksi->rentang_bawah);
        $this->assertSame(120.0, $prediksi->rentang_atas);
        $this->assertLessThanOrEqual($prediksi->nilai, $prediksi->rentang_bawah);
        $this->assertLessThanOrEqual($prediksi->rentang_atas, $prediksi->nilai);
    }

    public function test_beberapa_haul_memakai_median_dan_rentang_min_maks(): void
    {
        $kp = $this->kp();
        foreach ([[22, 80], [21, 140], [20, 100]] as [$ke, $nilai]) {
            DataHistoris::create([
                'haul_id' => $this->haulLalu($ke)->id,
                'metrik' => 'kp_r4_puncak',
                'objek_id' => $kp->id,
                'nilai' => $nilai,
            ]);
        }

        $this->app->make(HitungPrediksi::class)(Haul::aktif());

        $prediksi = Prediksi::where('objek', 'kp_r4_puncak:'.$kp->kode)->firstOrFail();
        // Median dari 80, 100, 140 adalah 100 — bukan rata-rata 106,67. Median dipilih
        // justru agar satu haul luar biasa tidak menyeret seluruh perencanaan.
        $this->assertSame(100.0, $prediksi->nilai);
        $this->assertSame(80.0, $prediksi->rentang_bawah);
        $this->assertSame(140.0, $prediksi->rentang_atas);
    }

    public function test_jumlah_haul_genap_memakai_rata_rata_dua_nilai_tengah(): void
    {
        foreach ([[22, 10], [21, 20], [20, 30], [19, 100]] as [$ke, $nilai]) {
            DataHistoris::create([
                'haul_id' => $this->haulLalu($ke)->id,
                'metrik' => 'porsi_dapur_puncak',
                'objek_id' => null,
                'nilai' => $nilai,
            ]);
        }

        $this->app->make(HitungPrediksi::class)(Haul::aktif());

        $prediksi = Prediksi::where('objek', 'porsi_dapur_puncak:total')->firstOrFail();
        $this->assertSame(25.0, $prediksi->nilai);
        $this->assertSame(10.0, $prediksi->rentang_bawah);
        $this->assertSame(100.0, $prediksi->rentang_atas);
    }

    public function test_ai_mati_tetap_menyimpan_angka_tanpa_penjelasan(): void
    {
        $this->claude()->matikan();
        DataHistoris::create([
            'haul_id' => $this->haulLalu(22)->id,
            'metrik' => 'kp_r4_puncak',
            'objek_id' => $this->kp()->id,
            'nilai' => 50,
        ]);

        $this->app->make(HitungPrediksi::class)(Haul::aktif());

        $prediksi = Prediksi::firstOrFail();
        $this->assertSame(50.0, $prediksi->nilai);
        $this->assertNull($prediksi->penjelasan_ai);
    }

    public function test_ai_tidak_boleh_mengubah_angka_hanya_menambah_penjelasan(): void
    {
        $kp = $this->kp();
        DataHistoris::create([
            'haul_id' => $this->haulLalu(22)->id,
            'metrik' => 'kp_r4_puncak',
            'objek_id' => $kp->id,
            'nilai' => 70,
        ]);

        // Model mengarang objek yang tidak diminta dan "mengoreksi" angka; keduanya
        // harus diabaikan. Inilah batas "AI hanya menjelaskan" (docs/01 § F-14).
        $this->claude()->balasJson([
            'kp_r4_puncak:'.$kp->kode => 'Siapkan sekitar 70 slot roda empat pada puncak haul.',
            'kp_r4_puncak:KARANGAN' => 'Objek yang tidak ada.',
            'nilai' => 999,
        ]);

        $this->app->make(HitungPrediksi::class)(Haul::aktif());

        $this->assertSame(1, Prediksi::count());
        $prediksi = Prediksi::firstOrFail();
        $this->assertSame(70.0, $prediksi->nilai);
        $this->assertStringContainsString('70 slot', (string) $prediksi->penjelasan_ai);
    }

    public function test_hitung_ulang_memperbarui_baris_yang_sama(): void
    {
        $kp = $this->kp();
        $haulLalu = $this->haulLalu(22);
        DataHistoris::create([
            'haul_id' => $haulLalu->id, 'metrik' => 'kp_r4_puncak',
            'objek_id' => $kp->id, 'nilai' => 60,
        ]);

        $this->app->make(HitungPrediksi::class)(Haul::aktif());
        DataHistoris::where('haul_id', $haulLalu->id)->update(['nilai' => 90]);
        $this->app->make(HitungPrediksi::class)(Haul::aktif());

        $this->assertSame(1, Prediksi::count());
        $this->assertSame(90.0, Prediksi::firstOrFail()->nilai);
    }
}
