<?php

namespace Tests\Unit\Proyeksi;

use App\Actions\Parkir\HitungTerisiKp;
use App\Models\KantongParkir;
use App\Models\MutasiParkir;
use App\Models\Pengguna;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Str;
use Tests\TestCase;

/** Proyeksi terisi dihitung dari kejadian, bukan disimpan sebagai angka (docs/16). */
class HitungTerisiKpTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private function mutasi(KantongParkir $kp, string $arah, string $jenis, int $jumlah): void
    {
        $uuid = (string) Str::uuid();
        MutasiParkir::create([
            'id' => $uuid,
            'kantong_parkir_id' => $kp->id,
            'arah' => $arah,
            'jenis' => $jenis,
            'jumlah' => $jumlah,
            'fase' => 'kedatangan',
            'client_uuid' => $uuid,
            'waktu' => now(),
            'pengguna_id' => Pengguna::where('username', 'parkir1')->value('id'),
        ]);
    }

    public function test_terisi_adalah_selisih_masuk_dan_keluar(): void
    {
        $kp = KantongParkir::where('kode', 'KP-01')->firstOrFail();
        $this->mutasi($kp, 'masuk', 'r4', 50);
        $this->mutasi($kp, 'masuk', 'r4', 10);
        $this->mutasi($kp, 'keluar', 'r4', 10);
        $this->mutasi($kp, 'masuk', 'bus', 3);

        $terisi = app(HitungTerisiKp::class)($kp);

        $this->assertSame(['bus' => 3, 'r4' => 50, 'r2' => 0], $terisi);
        $this->assertSame(50, $kp->fresh()->terisi_r4);
    }

    public function test_dapat_dihitung_ulang_setelah_cache_dirusak(): void
    {
        $kp = KantongParkir::where('kode', 'KP-01')->firstOrFail();
        $this->mutasi($kp, 'masuk', 'r2', 25);
        app(HitungTerisiKp::class)($kp);

        // Simulasi cache menyimpang: kejadian yang menang, bukan cache (docs/16).
        $kp->forceFill(['terisi_r2' => 999])->save();
        app(HitungTerisiKp::class)($kp->fresh());

        $this->assertSame(25, $kp->fresh()->terisi_r2);
    }

    public function test_status_dan_persen_mengikuti_kapasitas(): void
    {
        $kp = KantongParkir::where('kode', 'KP-03')->firstOrFail();
        $kp->forceFill(['kap_bus' => 0, 'kap_r4' => 100, 'kap_r2' => 0])->save();

        $this->mutasi($kp, 'masuk', 'r4', 50);
        app(HitungTerisiKp::class)($kp);
        $this->assertSame(50, $kp->fresh()->persenTerisi());
        $this->assertSame('tersedia', $kp->fresh()->status());

        $this->mutasi($kp, 'masuk', 'r4', 30);
        app(HitungTerisiKp::class)($kp->fresh());
        $this->assertSame('hampir_penuh', $kp->fresh()->status());

        $this->mutasi($kp, 'masuk', 'r4', 20);
        app(HitungTerisiKp::class)($kp->fresh());
        $this->assertSame(100, $kp->fresh()->persenTerisi());
        $this->assertSame('penuh', $kp->fresh()->status());
    }
}
