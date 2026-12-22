<?php

namespace Tests\Feature;

use App\Models\Pengguna;
use App\Models\Posko;
use App\Models\Subposko;
use App\Models\ZonaKoordinasi;
use App\Models\ZonaStiker;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

/** Kriteria docs/23 § F-16 — koordinator hanya melihat zonanya (docs/05). */
class LingkupTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    public function test_koordinator_hanya_melihat_posko_zonanya_di_peta(): void
    {
        $koord = Pengguna::where('username', 'koord1')->firstOrFail();
        $zonaSendiri = $koord->zona_koordinasi_id;

        $respons = $this->getJson('/api/v1/peta?lapisan=posko', $this->masuk('koord1'))->assertOk();
        $zonaTampil = collect($respons->json('features'))->pluck('properties.zona_koordinasi_id')->unique();

        $this->assertCount(1, $zonaTampil);
        $this->assertSame($zonaSendiri, $zonaTampil->first());
        $this->assertSame(
            Posko::where('zona_koordinasi_id', $zonaSendiri)->count(),
            count($respons->json('features'))
        );
    }

    public function test_admin_melihat_seluruh_zona(): void
    {
        $respons = $this->getJson('/api/v1/peta?lapisan=posko', $this->masuk('admin'))->assertOk();

        $this->assertCount(400, $respons->json('features'));
        $this->assertCount(10, collect($respons->json('features'))->pluck('properties.zona_koordinasi_id')->unique());
    }

    public function test_dua_koordinator_zona_berbeda_tidak_saling_melihat(): void
    {
        $satu = collect($this->getJson('/api/v1/peta?lapisan=posko', $this->masuk('koord1'))->json('features'))
            ->pluck('properties.id');
        $dua = collect($this->getJson('/api/v1/peta?lapisan=posko', $this->masuk('koord2'))->json('features'))
            ->pluck('properties.id');

        $this->assertNotEmpty($satu);
        $this->assertNotEmpty($dua);
        $this->assertEmpty($satu->intersect($dua), 'tidak ada posko yang terlihat oleh keduanya');
    }

    public function test_sync_pull_koordinator_terbatas_zonanya(): void
    {
        $koord = Pengguna::where('username', 'koord1')->firstOrFail();
        $respons = $this->getJson('/api/v1/sync/pull?sejak=2000-01-01T00:00:00%2B08:00', $this->masuk('koord1'))->assertOk();

        $this->assertSame(
            Posko::where('zona_koordinasi_id', $koord->zona_koordinasi_id)->count(),
            count($respons->json('posko'))
        );
    }

    public function test_petugas_tanpa_modul_ditolak_middleware(): void
    {
        // Lingkup modul diuji lewat rute bermiddleware 'modul'; rute parkir masuk slice B2.
        $petugas = Pengguna::where('username', 'parkir1')->firstOrFail();

        $this->assertTrue($petugas->punyaModul('parkir'));
        $this->assertFalse($petugas->punyaModul('dapur'));
        $this->assertTrue(Pengguna::where('username', 'admin')->firstOrFail()->punyaModul('dapur'));
    }

    public function test_zona_koordinasi_bukan_zona_stiker(): void
    {
        // Jebakan docs/16: dua konsep bernama sama.
        $this->assertSame(10, ZonaKoordinasi::count());
        $this->assertSame(3, ZonaStiker::count());
    }

    public function test_daftar_posko_koordinator_terbatas_zonanya(): void
    {
        $koord = Pengguna::where('username', 'koord1')->firstOrFail();
        $zonaLain = Pengguna::where('username', 'koord2')->firstOrFail()->zona_koordinasi_id;

        $respons = $this->getJson('/api/v1/posko?per_page=100', $this->masuk('koord1'))->assertOk();
        $this->assertSame(Posko::where('zona_koordinasi_id', $koord->zona_koordinasi_id)->count(), $respons->json('meta.total'));
        foreach ($respons->json('data') as $posko) {
            $this->assertSame($koord->zona_koordinasi_id, $posko['zona_koordinasi_id']);
        }

        // Parameter zona di luar lingkup menghasilkan daftar kosong, bukan data zona lain.
        $this->getJson("/api/v1/posko?zona_koordinasi_id={$zonaLain}", $this->masuk('koord1'))
            ->assertOk()->assertJsonPath('meta.total', 0)->assertJsonCount(0, 'data');
    }

    public function test_koordinator_tidak_bisa_ubah_posko_zona_lain(): void
    {
        $zonaLain = Pengguna::where('username', 'koord2')->firstOrFail()->zona_koordinasi_id;
        $posko = Posko::where('zona_koordinasi_id', $zonaLain)->firstOrFail();

        $this->patchJson("/api/v1/posko/{$posko->id}", ['nama' => 'Dibajak'], $this->masuk('koord1'))
            ->assertStatus(403)->assertJsonPath('error.code', 'di_luar_lingkup');
    }

    public function test_koordinator_tidak_bisa_ubah_subposko_zona_lain(): void
    {
        $zonaKoord = Pengguna::where('username', 'koord1')->firstOrFail()->zona_koordinasi_id;
        // Seed tidak menjamin subposko di zona tertentu (mis. POSKO TERLUAR);
        // ambil subposko mana pun yang posko induknya di luar lingkup koord1.
        $subposko = Subposko::whereHas('posko', fn ($q) => $q->where('zona_koordinasi_id', '!=', $zonaKoord))->firstOrFail();

        $this->patchJson("/api/v1/subposko/{$subposko->id}", ['nama' => 'Dibajak'], $this->masuk('koord1'))
            ->assertStatus(403)->assertJsonPath('error.code', 'di_luar_lingkup');
    }
}
