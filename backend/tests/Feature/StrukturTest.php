<?php

namespace Tests\Feature;

use App\Models\Haul;
use App\Models\Pengguna;
use App\Models\Posko;
use App\Models\RefDesaKelurahan;
use App\Models\RefKecamatan;
use App\Models\Subposko;
use App\Models\ZonaKoordinasi;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

/** Kriteria docs/23 § P1 — zona koordinasi, posko, subposko, organisasi, wilayah. */
class StrukturTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private const TITIK = ['type' => 'Point', 'coordinates' => [114.855, -3.425]];

    public function test_zona_per_haul_dengan_jumlah_posko(): void
    {
        $respons = $this->getJson('/api/v1/zona-koordinasi', $this->masuk('parkir1'))->assertOk();

        $this->assertCount(10, $respons->json('data'));
        $this->assertSame(400, collect($respons->json('data'))->sum('jumlah_posko'));

        $lain = $this->getJson('/api/v1/zona-koordinasi?haul_id='.Haul::aktif()->id, $this->masuk('admin'))->assertOk();
        $this->assertCount(10, $lain->json('data'));
    }

    public function test_admin_membuat_dan_mengubah_zona(): void
    {
        $haul = Haul::aktif();

        $id = $this->postJson('/api/v1/zona-koordinasi', [
            'haul_id' => $haul->id, 'nomor' => 12, 'nama' => 'Zona Uji', 'frekuensi_radio' => '147.100',
        ], $this->masuk('admin'))->assertCreated()->assertJsonPath('jumlah_posko', 0)->json('id');

        $this->postJson('/api/v1/zona-koordinasi', [
            'haul_id' => $haul->id, 'nomor' => 12, 'nama' => 'Nomor Kembar',
        ], $this->masuk('admin'))->assertStatus(422)->assertJsonPath('error.code', 'validasi');

        $this->patchJson("/api/v1/zona-koordinasi/{$id}", ['nama' => 'Zona Diubah'], $this->masuk('admin'))
            ->assertOk()->assertJsonPath('nama', 'Zona Diubah');

        $this->postJson('/api/v1/zona-koordinasi', [
            'haul_id' => $haul->id, 'nomor' => 13, 'nama' => 'Zona Koord',
        ], $this->masuk('koord1'))->assertStatus(403);
    }

    public function test_daftar_posko_terhalaman_dengan_hitungan(): void
    {
        $respons = $this->getJson('/api/v1/posko', $this->masuk('admin'))->assertOk();

        $this->assertSame(400, $respons->json('meta.total'));
        $this->assertCount(25, $respons->json('data'));
        $this->assertArrayHasKey('jumlah_subposko', $respons->json('data.0'));
        $this->assertArrayHasKey('jumlah_relawan_aktif', $respons->json('data.0'));
        $this->assertSame('Point', $respons->json('data.0.geom.type'));
    }

    public function test_admin_membuat_posko_dan_koordinator_hanya_di_zonanya(): void
    {
        $koord = Pengguna::where('username', 'koord1')->firstOrFail();
        $zonaLain = Pengguna::where('username', 'koord2')->firstOrFail()->zona_koordinasi_id;

        $this->postJson('/api/v1/posko', [
            'zona_koordinasi_id' => $koord->zona_koordinasi_id, 'nama' => 'Posko Koord', 'geom' => self::TITIK,
        ], $this->masuk('koord1'))->assertCreated()
            ->assertJsonPath('jumlah_subposko', 0)->assertJsonPath('jumlah_relawan_aktif', 0);

        $this->postJson('/api/v1/posko', [
            'zona_koordinasi_id' => $zonaLain, 'nama' => 'Posko Zona Lain', 'geom' => self::TITIK,
        ], $this->masuk('koord1'))->assertStatus(403)->assertJsonPath('error.code', 'di_luar_lingkup');

        $this->postJson('/api/v1/posko', [
            'zona_koordinasi_id' => $koord->zona_koordinasi_id, 'nama' => 'Posko Admin', 'geom' => self::TITIK,
        ], $this->masuk('admin'))->assertCreated();
    }

    public function test_geom_posko_di_luar_kalsel_ditolak(): void
    {
        $this->postJson('/api/v1/posko', [
            'zona_koordinasi_id' => ZonaKoordinasi::value('id'),
            'nama' => 'Posko Luar', 'geom' => ['type' => 'Point', 'coordinates' => [120.0, -3.4]],
        ], $this->masuk('admin'))->assertStatus(422)->assertJsonPath('error.code', 'validasi');
    }

    public function test_ubah_posko_dan_nonaktifkan(): void
    {
        $posko = Posko::firstOrFail();

        $this->patchJson("/api/v1/posko/{$posko->id}", ['aktif' => false, 'nama' => 'Posko Tutup'], $this->masuk('admin'))
            ->assertOk()->assertJsonPath('aktif', false)->assertJsonPath('nama', 'Posko Tutup');

        $zonaKoord = Pengguna::where('username', 'koord1')->firstOrFail()->zona_koordinasi_id;
        $poskoSendiri = Posko::where('zona_koordinasi_id', $zonaKoord)->firstOrFail();
        $this->patchJson("/api/v1/posko/{$poskoSendiri->id}", ['nama' => 'Ubah Koord'], $this->masuk('koord1'))
            ->assertOk()->assertJsonPath('nama', 'Ubah Koord');
    }

    public function test_daftar_subposko_dan_filter_posko(): void
    {
        $respons = $this->getJson('/api/v1/subposko', $this->masuk('admin'))->assertOk();
        $this->assertSame(164, $respons->json('meta.total'));

        $poskoId = Subposko::value('posko_id');
        $filter = $this->getJson("/api/v1/subposko?posko_id={$poskoId}", $this->masuk('admin'))->assertOk();
        $this->assertSame(Subposko::where('posko_id', $poskoId)->count(), $filter->json('meta.total'));
    }

    public function test_subposko_mewarisi_zona_posko_dan_memetakan_wilayah(): void
    {
        $posko = Posko::firstOrFail();
        $kecamatan = RefKecamatan::create(['kode' => '63.03.99', 'nama' => 'Kecamatan Uji']);
        $desa = RefDesaKelurahan::create(['ref_kecamatan_id' => $kecamatan->id, 'kode' => '63.03.99.2001', 'nama' => 'Desa Uji']);

        $respons = $this->postJson('/api/v1/subposko', [
            'posko_id' => $posko->id, 'nama' => 'Subposko Uji',
            'kecamatan_id' => $kecamatan->id, 'desa_id' => $desa->id,
        ], $this->masuk('admin'))->assertCreated();

        $this->assertSame($kecamatan->id, $respons->json('kecamatan_id'));
        $this->assertSame($desa->id, $respons->json('desa_id'));
        $this->assertSame($posko->zona_koordinasi_id, $respons->json('zona_koordinasi_id'));

        $this->patchJson('/api/v1/subposko/'.$respons->json('id'), ['aktif' => false], $this->masuk('admin'))
            ->assertOk()->assertJsonPath('aktif', false);
    }

    public function test_organisasi_mengikuti_lingkup_pembaca(): void
    {
        $this->postJson('/api/v1/organisasi', ['nama' => 'Kontingen Uji', 'jenis' => 'kontingen'], $this->masuk('admin'))
            ->assertCreated();

        $this->assertSame(2, $this->getJson('/api/v1/organisasi', $this->masuk('admin'))->assertOk()->json('meta.total'));
        $this->assertSame(2, $this->getJson('/api/v1/organisasi', $this->masuk('koord1'))->assertOk()->json('meta.total'));

        $mitra = $this->getJson('/api/v1/organisasi', $this->masuk('koordmitra'))->assertOk();
        $this->assertSame(1, $mitra->json('meta.total'));
        $this->assertSame('Satlantas Polres Banjar', $mitra->json('data.0.nama'));

        $this->getJson('/api/v1/organisasi', $this->masuk('parkir1'))->assertStatus(403);
    }

    public function test_tulis_organisasi_hanya_admin(): void
    {
        $this->postJson('/api/v1/organisasi', ['nama' => 'Mitra Koord', 'jenis' => 'mitra'], $this->masuk('koordmitra'))
            ->assertStatus(403);

        $id = $this->getJson('/api/v1/organisasi', $this->masuk('admin'))->json('data.0.id');
        $this->patchJson("/api/v1/organisasi/{$id}", ['aktif' => false], $this->masuk('admin'))
            ->assertOk()->assertJsonPath('aktif', false);
    }

    public function test_wilayah_master_dengan_filter_kecamatan(): void
    {
        $kecamatan = RefKecamatan::create(['kode' => '63.03.01', 'nama' => 'Martapura']);
        $lain = RefKecamatan::create(['kode' => '63.03.02', 'nama' => 'Beruntung Baru']);
        RefDesaKelurahan::create(['ref_kecamatan_id' => $kecamatan->id, 'kode' => '63.03.01.2001', 'nama' => 'Dalam']);
        RefDesaKelurahan::create(['ref_kecamatan_id' => $lain->id, 'kode' => '63.03.02.2001', 'nama' => 'Luar']);

        $semua = $this->getJson('/api/v1/wilayah', $this->masuk('parkir1'))->assertOk();
        $this->assertCount(2, $semua->json('kecamatan'));
        $this->assertCount(2, $semua->json('desa'));
        $this->assertNull($semua->json('kecamatan.0.kecamatan_id'));

        $filter = $this->getJson("/api/v1/wilayah?kecamatan_id={$kecamatan->id}", $this->masuk('admin'))->assertOk();
        $this->assertCount(1, $filter->json('desa'));
        $this->assertSame($kecamatan->id, $filter->json('desa.0.kecamatan_id'));

        $cari = $this->getJson('/api/v1/wilayah?q=martapura', $this->masuk('admin'))->assertOk();
        $this->assertCount(1, $cari->json('kecamatan'));
    }
}
