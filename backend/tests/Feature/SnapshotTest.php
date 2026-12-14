<?php

namespace Tests\Feature;

use App\Actions\Publik\BangunSnapshot;
use App\Models\KantongParkir;
use App\Models\Pengguna;
use App\Models\Pengumuman;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Cache;
use Tests\TestCase;

/** Kriteria docs/23 § F-10 (bagian snapshot) — dokumen publik ber-cache. */
class SnapshotTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    public function test_snapshot_terbuka_tanpa_token(): void
    {
        // Interval dapat dikonfigurasi (config/smarthaul.php) dan phpunit.xml tidak
        // memakukannya, jadi tes memakukannya sendiri agar asersi header tetap sahih.
        config(['smarthaul.snapshot_interval_detik' => 30]);

        $respons = $this->getJson('/api/v1/publik/snapshot')->assertOk();

        $this->assertSame(23, $respons->json('haul.ke'));
        $this->assertSame('kedatangan', $respons->json('haul.fase_aktif'));
        $this->assertCount(3, $respons->json('zona_stiker'));
        $this->assertCount(3, $respons->json('kantong_parkir'));
    }

    public function test_memuat_638_titik_dari_seeder_tim_induk(): void
    {
        $fitur = $this->getJson('/api/v1/publik/snapshot')->assertOk()->json('titik.features');

        $this->assertCount(638, $fitur, '400 posko + 164 subposko + 74 penginapan');
        $this->assertSame('FeatureCollection', $this->getJson('/api/v1/publik/snapshot')->json('titik.type'));
    }

    public function test_cache_control_sesuai_kontrak(): void
    {
        $respons = $this->getJson('/api/v1/publik/snapshot')->assertOk();
        $header = $respons->headers->get('Cache-Control');

        $this->assertStringContainsString('public', $header);
        $this->assertStringContainsString('max-age=30', $header);
        $this->assertStringContainsString('s-maxage=60', $header);
    }

    public function test_dilayani_dari_cache_bukan_basis_data(): void
    {
        $this->getJson('/api/v1/publik/snapshot')->assertOk();
        $this->assertNotNull(Cache::get(BangunSnapshot::KUNCI_CACHE));

        // Perubahan data tidak terlihat sampai snapshot dibangun ulang — itu memang
        // kontraknya: jemaah membaca cache, bukan basis data (docs/08).
        KantongParkir::where('kode', 'KP-01')->update(['nama' => 'Nama Baru']);
        $this->assertSame('Kantong Parkir Demo Biru', $this->getJson('/api/v1/publik/snapshot')->json('kantong_parkir.0.nama'));

        $this->artisan('publik:snapshot')->assertSuccessful();
        $this->assertSame('Nama Baru', $this->getJson('/api/v1/publik/snapshot')->json('kantong_parkir.0.nama'));
    }

    public function test_status_kantong_parkir_ikut_terbit(): void
    {
        $kp = KantongParkir::where('kode', 'KP-01')->firstOrFail();
        $kp->forceFill(['kap_bus' => 0, 'kap_r4' => 10, 'kap_r2' => 0, 'terisi_r4' => 10])->save();

        $this->artisan('publik:snapshot')->assertSuccessful();

        $this->assertSame('penuh', $this->getJson('/api/v1/publik/snapshot')->json('kantong_parkir.0.status'));
    }

    public function test_hanya_pengumuman_publik_yang_terbit_ikut(): void
    {
        $kp = KantongParkir::where('kode', 'KP-01')->firstOrFail();
        $pengguna = Pengguna::where('username', 'admin')->firstOrFail();

        Pengumuman::create(['haul_id' => $kp->haul_id, 'judul' => 'Untuk jemaah', 'isi' => 'Isi publik',
            'sasaran' => 'publik', 'status' => 'terbit', 'terbit_at' => now(), 'pengguna_id' => $pengguna->id]);
        Pengumuman::create(['haul_id' => $kp->haul_id, 'judul' => 'Draf internal', 'isi' => 'Jangan tampil',
            'sasaran' => 'publik', 'status' => 'draf', 'pengguna_id' => $pengguna->id]);
        Pengumuman::create(['haul_id' => $kp->haul_id, 'judul' => 'Hanya petugas', 'isi' => 'Jangan tampil',
            'sasaran' => 'semua_petugas', 'status' => 'terbit', 'terbit_at' => now(), 'pengguna_id' => $pengguna->id]);

        $this->artisan('publik:snapshot')->assertSuccessful();
        $pengumuman = $this->getJson('/api/v1/publik/snapshot')->json('pengumuman');

        $this->assertCount(1, $pengumuman);
        $this->assertSame('Untuk jemaah', $pengumuman[0]['judul']);
    }

    public function test_dibangun_sinkron_bila_cache_kosong(): void
    {
        Cache::forget(BangunSnapshot::KUNCI_CACHE);

        $this->getJson('/api/v1/publik/snapshot')->assertOk()->assertJsonPath('haul.ke', 23);
    }
}
