<?php

namespace Tests\Feature;

use App\Models\Dapur;
use App\Models\Haul;
use App\Models\Pengguna;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Tests\TestCase;

/** Kriteria docs/23 § F-04 — dapur umum dan produksinya. */
class DapurTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private function dapur(): Dapur
    {
        return Dapur::create([
            'haul_id' => Haul::aktif()->id,
            'nama' => 'Dapur Umum Sekumpul',
            'kapasitas_porsi' => 5000,
            'geom' => Dapur::titikDariLatLng(-3.42, 114.86),
        ]);
    }

    public function test_porsi_hari_ini_dijumlahkan_dari_dua_kejadian(): void
    {
        $dapur = $this->dapur();

        $this->postJson("/api/v1/dapur/{$dapur->id}/produksi", [
            'porsi_masak' => 500,
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $this->masuk('dapur1'))->assertCreated();

        $respons = $this->postJson("/api/v1/dapur/{$dapur->id}/produksi", [
            'porsi_salur' => 300,
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $this->masuk('dapur1'))->assertCreated();

        $this->assertSame(500, $respons->json('porsi_masak_hari_ini'));
        $this->assertSame(300, $respons->json('porsi_salur_hari_ini'));
        $this->assertSame(2, DB::table('produksi_dapur')->count());
    }

    public function test_produksi_kemarin_tidak_terbawa_ke_hari_ini(): void
    {
        $dapur = $this->dapur();

        DB::table('produksi_dapur')->insert([
            'id' => (string) Str::uuid(),
            'dapur_id' => $dapur->id,
            'porsi_masak' => 9000,
            'porsi_salur' => 9000,
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->subDay(),
            'pengguna_id' => Pengguna::where('username', 'admin')->value('id'),
        ]);

        $data = $this->getJson('/api/v1/dapur', $this->masuk('admin'))->assertOk()->json('data.0');

        $this->assertSame(0, $data['porsi_masak_hari_ini'], '"hari ini" bergeser tiap tengah malam');
        $this->assertSame(0, $data['porsi_salur_hari_ini']);
    }

    public function test_produksi_idempoten_per_client_uuid(): void
    {
        $dapur = $this->dapur();
        $isi = ['porsi_masak' => 250, 'client_uuid' => (string) Str::uuid(), 'waktu' => now()->toIso8601String()];

        $this->postJson("/api/v1/dapur/{$dapur->id}/produksi", $isi, $this->masuk('dapur1'))->assertCreated();
        $kedua = $this->postJson("/api/v1/dapur/{$dapur->id}/produksi", $isi, $this->masuk('dapur1'))->assertOk();

        $this->assertSame(250, $kedua->json('porsi_masak_hari_ini'));
        $this->assertSame(1, DB::table('produksi_dapur')->count());
    }

    public function test_kejadian_tanpa_porsi_ditolak(): void
    {
        $dapur = $this->dapur();

        $this->postJson("/api/v1/dapur/{$dapur->id}/produksi", [
            'porsi_masak' => 0,
            'porsi_salur' => 0,
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $this->masuk('dapur1'))->assertStatus(422);
    }

    public function test_hanya_petugas_dapur_atau_admin_yang_mencatat_produksi(): void
    {
        $dapur = $this->dapur();

        $this->postJson("/api/v1/dapur/{$dapur->id}/produksi", [
            'porsi_masak' => 100,
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $this->masuk('parkir1'))->assertForbidden();
    }
}
