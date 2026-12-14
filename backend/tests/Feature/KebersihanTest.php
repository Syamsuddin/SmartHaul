<?php

namespace Tests\Feature;

use App\Actions\Publik\BangunSnapshot;
use App\Models\FasilitasKebersihan;
use App\Models\Haul;
use App\Models\Pengguna;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Tests\TestCase;

/** Kriteria docs/23 § F-09 — fasilitas kebersihan dan riwayat kondisinya. */
class KebersihanTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private function fasilitas(): FasilitasKebersihan
    {
        return FasilitasKebersihan::create([
            'haul_id' => Haul::aktif()->id,
            'jenis' => 'toilet',
            'nama' => 'Toilet Gerbang Barat',
            'geom' => FasilitasKebersihan::titikDariLatLng(-3.424, 114.855),
        ]);
    }

    public function test_relawan_mengubah_kondisi_dan_kejadiannya_tercatat(): void
    {
        $fasilitas = $this->fasilitas();

        $respons = $this->patchJson("/api/v1/fasilitas-kebersihan/{$fasilitas->id}", [
            'kondisi' => 'penuh',
            'catatan' => 'Antrean panjang, perlu disedot',
        ], $this->masuk('relawan1'))->assertOk();

        $this->assertSame('penuh', $respons->json('kondisi'));
        $this->assertNotNull($respons->json('diperbarui_at'));

        $relawanId = Pengguna::where('username', 'relawan1')->value('id');
        $this->assertSame($relawanId, $fasilitas->refresh()->diperbarui_oleh);
        $this->assertSame(1, DB::table('kondisi_fasilitas')->count(),
            'riwayat kondisi adalah bahan perencanaan haul berikutnya');
    }

    public function test_riwayat_bertambah_tiap_perubahan_kondisi(): void
    {
        $fasilitas = $this->fasilitas();

        foreach (['perlu_perhatian', 'penuh', 'baik'] as $kondisi) {
            $this->patchJson("/api/v1/fasilitas-kebersihan/{$fasilitas->id}", ['kondisi' => $kondisi], $this->masuk('relawan1'))
                ->assertOk();
        }

        $this->assertSame(3, DB::table('kondisi_fasilitas')->count());
        $this->assertSame('baik', $fasilitas->refresh()->kondisi);
    }

    public function test_relawan_tidak_boleh_mengubah_data_induk(): void
    {
        $fasilitas = $this->fasilitas();

        $this->patchJson("/api/v1/fasilitas-kebersihan/{$fasilitas->id}", [
            'nama' => 'Nama Diganti Relawan',
        ], $this->masuk('relawan1'))
            ->assertForbidden()
            ->assertJsonPath('error.code', 'di_luar_lingkup');

        $this->assertSame('Toilet Gerbang Barat', $fasilitas->refresh()->nama);
    }

    public function test_admin_boleh_mengubah_data_induk(): void
    {
        $fasilitas = $this->fasilitas();

        $this->patchJson("/api/v1/fasilitas-kebersihan/{$fasilitas->id}", [
            'nama' => 'Toilet Gerbang Barat 2',
        ], $this->masuk('admin'))->assertOk();

        $this->assertSame('Toilet Gerbang Barat 2', $fasilitas->refresh()->nama);
    }

    public function test_kondisi_idempoten_bila_klien_mengirim_client_uuid(): void
    {
        $fasilitas = $this->fasilitas();
        $isi = ['kondisi' => 'rusak', 'client_uuid' => (string) Str::uuid()];

        $this->patchJson("/api/v1/fasilitas-kebersihan/{$fasilitas->id}", $isi, $this->masuk('relawan1'))->assertOk();
        $this->patchJson("/api/v1/fasilitas-kebersihan/{$fasilitas->id}", $isi, $this->masuk('relawan1'))->assertOk();

        $this->assertSame(1, DB::table('kondisi_fasilitas')->count());
    }

    public function test_fasilitas_dan_kondisinya_tampil_di_snapshot(): void
    {
        $fasilitas = $this->fasilitas();
        $this->patchJson("/api/v1/fasilitas-kebersihan/{$fasilitas->id}", ['kondisi' => 'penuh'], $this->masuk('relawan1'))
            ->assertOk();

        Cache::forget(BangunSnapshot::KUNCI_CACHE);
        $snapshot = app(BangunSnapshot::class)();

        $di = collect($snapshot['fasilitas_kebersihan'])->firstWhere('nama', 'Toilet Gerbang Barat');
        $this->assertSame('penuh', $di['kondisi'], 'jemaah mencari toilet yang masih layak');
        $this->assertSame('toilet', $di['jenis']);
    }
}
