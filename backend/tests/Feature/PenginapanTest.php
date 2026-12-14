<?php

namespace Tests\Feature;

use App\Actions\Publik\BangunSnapshot;
use App\Models\Haul;
use App\Models\Pengguna;
use App\Models\Penginapan;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Cache;
use Tests\TestCase;

/** Kriteria docs/23 § F-08 — penginapan dan statusnya di snapshot publik. */
class PenginapanTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private function penginapan(): Penginapan
    {
        return Penginapan::create([
            'haul_id' => Haul::aktif()->id,
            'nama' => 'Rumah Singgah Sekumpul',
            'geom' => Penginapan::titikDariLatLng(-3.425, 114.857),
            'kapasitas' => 120,
            'kategori' => 'rumah warga',
            'kontak' => '081200000111',
        ]);
    }

    private function snapshot(): array
    {
        Cache::forget(BangunSnapshot::KUNCI_CACHE);

        return app(BangunSnapshot::class)();
    }

    public function test_status_penuh_tampil_di_snapshot(): void
    {
        $penginapan = $this->penginapan();

        $this->patchJson("/api/v1/penginapan/{$penginapan->id}", ['status' => 'penuh'], $this->masuk('admin'))
            ->assertOk()
            ->assertJsonPath('status', 'penuh');

        $di = collect($this->snapshot()['penginapan'])->firstWhere('nama', 'Rumah Singgah Sekumpul');
        $this->assertSame('penuh', $di['status']);
    }

    public function test_snapshot_tidak_memuat_kontak_pemilik(): void
    {
        $this->penginapan();

        $di = collect($this->snapshot()['penginapan'])->firstWhere('nama', 'Rumah Singgah Sekumpul');

        $this->assertArrayNotHasKey('kontak', $di, 'snapshot dibaca tanpa token oleh siapa pun');
        $this->assertStringNotContainsString('081200000111', json_encode($this->snapshot()));
    }

    public function test_peran_ber_token_tetap_menerima_kontak(): void
    {
        $this->penginapan();

        // Seeder Tim Induk sudah memuat 74 penginapan, jadi baris pertama bukan milik tes ini.
        $data = collect($this->getJson('/api/v1/penginapan', $this->masuk('relawan1'))->assertOk()->json('data'))
            ->firstWhere('nama', 'Rumah Singgah Sekumpul');

        $this->assertSame('081200000111', $data['kontak']);
    }

    public function test_penginapan_nonaktif_tidak_masuk_snapshot(): void
    {
        $penginapan = $this->penginapan();
        $penginapan->forceFill(['aktif' => false])->save();

        $this->assertNull(collect($this->snapshot()['penginapan'])->firstWhere('nama', 'Rumah Singgah Sekumpul'));
    }

    public function test_koordinator_zona_lain_tidak_bisa_mengubah(): void
    {
        $penginapan = $this->penginapan();
        $penginapan->forceFill(['zona_koordinasi_id' => Pengguna::where('username', 'koord1')->value('zona_koordinasi_id')])->save();

        $this->patchJson("/api/v1/penginapan/{$penginapan->id}", ['status' => 'tutup'], $this->masuk('koord2'))
            ->assertForbidden();

        $this->patchJson("/api/v1/penginapan/{$penginapan->id}", ['status' => 'tutup'], $this->masuk('koord1'))
            ->assertOk();
    }
}
