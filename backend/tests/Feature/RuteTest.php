<?php

namespace Tests\Feature;

use App\Actions\Publik\BangunSnapshot;
use App\Models\Haul;
use App\Models\Jalur;
use App\Models\Persimpangan;
use App\Models\Rute;
use App\Models\ZonaStiker;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Testing\TestResponse;
use Tests\TestCase;

/** Kriteria docs/23 § F-05 — jalur, persimpangan, rute bersambung, kondisi jalur. */
class RuteTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    /** @var array<string, Persimpangan> */
    private array $p = [];

    /** @var array<string, Jalur> */
    private array $j = [];

    /**
     * Jaring uji: P1..P5 berderet ke timur, J-1 (P1→P2), J-2 (P2→P3), J-3 (P4→P5).
     * J-3 sengaja terpisah agar rantai P1→P2→P3 lalu P4 terbukti putus.
     */
    private function jaring(): void
    {
        foreach ([1, 2, 3, 4, 5] as $n) {
            $this->p['P'.$n] = Persimpangan::create([
                'kode' => 'P-'.$n,
                'nama' => 'Persimpangan '.$n,
                'geom' => Persimpangan::titikDariLatLng(-3.42, 114.85 + ($n / 100)),
            ]);
        }

        foreach ([['J-1', 'P1', 'P2'], ['J-2', 'P2', 'P3'], ['J-3', 'P4', 'P5']] as [$kode, $awal, $akhir]) {
            $this->j[$kode] = Jalur::create([
                'kode' => $kode,
                'nama' => 'Jalur '.$kode,
                'p_awal_id' => $this->p[$awal]->id,
                'p_akhir_id' => $this->p[$akhir]->id,
                'geom' => Jalur::dariGeoJson(['type' => 'LineString', 'coordinates' => [
                    [$this->lng($awal), -3.42],
                    [$this->lng($akhir), -3.42],
                ]]),
            ]);
        }
    }

    private function lng(string $p): float
    {
        return 114.85 + ((int) substr($p, 1) / 100);
    }

    private function rute(string $fase = 'kedatangan'): Rute
    {
        return Rute::create([
            'haul_id' => Haul::aktif()->id,
            'kode' => 'R-'.strtoupper(Str::random(4)),
            'nama' => 'Rute Uji '.$fase,
            'fase' => $fase,
            'zona_stiker_id' => ZonaStiker::value('id'),
            'dasar_resmi' => 'Surat rapat lalu lintas haul',
        ]);
    }

    /** @param list<array{jalur_id: string, arah: string}> $langkah */
    private function susun(Rute $rute, array $langkah, string $akun = 'admin'): TestResponse
    {
        return $this->putJson("/api/v1/rute/{$rute->id}/jalur", ['jalur' => $langkah], $this->masuk($akun));
    }

    public function test_rantai_putus_ditolak_dan_tidak_menyimpan_satu_ruas_pun(): void
    {
        $this->jaring();
        $rute = $this->rute();

        $this->susun($rute, [
            ['jalur_id' => $this->j['J-1']->id, 'arah' => 'searah'],
            ['jalur_id' => $this->j['J-2']->id, 'arah' => 'searah'],
            ['jalur_id' => $this->j['J-3']->id, 'arah' => 'searah'],
        ])
            ->assertStatus(422)
            ->assertJsonPath('error.code', 'rute_tidak_bersambung')
            ->assertJsonPath('error.details.putus_setelah_urutan', 2);

        $this->assertSame(0, DB::table('rute_jalur')->where('rute_id', $rute->id)->count(),
            'rute setengah tersimpan akan menayangkan jalan yang tak pernah disetujui');
    }

    public function test_rantai_berlawanan_diterima_dan_tersimpan_terurut(): void
    {
        $this->jaring();
        $rute = $this->rute('kepulangan');

        $respons = $this->susun($rute, [
            ['jalur_id' => $this->j['J-2']->id, 'arah' => 'berlawanan'],
            ['jalur_id' => $this->j['J-1']->id, 'arah' => 'berlawanan'],
        ])->assertOk();

        $this->assertSame(['J-2', 'J-1'], array_column($respons->json('jalur'), 'kode'));
        $this->assertSame([1, 2], array_column($respons->json('jalur'), 'urutan'));
        $this->assertSame(['berlawanan', 'berlawanan'], array_column($respons->json('jalur'), 'arah'));
    }

    public function test_snapshot_menyatukan_rute_jadi_satu_linestring_dari_p3_ke_p1(): void
    {
        $this->jaring();
        $rute = $this->rute('kepulangan');

        $this->susun($rute, [
            ['jalur_id' => $this->j['J-2']->id, 'arah' => 'berlawanan'],
            ['jalur_id' => $this->j['J-1']->id, 'arah' => 'berlawanan'],
        ])->assertOk();

        Cache::forget(BangunSnapshot::KUNCI_CACHE);
        $snapshot = app(BangunSnapshot::class)();

        $ruteSnapshot = collect($snapshot['rute'])->firstWhere('kode', $rute->kode);
        $this->assertNotNull($ruteSnapshot);
        $this->assertSame('LineString', $ruteSnapshot['geom']['type']);

        $koordinat = $ruteSnapshot['geom']['coordinates'];
        $this->assertCount(3, $koordinat, 'titik sambung di P2 hanya muncul sekali');
        $this->assertEqualsWithDelta($this->lng('P3'), $koordinat[0][0], 0.0001);
        $this->assertEqualsWithDelta($this->lng('P2'), $koordinat[1][0], 0.0001);
        $this->assertEqualsWithDelta($this->lng('P1'), $koordinat[2][0], 0.0001);
    }

    public function test_rute_kedaluwarsa_tidak_ditayangkan_di_snapshot(): void
    {
        $this->jaring();
        $rute = $this->rute();
        $rute->update(['berlaku_selesai' => now()->subDay()]);

        Cache::forget(BangunSnapshot::KUNCI_CACHE);
        $snapshot = app(BangunSnapshot::class)();

        $this->assertNull(collect($snapshot['rute'])->firstWhere('kode', $rute->kode),
            'rute kedaluwarsa yang masih terpampang adalah penyesatan');
    }

    public function test_kondisi_ditutup_tampil_di_jalur_dan_snapshot(): void
    {
        $this->jaring();

        $this->postJson("/api/v1/jalur/{$this->j['J-1']->id}/kondisi", [
            'status' => 'ditutup',
            'catatan' => 'Pohon tumbang',
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $this->masuk('relawan1'))->assertCreated()
            ->assertJsonPath('status', 'ditutup');

        $jalur = collect($this->getJson('/api/v1/jalur', $this->masuk('parkir1'))->assertOk()->json('data'))
            ->firstWhere('kode', 'J-1');
        $this->assertSame('ditutup', $jalur['kondisi_terakhir']['status']);

        Cache::forget(BangunSnapshot::KUNCI_CACHE);
        $snapshot = app(BangunSnapshot::class)();

        $this->assertSame('ditutup', collect($snapshot['jalur_ditutup'])->firstWhere('kode', 'J-1')['status']);
    }

    public function test_kondisi_idempoten_per_client_uuid(): void
    {
        $this->jaring();
        $isi = [
            'status' => 'macet',
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ];

        $this->postJson("/api/v1/jalur/{$this->j['J-1']->id}/kondisi", $isi, $this->masuk('relawan1'))->assertCreated();
        $this->postJson("/api/v1/jalur/{$this->j['J-1']->id}/kondisi", $isi, $this->masuk('relawan1'))->assertOk();

        $this->assertSame(1, DB::table('kondisi_jalur')->count());
    }

    public function test_kondisi_terakhir_mengalahkan_yang_lebih_lama(): void
    {
        $this->jaring();
        $jalur = $this->j['J-1'];

        // Yang BARU dikirim lebih dulu, lalu laporan offline yang lebih lama menyusul.
        // Urutan sebaliknya juga lulus bila implementasinya keliru memilih baris terakhir.
        foreach ([['lancar', now()->subMinutes(5)], ['ditutup', now()->subHours(2)]] as [$status, $waktu]) {
            $this->postJson("/api/v1/jalur/{$jalur->id}/kondisi", [
                'status' => $status,
                'client_uuid' => (string) Str::uuid(),
                'waktu' => $waktu->toIso8601String(),
            ], $this->masuk('relawan1'))->assertCreated();
        }

        $data = collect($this->getJson('/api/v1/jalur', $this->masuk('admin'))->assertOk()->json('data'))
            ->firstWhere('kode', 'J-1');

        $this->assertSame('lancar', $data['kondisi_terakhir']['status'],
            'status dibaca dari kejadian terbaru, bukan dari urutan penyimpanan');
    }

    public function test_jalur_dan_rute_hanya_ditulis_admin(): void
    {
        $this->jaring();

        $this->postJson('/api/v1/jalur', [
            'kode' => 'J-9',
            'nama' => 'Jalur Baru',
            'p_awal_id' => $this->p['P1']->id,
            'p_akhir_id' => $this->p['P5']->id,
            'geom' => ['type' => 'LineString', 'coordinates' => [[114.86, -3.42], [114.90, -3.42]]],
        ], $this->masuk('koord1'))->assertForbidden();

        $this->susun($this->rute(), [['jalur_id' => $this->j['J-1']->id, 'arah' => 'searah']], 'koord1')
            ->assertForbidden();
    }

    public function test_jalur_dengan_ujung_sama_ditolak(): void
    {
        $this->jaring();

        $this->postJson('/api/v1/jalur', [
            'kode' => 'J-X',
            'nama' => 'Jalur Melingkar',
            'p_awal_id' => $this->p['P1']->id,
            'p_akhir_id' => $this->p['P1']->id,
            'geom' => ['type' => 'LineString', 'coordinates' => [[114.86, -3.42], [114.87, -3.42]]],
        ], $this->masuk('admin'))->assertStatus(422);
    }

    public function test_persimpangan_di_luar_kalimantan_selatan_ditolak(): void
    {
        $this->postJson('/api/v1/persimpangan', [
            'kode' => 'P-99',
            'nama' => 'Salah Koordinat',
            'geom' => ['type' => 'Point', 'coordinates' => [106.8, -6.2]],
        ], $this->masuk('admin'))->assertStatus(422);
    }

    public function test_push_kondisi_jalur_dari_antrean_offline(): void
    {
        $this->jaring();

        $hasil = $this->postJson('/api/v1/sync/push', [
            'perangkat_id' => 'hp-persimpangan',
            'item' => [[
                'client_uuid' => (string) Str::uuid(),
                'jenis' => 'kondisi_jalur',
                'target_id' => $this->j['J-2']->id,
                'payload' => ['status' => 'padat'],
                'waktu' => now()->toIso8601String(),
            ]],
        ], $this->masuk('relawan1'))->assertOk()->json();

        $this->assertSame('diterima', $hasil['hasil'][0]['status']);
        $this->assertSame('padat', DB::table('kondisi_jalur')->value('status'));
    }

    public function test_respons_kondisi_adalah_kejadian_yang_dicatat_bukan_yang_terbaru(): void
    {
        $this->jaring();
        $jalur = $this->j['J-1'];
        $kepala = $this->masuk('relawan1');

        $this->postJson("/api/v1/jalur/{$jalur->id}/kondisi", [
            'status' => 'lancar',
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $kepala)->assertCreated();

        // Laporan offline yang datang terlambat: jawabannya harus kejadian ITU,
        // bukan kondisi terbaru milik laporan orang lain.
        $respons = $this->postJson("/api/v1/jalur/{$jalur->id}/kondisi", [
            'status' => 'ditutup',
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->subHours(3)->toIso8601String(),
        ], $kepala)->assertCreated();

        $this->assertSame('ditutup', $respons->json('status'));
        $this->assertSame('lancar', $jalur->fresh()->kondisiTerakhir->status,
            'kondisi terbaru tetap milik laporan yang waktunya paling baru');
    }

    public function test_ruas_nonaktif_ditolak_422_validasi(): void
    {
        $this->jaring();
        $this->j['J-2']->forceFill(['aktif' => false])->save();
        $rute = $this->rute();

        $this->susun($rute, [
            ['jalur_id' => $this->j['J-1']->id, 'arah' => 'searah'],
            ['jalur_id' => $this->j['J-2']->id, 'arah' => 'searah'],
        ])->assertStatus(422)->assertJsonPath('error.code', 'validasi');

        $this->assertSame(0, DB::table('rute_jalur')->where('rute_id', $rute->id)->count());
    }

    public function test_ruas_yang_sama_dua_kali_ditolak(): void
    {
        $this->jaring();
        $rute = $this->rute();

        $this->susun($rute, [
            ['jalur_id' => $this->j['J-1']->id, 'arah' => 'searah'],
            ['jalur_id' => $this->j['J-1']->id, 'arah' => 'berlawanan'],
        ])->assertStatus(422);
    }

    public function test_jalur_berbentuk_objek_berkunci_ditolak(): void
    {
        $this->jaring();
        $rute = $this->rute();

        $this->putJson("/api/v1/rute/{$rute->id}/jalur", ['jalur' => [
            'pertama' => ['jalur_id' => $this->j['J-1']->id, 'arah' => 'searah'],
        ]], $this->masuk('admin'))->assertStatus(422);
    }

    public function test_rute_dengan_masa_berlaku_beririsan_ditolak_409(): void
    {
        $this->jaring();
        $pertama = $this->rute();

        $this->postJson('/api/v1/rute', [
            'haul_id' => $pertama->haul_id,
            'kode' => 'R-KEMBAR',
            'nama' => 'Rute Kembar',
            'fase' => $pertama->fase,
            'zona_stiker_id' => $pertama->zona_stiker_id,
        ], $this->masuk('admin'))
            ->assertStatus(409)
            ->assertJsonPath('error.code', 'status_tidak_sesuai');
    }

    public function test_kode_rute_kembar_dalam_satu_haul_ditolak_422(): void
    {
        $this->jaring();
        $pertama = $this->rute();

        $this->postJson('/api/v1/rute', [
            'haul_id' => $pertama->haul_id,
            'kode' => $pertama->kode,
            'nama' => 'Rute Lain',
            'fase' => 'kepulangan',
            'zona_stiker_id' => $pertama->zona_stiker_id,
        ], $this->masuk('admin'))->assertStatus(422);
    }

    public function test_kode_jalur_kembar_ditolak_422(): void
    {
        $this->jaring();

        $this->postJson('/api/v1/jalur', [
            'kode' => 'J-1',
            'nama' => 'Jalur Kembar',
            'p_awal_id' => $this->p['P3']->id,
            'p_akhir_id' => $this->p['P4']->id,
            'geom' => ['type' => 'LineString', 'coordinates' => [[114.88, -3.42], [114.89, -3.42]]],
        ], $this->masuk('admin'))->assertStatus(422);
    }

    public function test_ujung_ruas_yang_dipakai_rute_tidak_bisa_dipindah(): void
    {
        $this->jaring();
        $rute = $this->rute();
        $this->susun($rute, [['jalur_id' => $this->j['J-1']->id, 'arah' => 'searah']])->assertOk();

        $this->patchJson("/api/v1/jalur/{$this->j['J-1']->id}", [
            'p_akhir_id' => $this->p['P4']->id,
        ], $this->masuk('admin'))->assertStatus(422);

        $this->assertSame($this->p['P2']->id, $this->j['J-1']->fresh()->p_akhir_id);
    }

    public function test_koordinat_berbentuk_objek_ditolak(): void
    {
        $this->jaring();

        $this->postJson('/api/v1/jalur', [
            'kode' => 'J-OBJ',
            'nama' => 'Koordinat Objek',
            'p_awal_id' => $this->p['P3']->id,
            'p_akhir_id' => $this->p['P4']->id,
            'geom' => ['type' => 'LineString', 'coordinates' => [
                ['x' => 114.88, 'y' => -3.42], ['x' => 114.89, 'y' => -3.42],
            ]],
        ], $this->masuk('admin'))->assertStatus(422);
    }

    public function test_petugas_tanpa_hak_tidak_bisa_menutup_jalan_lewat_sync(): void
    {
        $this->jaring();

        $hasil = $this->postJson('/api/v1/sync/push', [
            'perangkat_id' => 'hp-parkir',
            'item' => [[
                'client_uuid' => (string) Str::uuid(),
                'jenis' => 'kondisi_jalur',
                'target_id' => $this->j['J-1']->id,
                'payload' => ['status' => 'ditutup'],
                'waktu' => now()->toIso8601String(),
            ]],
        ], $this->masuk('parkir1'))->assertOk()->json();

        $this->assertSame('ditolak', $hasil['hasil'][0]['status'],
            'jalur offline tidak boleh melewati policy yang ditegakkan endpoint langsung');
        $this->assertSame('di_luar_lingkup', $hasil['hasil'][0]['error']['code']);
        $this->assertSame(0, DB::table('kondisi_jalur')->count());
    }
}
