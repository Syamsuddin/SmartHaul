<?php

namespace Tests\Feature;

use App\Models\Pengguna;
use App\Models\Penginapan;
use App\Models\Posko;
use App\Models\Subposko;
use App\Models\ZonaKoordinasi;
use Database\Seeders\DemoSeeder;
use Database\Seeders\TimIndukSeeder;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\DB;
use RuntimeException;
use Tests\TestCase;

/** Kriteria docs/23 § F-16 — impor struktur Tim Induk dari ../data. */
class SeederTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    public function test_jumlah_struktur_sesuai_data_tim_induk(): void
    {
        $this->assertSame(10, ZonaKoordinasi::count(), '10 zona koordinasi');
        $this->assertSame(400, Posko::count(), '400 posko');
        $this->assertSame(164, Subposko::count(), '164 subposko');
        $this->assertSame(74, Penginapan::count(), '74 penginapan');
    }

    public function test_frekuensi_berkoma_dinormalkan_ke_titik(): void
    {
        $this->assertSame('146.570', ZonaKoordinasi::where('nomor', 1)->value('frekuensi_radio'));
        $this->assertSame('164.505', ZonaKoordinasi::where('nomor', 6)->value('frekuensi_radio'));
    }

    public function test_koordinat_placeholder_zona_air_ditandai_verifikasi(): void
    {
        $ditandai = Posko::where('keterangan', 'like', '[VERIFIKASI]%')->get();

        $this->assertCount(8, $ditandai, '8 dermaga ZONA AIR berkoordinat sama');
        $this->assertStringContainsString('placeholder', $ditandai->first()->keterangan);
    }

    public function test_subposko_mewarisi_zona_dari_posko_induk(): void
    {
        // CSV subposko tidak memuat zona_id sama sekali (docs/16).
        $this->assertSame(0, Subposko::whereNull('zona_koordinasi_id')->count());
        $menyimpang = DB::table('subposko')->join('posko', 'posko.id', '=', 'subposko.posko_id')
            ->whereColumn('subposko.zona_koordinasi_id', '!=', 'posko.zona_koordinasi_id')->count();
        $this->assertSame(0, $menyimpang);
    }

    public function test_geometri_tersimpan_sebagai_lng_lat(): void
    {
        $posko = Posko::denganGeometri()->where('nama', 'ALBASIA')->firstOrFail();
        $geom = $posko->geometri();

        $this->assertSame('Point', $geom['type']);
        [$lng, $lat] = $geom['coordinates'];
        $this->assertEqualsWithDelta(114.85030787, $lng, 0.000001, 'bujur dulu (docs/16)');
        $this->assertEqualsWithDelta(-3.42096453, $lat, 0.000001);
    }

    public function test_posko_bernomor_sama_dalam_satu_zona_tetap_tersimpan(): void
    {
        // Data Tim Induk memuat 9 pasangan (zona, nomor) ganda; tak boleh tertelan (docs/07).
        $zona = ZonaKoordinasi::where('nama', 'ZONA 2')->firstOrFail();
        $kembar = Posko::where('zona_koordinasi_id', $zona->id)->where('nomor', 56)->pluck('nama');

        $this->assertCount(2, $kembar);
        $this->assertContains('SEKUMPUL RAYA BERSATU H', $kembar->all());
        $this->assertContains('SEKUMPUL RAYA BERSATU I', $kembar->all());
    }

    public function test_nomor_haul_tak_terbaca_ditolak_bukan_jadi_nol(): void
    {
        // Config cache yang dibuat sebelum config/smarthaul.php ada mengembalikan null.
        config(['smarthaul.haul_aktif_fallback_ke' => null]);

        $this->expectException(RuntimeException::class);
        $this->expectExceptionMessageMatches('/config:clear/');

        TimIndukSeeder::nomorHaul();
    }

    public function test_seeder_idempoten(): void
    {
        $this->artisan('db:seed', ['--class' => TimIndukSeeder::class])->assertSuccessful();

        $this->assertSame(400, Posko::count());
        $this->assertSame(164, Subposko::count());
    }

    /**
     * Temuan review B1 (T2). DemoSeeder membuat akun `admin` berkata sandi yang
     * tertulis di repositori publik dan memaksa `fase_aktif` haul; satu
     * `db:seed --force` yang salah sasaran di produksi sudah cukup untuk
     * menyerahkan akun admin kepada siapa pun yang pernah membaca repositori ini.
     */
    public function test_demo_seeder_menolak_berjalan_di_produksi(): void
    {
        $this->app['env'] = 'production';

        try {
            $this->expectException(RuntimeException::class);
            $this->expectExceptionMessage('menolak berjalan');
            (new DemoSeeder)->run();
        } finally {
            $this->app['env'] = 'testing';
        }
    }

    public function test_demo_seeder_menolak_di_staging_juga(): void
    {
        $this->app['env'] = 'staging';

        try {
            $ditolak = false;
            try {
                (new DemoSeeder)->run();
            } catch (RuntimeException) {
                $ditolak = true;
            }
            $this->assertTrue($ditolak, 'DemoSeeder harus menolak di staging; hanya local dan testing yang diizinkan.');
        } finally {
            $this->app['env'] = 'testing';
        }
    }

    public function test_demo_seeder_tetap_berjalan_di_testing(): void
    {
        // Pagar tidak boleh melumpuhkan seluruh suite: akun demo tetap harus ada.
        $this->assertSame('testing', (string) $this->app->environment());
        $this->assertNotNull(Pengguna::where('username', 'admin')->first());
    }
}
