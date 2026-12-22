<?php

namespace Tests\Feature;

use App\Models\Dapur;
use App\Models\Haul;
use App\Models\Pengguna;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Str;
use Tests\TestCase;

/** Lapisan GeoJSON internal (kontrak GET /peta). */
class PetaTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    public function test_semua_lapisan_terbawa(): void
    {
        $fitur = collect($this->getJson('/api/v1/peta', $this->masuk('admin'))->assertOk()->json('features'));
        $perLapisan = $fitur->countBy('properties.lapisan');

        $this->assertSame(400, $perLapisan['posko']);
        $this->assertSame(164, $perLapisan['subposko']);
        $this->assertSame(74, $perLapisan['penginapan']);
        $this->assertSame(3, $perLapisan['kantong_parkir']);
    }

    public function test_lapisan_dapat_dipilih(): void
    {
        $fitur = collect($this->getJson('/api/v1/peta?lapisan=kantong_parkir,penginapan', $this->masuk('admin'))
            ->assertOk()->json('features'));

        $this->assertEqualsCanonicalizing(['kantong_parkir', 'penginapan'], $fitur->pluck('properties.lapisan')->unique()->all());
    }

    public function test_lapisan_tak_dikenal_diabaikan(): void
    {
        $this->getJson('/api/v1/peta?lapisan=entah-apa', $this->masuk('admin'))
            ->assertOk()->assertJsonCount(0, 'features');
    }

    public function test_setiap_fitur_punya_geometri_valid(): void
    {
        $fitur = $this->getJson('/api/v1/peta', $this->masuk('admin'))->assertOk()->json('features');

        foreach ($fitur as $f) {
            $this->assertNotNull($f['geometry'], 'fitur tanpa geometri tidak boleh dikirim');
            $this->assertContains($f['geometry']['type'], ['Point', 'LineString', 'Polygon']);
        }
    }

    public function test_status_kantong_parkir_tampil_untuk_komando(): void
    {
        $kp = collect($this->getJson('/api/v1/peta?lapisan=kantong_parkir', $this->masuk('admin'))
            ->json('features'))->first();

        $this->assertSame('tersedia', $kp['properties']['status']);
        $this->assertSame(0, $kp['properties']['persen_terisi']);
    }

    public function test_peta_butuh_token(): void
    {
        $this->getJson('/api/v1/peta')->assertStatus(401);
    }

    public function test_lapisan_dapur_tampil_dengan_kapasitas(): void
    {
        Dapur::create([
            'haul_id' => Haul::aktif()->id, 'nama' => 'Dapur Peta', 'kapasitas_porsi' => 2500,
            'geom' => Dapur::titikDariLatLng(-3.42, 114.86),
        ]);

        $fitur = $this->getJson('/api/v1/peta?lapisan=dapur', $this->masuk('admin'))->assertOk()->json('features');

        $this->assertCount(1, $fitur);
        $this->assertSame('dapur', $fitur[0]['properties']['lapisan']);
        $this->assertSame('Dapur Peta', $fitur[0]['properties']['nama']);
        $this->assertSame(2500, $fitur[0]['properties']['kapasitas_porsi']);
        $this->assertSame('Point', $fitur[0]['geometry']['type']);
    }

    public function test_lapisan_dapur_koordinator_mitra_hanya_organisasinya(): void
    {
        $org = Pengguna::where('username', 'koordmitra')->firstOrFail()->organisasi_id;
        $haul = Haul::aktif();
        Dapur::create(['haul_id' => $haul->id, 'nama' => 'Dapur Mitra', 'kapasitas_porsi' => 500, 'organisasi_id' => $org, 'geom' => Dapur::titikDariLatLng(-3.42, 114.86)]);
        Dapur::create(['haul_id' => $haul->id, 'nama' => 'Dapur Umum', 'kapasitas_porsi' => 900, 'geom' => Dapur::titikDariLatLng(-3.421, 114.861)]);

        $fitur = $this->getJson('/api/v1/peta?lapisan=dapur', $this->masuk('koordmitra'))->assertOk()->json('features');
        $this->assertCount(1, $fitur);
        $this->assertSame('Dapur Mitra', $fitur[0]['properties']['nama']);

        $this->assertCount(2, $this->getJson('/api/v1/peta?lapisan=dapur', $this->masuk('admin'))->assertOk()->json('features'));
    }

    public function test_lapisan_laporan_tanpa_data_pribadi_dan_hilang_setelah_selesai(): void
    {
        $kepala = $this->masuk('admin');
        $id = $this->postJson('/api/v1/laporan', [
            'jenis' => 'medis', 'deskripsi' => 'Jemaah pingsan.', 'pelapor_hp' => '081299998888',
            'lokasi_teks' => 'Shaf depan gerbang 3',
            'geom' => ['type' => 'Point', 'coordinates' => [114.856, -3.426]],
            'client_uuid' => (string) Str::uuid(), 'waktu' => now()->toIso8601String(),
        ], $kepala)->assertCreated()->json('id');

        $fitur = $this->getJson('/api/v1/peta?lapisan=laporan', $kepala)->assertOk()->json('features');
        $this->assertCount(1, $fitur);
        $this->assertSame(['lapisan', 'id', 'jenis', 'prioritas', 'status', 'lokasi_teks'], array_keys($fitur[0]['properties']));
        $this->assertStringNotContainsString('081299998888', json_encode($fitur));

        $this->patchJson("/api/v1/laporan/{$id}", ['status' => 'selesai'], $kepala)->assertOk();
        $this->getJson('/api/v1/peta?lapisan=laporan', $kepala)->assertOk()->assertJsonCount(0, 'features');
    }
}
