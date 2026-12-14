<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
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
}
