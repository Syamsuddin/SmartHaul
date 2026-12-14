<?php

namespace Tests\Feature;

use App\Models\KantongParkir;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

/** Kriteria docs/23 § F-17 — pull delta untuk lingkup pengguna. */
class SyncTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private function pull(string $username, string $sejak = '2000-01-01T00:00:00+08:00'): array
    {
        return $this->getJson('/api/v1/sync/pull?sejak='.urlencode($sejak), $this->masuk($username))
            ->assertOk()->json();
    }

    public function test_pull_awal_membawa_data_acuan(): void
    {
        $data = $this->pull('admin');

        $this->assertSame(400, count($data['posko']));
        $this->assertSame(164, count($data['subposko']));
        $this->assertSame(3, count($data['kantong_parkir']));
        $this->assertSame(3, count($data['zona_stiker']));
        $this->assertSame(23, $data['haul']['ke']);
        $this->assertSame('kedatangan', $data['haul']['fase_aktif']);
    }

    public function test_pull_delta_hanya_membawa_yang_berubah(): void
    {
        $sebelum = now()->addSecond()->toIso8601String();
        $this->travel(2)->seconds();
        KantongParkir::where('kode', 'KP-01')->firstOrFail()->update(['nama' => 'KP Diubah']);

        $data = $this->pull('admin', $sebelum);

        $this->assertSame(0, count($data['posko']), 'posko tidak berubah');
        $this->assertSame(1, count($data['kantong_parkir']));
        $this->assertSame('KP Diubah', $data['kantong_parkir'][0]['nama']);
    }

    public function test_server_time_memakai_zona_wita(): void
    {
        $data = $this->pull('admin');

        $this->assertStringEndsWith('+08:00', $data['server_time'], 'ISO-8601 ber-offset WITA (KONTRAK)');
    }

    public function test_pull_butuh_parameter_sejak(): void
    {
        $this->getJson('/api/v1/sync/pull', $this->masuk('admin'))
            ->assertStatus(422)->assertJsonPath('error.code', 'validasi');
    }

    public function test_relawan_hanya_menerima_lingkupnya(): void
    {
        $data = $this->pull('relawan1');

        $this->assertSame(0, count($data['penugasan']), 'belum ada penugasan untuk relawan demo');
        $this->assertSame(3, count($data['kantong_parkir']), 'data acuan tetap dikirim');
    }

    public function test_geometri_kantong_parkir_terbawa_sebagai_geojson(): void
    {
        $data = $this->pull('admin');
        $kp = collect($data['kantong_parkir'])->firstWhere('kode', 'KP-01');

        $this->assertSame('Point', $kp['titik']['type']);
        $this->assertGreaterThan(100, $kp['titik']['coordinates'][0], 'bujur Kalsel ~114');
        $this->assertLessThan(0, $kp['titik']['coordinates'][1], 'lintang selatan negatif');
        $this->assertSame(['bus' => 0, 'r4' => 0, 'r2' => 0], $kp['terisi'], 'proyeksi awal nol');
    }
}
