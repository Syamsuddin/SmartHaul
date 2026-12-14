<?php

namespace Tests\Feature;

use App\Models\Haul;
use App\Models\Laporan;
use App\Models\Pengguna;
use App\Models\Posko;
use App\Models\Relawan;
use App\Support\Nik;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Tests\TestCase;

/** Kriteria docs/23 § F-11 — dasbor berlingkup dan rekap. */
class DasborTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private function poskoZona(string $akun): Posko
    {
        $zona = Pengguna::where('username', $akun)->firstOrFail()->zona_koordinasi_id;

        return Posko::where('zona_koordinasi_id', $zona)->firstOrFail();
    }

    private function laporan(string $akunZona, int $menitKeTugas): Laporan
    {
        $uuid = (string) Str::uuid();
        $dibuat = now()->subMinutes($menitKeTugas + 5);

        return Laporan::create([
            'id' => $uuid,
            'haul_id' => Haul::aktif()->id,
            'jenis' => 'insiden',
            'deskripsi' => 'Laporan uji dasbor.',
            'status' => 'ditugaskan',
            'posko_id' => $this->poskoZona($akunZona)->id,
            'client_uuid' => $uuid,
            'dibuat_at' => $dibuat,
            'ditugaskan_at' => $dibuat->copy()->addMinutes($menitKeTugas),
        ]);
    }

    public function test_dasbor_koordinator_hanya_menghitung_zonanya(): void
    {
        $this->laporan('koord1', 10);
        $this->laporan('koord1', 20);
        $this->laporan('koord2', 30);

        $zonaA = $this->getJson('/api/v1/dasbor', $this->masuk('koord1'))->assertOk()->json();
        $semua = $this->getJson('/api/v1/dasbor', $this->masuk('admin'))->assertOk()->json();

        $this->assertSame(2, $zonaA['laporan']['ditugaskan'], 'dasbor zona A tidak boleh memuat laporan zona B');
        $this->assertSame(3, $semua['laporan']['ditugaskan']);
    }

    public function test_median_menit_ke_tugas_dihitung_dari_selisih_waktu(): void
    {
        $this->laporan('koord1', 10);
        $this->laporan('koord1', 20);
        $this->laporan('koord1', 60);

        $dasbor = $this->getJson('/api/v1/dasbor', $this->masuk('koord1'))->assertOk()->json();

        // Median dari 10, 20, 60 adalah 20 — rata-ratanya 30, dan satu laporan yang
        // tergeletak lama akan menarik rata-rata sampai angkanya tak bermakna.
        $this->assertEqualsWithDelta(20.0, $dasbor['laporan']['median_menit_ke_tugas'], 0.6);
    }

    public function test_median_null_bila_belum_ada_laporan_yang_ditugaskan(): void
    {
        $dasbor = $this->getJson('/api/v1/dasbor', $this->masuk('koord1'))->assertOk()->json();

        $this->assertNull($dasbor['laporan']['median_menit_ke_tugas']);
    }

    public function test_petugas_dan_relawan_tidak_boleh_membuka_dasbor(): void
    {
        $this->getJson('/api/v1/dasbor', $this->masuk('parkir1'))->assertForbidden();
        $this->getJson('/api/v1/dasbor', $this->masuk('relawan1'))->assertForbidden();
    }

    public function test_rekap_zona_koordinasi_memulangkan_sepuluh_baris(): void
    {
        $rekap = $this->getJson('/api/v1/laporan/rekap?kelompok=zona_koordinasi', $this->masuk('admin'))
            ->assertOk()->json();

        $this->assertSame('zona_koordinasi', $rekap['kelompok']);
        // Seeder Tim Induk memuat 10 zona koordinasi.
        $this->assertCount(10, $rekap['baris']);
        $this->assertArrayHasKey('relawan_aktif', $rekap['baris'][0]);
        $this->assertArrayHasKey('label', $rekap['baris'][0]);
    }

    public function test_rekap_koordinator_hanya_zonanya_sendiri(): void
    {
        $rekap = $this->getJson('/api/v1/laporan/rekap?kelompok=zona_koordinasi', $this->masuk('koord1'))
            ->assertOk()->json();

        $this->assertCount(1, $rekap['baris']);
    }

    public function test_rekap_xlsx_memulangkan_berkas_spreadsheet(): void
    {
        $respons = $this->get('/api/v1/laporan/rekap?kelompok=zona_koordinasi&format=xlsx', $this->masuk('admin'))
            ->assertOk();

        $this->assertStringContainsString(
            'spreadsheetml.sheet',
            (string) $respons->headers->get('Content-Type'),
        );

        // Berkas xlsx adalah arsip zip: dua byte pertamanya PK.
        $isi = $respons->streamedContent();
        $this->assertStringStartsWith('PK', $isi);
        $this->assertGreaterThan(1000, strlen($isi));
    }

    public function test_rekap_menghitung_relawan_lewat_penugasan_di_poskonya(): void
    {
        $relawan = Relawan::create([
            'nama_lengkap' => 'Relawan Rekap',
            'nik' => '6303010101900071',
            'nik_hash' => Nik::hash('6303010101900071'),
            'qr_token' => Str::random(32),
            'status_keanggotaan' => 'aktif',
        ]);
        $posko = $this->poskoZona('koord1');
        DB::table('penugasan')->insert([
            'id' => (string) Str::uuid(),
            'relawan_id' => $relawan->id,
            'haul_id' => Haul::aktif()->id,
            'posko_id' => $posko->id,
            'status' => 'aktif',
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        $rekap = $this->getJson('/api/v1/laporan/rekap?kelompok=zona_koordinasi', $this->masuk('koord1'))
            ->assertOk()->json();

        $this->assertSame(1, $rekap['baris'][0]['relawan_aktif']);
        $this->assertSame(1, $rekap['baris'][0]['penugasan_aktif']);
    }
}
