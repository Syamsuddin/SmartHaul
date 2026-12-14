<?php

namespace Tests\Feature;

use App\Models\KantongParkir;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Str;
use Spectator\Spectator;
use Tests\TestCase;

/**
 * Gerbang kontrak (docs/27): tiap respons slice B1 divalidasi terhadap
 * ../kontrak/openapi.yaml. Kontrak menang; respons menyimpang = bug backend.
 */
class KontrakTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    protected function setUp(): void
    {
        parent::setUp();
        Spectator::using('openapi.yaml');
    }

    public function test_login_sesuai_kontrak(): void
    {
        $this->postJson('/api/v1/auth/login', [
            'login' => 'admin', 'password' => $this->sandiDemo(), 'perangkat' => 'uji',
        ])->assertValidRequest()->assertValidResponse(200);
    }

    public function test_login_salah_sesuai_kontrak(): void
    {
        $this->postJson('/api/v1/auth/login', [
            'login' => 'admin', 'password' => 'salah', 'perangkat' => 'uji',
        ])->assertValidRequest()->assertValidResponse(401);
    }

    public function test_me_sesuai_kontrak(): void
    {
        $this->getJson('/api/v1/me', $this->masuk('admin'))->assertValidResponse(200);
    }

    public function test_logout_sesuai_kontrak(): void
    {
        $this->postJson('/api/v1/auth/logout', [], $this->masuk('admin'))->assertValidResponse(204);
    }

    public function test_sync_pull_sesuai_kontrak(): void
    {
        $this->getJson('/api/v1/sync/pull?sejak=2000-01-01T00:00:00%2B08:00', $this->masuk('admin'))
            ->assertValidRequest()->assertValidResponse(200);
    }

    public function test_peta_sesuai_kontrak(): void
    {
        $this->getJson('/api/v1/peta?lapisan=posko,kantong_parkir', $this->masuk('admin'))
            ->assertValidRequest()->assertValidResponse(200);
    }

    public function test_snapshot_publik_sesuai_kontrak(): void
    {
        $this->getJson('/api/v1/publik/snapshot')->assertValidResponse(200);
    }

    public function test_daftar_kantong_parkir_sesuai_kontrak(): void
    {
        $this->getJson('/api/v1/kantong-parkir', $this->masuk('admin'))
            ->assertValidRequest()->assertValidResponse(200);
    }

    public function test_mutasi_parkir_sesuai_kontrak(): void
    {
        $kp = KantongParkir::where('kode', 'KP-01')->firstOrFail();

        $this->postJson("/api/v1/kantong-parkir/{$kp->id}/mutasi", [
            'arah' => 'masuk', 'jenis' => 'r4', 'jumlah' => 3,
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $this->masuk('parkir1'))->assertValidRequest()->assertValidResponse(201);
    }

    public function test_sync_push_sesuai_kontrak(): void
    {
        $kp = KantongParkir::where('kode', 'KP-01')->firstOrFail();

        $this->postJson('/api/v1/sync/push', [
            'perangkat_id' => 'hp-kontrak',
            'item' => [[
                'client_uuid' => (string) Str::uuid(),
                'jenis' => 'mutasi_parkir',
                'target_id' => $kp->id,
                'payload' => ['arah' => 'masuk', 'jenis' => 'r2', 'jumlah' => 5],
                'waktu' => now()->toIso8601String(),
            ]],
        ], $this->masuk('parkir1'))->assertValidRequest()->assertValidResponse(200);
    }

    public function test_rekap_kendaraan_sesuai_kontrak(): void
    {
        $this->getJson('/api/v1/rekap-kendaraan?kelompok=zona_stiker', $this->masuk('admin'))
            ->assertValidRequest()->assertValidResponse(200);
    }
}
