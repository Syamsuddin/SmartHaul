<?php

namespace Tests\Feature;

use App\Models\Haul;
use App\Models\PoskoKesehatan;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Tests\TestCase;

/** Kriteria docs/23 § F-07 — kunjungan posko kesehatan, agregat per jam. */
class KesehatanTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private function posko(): PoskoKesehatan
    {
        return PoskoKesehatan::create([
            'haul_id' => Haul::aktif()->id,
            'nama' => 'Posko Kesehatan Gerbang Utara',
            'geom' => PoskoKesehatan::titikDariLatLng(-3.423, 114.853),
            'nakes' => 8,
            'ambulans' => 2,
        ]);
    }

    public function test_jam_dibulatkan_ke_awal_jam(): void
    {
        $posko = $this->posko();

        $this->postJson("/api/v1/posko-kesehatan/{$posko->id}/kunjungan", [
            'jam' => now()->setTime(10, 17)->toIso8601String(),
            'jumlah' => 12,
            'kategori_keluhan' => 'dehidrasi',
            'client_uuid' => (string) Str::uuid(),
        ], $this->masuk('admin'))->assertCreated();

        $jam = DB::table('kunjungan_kesehatan')->value('jam');
        $this->assertSame('10:00:00', Carbon::parse($jam)
            ->setTimezone(config('app.timezone'))->format('H:i:s'),
            'pencatatan per menit akan mendekati jejak kunjungan perorangan');
    }

    public function test_kunjungan_hari_ini_dijumlahkan_dan_dirujuk_ikut(): void
    {
        $posko = $this->posko();

        foreach ([[10, 12, 2], [11, 8, 1]] as [$jam, $jumlah, $dirujuk]) {
            $this->postJson("/api/v1/posko-kesehatan/{$posko->id}/kunjungan", [
                'jam' => now()->setTime($jam, 5)->toIso8601String(),
                'jumlah' => $jumlah,
                'dirujuk' => $dirujuk,
                'client_uuid' => (string) Str::uuid(),
            ], $this->masuk('admin'))->assertCreated();
        }

        $data = $this->getJson('/api/v1/posko-kesehatan', $this->masuk('parkir1'))->assertOk()->json('data.0');

        $this->assertSame(20, $data['kunjungan_hari_ini']);
        $this->assertSame(3, $data['dirujuk_hari_ini']);
    }

    public function test_dirujuk_melebihi_kunjungan_ditolak(): void
    {
        $posko = $this->posko();

        $this->postJson("/api/v1/posko-kesehatan/{$posko->id}/kunjungan", [
            'jam' => now()->toIso8601String(),
            'jumlah' => 3,
            'dirujuk' => 5,
            'client_uuid' => (string) Str::uuid(),
        ], $this->masuk('admin'))->assertStatus(422);
    }

    public function test_kunjungan_idempoten_per_client_uuid(): void
    {
        $posko = $this->posko();
        $isi = ['jam' => now()->toIso8601String(), 'jumlah' => 5, 'client_uuid' => (string) Str::uuid()];

        $this->postJson("/api/v1/posko-kesehatan/{$posko->id}/kunjungan", $isi, $this->masuk('admin'))->assertCreated();
        $this->postJson("/api/v1/posko-kesehatan/{$posko->id}/kunjungan", $isi, $this->masuk('admin'))->assertOk();

        $this->assertSame(1, DB::table('kunjungan_kesehatan')->count());
    }

    public function test_respons_tidak_memuat_field_perorangan(): void
    {
        $posko = $this->posko();

        $data = $this->getJson('/api/v1/posko-kesehatan', $this->masuk('admin'))->assertOk()->json('data.0');

        foreach (['nama_pasien', 'pasien', 'nik', 'diagnosis', 'keluhan'] as $kunci) {
            $this->assertArrayNotHasKey($kunci, $data, 'data kesehatan perorangan tidak pernah masuk sistem ini');
        }
    }

    public function test_hanya_petugas_kesehatan_atau_admin_yang_mencatat_kunjungan(): void
    {
        $posko = $this->posko();

        $this->postJson("/api/v1/posko-kesehatan/{$posko->id}/kunjungan", [
            'jam' => now()->toIso8601String(),
            'jumlah' => 5,
            'client_uuid' => (string) Str::uuid(),
        ], $this->masuk('koord1'))->assertForbidden();
    }
}
