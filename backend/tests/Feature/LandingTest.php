<?php

namespace Tests\Feature;

use App\Actions\Publik\BangunSnapshot;
use App\Models\Haul;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Cache;
use Tests\TestCase;

/**
 * Kriteria docs/23 § F-10 — laman publik Blade.
 *
 * Anggaran 200 KB diukur, bukan diperkirakan: ia mudah terlampaui tanpa terasa,
 * dan jemaah membuka laman ini pada sinyal yang buruk.
 */
class LandingTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private const ANGGARAN_BYTE = 200 * 1024;

    /**
     * Jumlahkan ukuran HTML ditambah seluruh aset LOKAL yang dirujuknya.
     * Tile peta tidak dihitung (docs/23: "tanpa tile").
     *
     * @return array{total: int, rincian: array<string, int>}
     */
    private function ukur(string $html): array
    {
        preg_match_all('#(?:href|src)="([^"]+)"#', $html, $cocok);

        $rincian = ['html' => strlen($html)];
        foreach (array_unique($cocok[1]) as $rujukan) {
            // asset() menghasilkan URL ABSOLUT (http://localhost/...), jadi "berawalan
            // http" bukan penanda aset luar; yang menentukan adalah host-nya.
            if (! $this->seinang($rujukan)) {
                continue;
            }

            $jalur = parse_url($rujukan, PHP_URL_PATH);
            if (! is_string($jalur)) {
                continue;
            }

            $berkas = public_path(ltrim($jalur, '/'));
            if (is_file($berkas)) {
                $rincian[$jalur] = filesize($berkas);
            }
        }

        return ['total' => array_sum($rincian), 'rincian' => $rincian];
    }

    /** Benar bila rujukan menunjuk host aplikasi ini sendiri, bukan pihak ketiga. */
    private function seinang(string $rujukan): bool
    {
        $host = parse_url($rujukan, PHP_URL_HOST);

        if ($host === null || $host === false) {
            return true; // jalur relatif
        }

        return $host === parse_url((string) config('app.url'), PHP_URL_HOST);
    }

    public function test_landing_terbuka_tanpa_token(): void
    {
        $respons = $this->get('/')->assertOk();

        $respons->assertSee('Haul Abah Guru Sekumpul', false);
        $respons->assertSee('Kantong parkir', false);
    }

    public function test_peta_terbuka_tanpa_token(): void
    {
        $this->get('/peta')->assertOk()->assertSee('Peta jemaah', false);
    }

    public function test_landing_di_bawah_anggaran_200_kb(): void
    {
        $ukuran = $this->ukur($this->get('/')->assertOk()->getContent());

        $this->assertLessThan(self::ANGGARAN_BYTE, $ukuran['total'],
            'rincian: '.json_encode($ukuran['rincian']));
    }

    public function test_peta_di_bawah_anggaran_200_kb_termasuk_leaflet(): void
    {
        $ukuran = $this->ukur($this->get('/peta')->assertOk()->getContent());

        // Leaflet dipasang lokal, bukan dari CDN, jadi ia ikut dihitung di sini.
        $this->assertArrayHasKey('/vendor/leaflet/leaflet.js', $ukuran['rincian'],
            'Leaflet harus dilayani dari aset lokal');
        $this->assertLessThan(self::ANGGARAN_BYTE, $ukuran['total'],
            'rincian: '.json_encode($ukuran['rincian']));
    }

    public function test_tidak_ada_skrip_pihak_ketiga(): void
    {
        foreach (['/', '/peta'] as $jalan) {
            $html = $this->get($jalan)->assertOk()->getContent();

            preg_match_all('#<script[^>]+src="([^"]+)"#', $html, $skrip);
            foreach ($skrip[1] as $sumber) {
                $this->assertTrue($this->seinang($sumber),
                    "{$jalan} memuat skrip dari luar: {$sumber}");
            }

            preg_match_all('#<link[^>]+href="([^"]+)"#', $html, $gaya);
            foreach ($gaya[1] as $sumber) {
                $this->assertTrue($this->seinang($sumber),
                    "{$jalan} memuat gaya dari luar: {$sumber}");
            }
        }
    }

    public function test_landing_menampilkan_status_kantong_parkir_dari_snapshot(): void
    {
        Cache::forget(BangunSnapshot::KUNCI_CACHE);

        $html = $this->get('/')->assertOk()->getContent();

        // Seeder demo memuat KP-01..KP-03; dua di antaranya aktif.
        $this->assertStringContainsString('KP-01', $html);
        $this->assertStringContainsString('kartu--tersedia', $html);
    }

    public function test_landing_tidak_memuat_data_pribadi(): void
    {
        $html = $this->get('/')->assertOk()->getContent();

        foreach (['nik', 'password', 'pelapor_hp', 'kontak'] as $terlarang) {
            $this->assertStringNotContainsStringIgnoringCase($terlarang, $html,
                "laman publik tidak boleh memuat {$terlarang}");
        }
    }

    public function test_landing_tetap_terbuka_saat_belum_ada_haul_aktif(): void
    {
        Haul::query()->update(['status' => 'selesai']);
        Cache::forget(BangunSnapshot::KUNCI_CACHE);

        $this->get('/')->assertOk()->assertSee('akan diumumkan Tim Induk Sekumpul', false);
    }
}
