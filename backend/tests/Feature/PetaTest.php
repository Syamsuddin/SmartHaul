<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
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
}
