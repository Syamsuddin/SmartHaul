<?php

namespace Tests\Feature;

use App\Models\Barang;
use App\Models\Dapur;
use App\Models\DataHistoris;
use App\Models\Haul;
use App\Models\KantongParkir;
use App\Models\PemakaianAi;
use App\Models\PesanWa;
use App\Models\Posko;
use App\Models\ZonaKoordinasi;
use App\Models\ZonaStiker;
use App\Services\Claude\ClaudePalsu;
use App\Services\Claude\TanyaClaude;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Str;
use Spectator\Spectator;
use Tests\TestCase;

/**
 * Gerbang kontrak (docs/27): tiap respons slice B1 divalidasi terhadap
 * ../kontrak/openapi.yaml. Kontrak menang; respons menyimpang = bug backend.
 * Slice B3 menambah relawan, penugasan, checkin, dan laporan.
 * Slice B7 menambah webhook WA, kotak masuk, ringkasan AI, prediksi, dan chat publik.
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

    public function test_sync_push_item_ditolak_sesuai_kontrak(): void
    {
        // G-05 (docs/03): status `ditolak` memuat IsiError datar {code, message, details}
        // (kontrak v0.1.4), bukan amplop Error bersarang — bentuk yang dikirim TerimaKejadian.
        // `jenis` sah menurut enum kontrak (permintaan lolos assertValidRequest) tetapi
        // targetnya tidak ada, sehingga item ditolak oleh logika domain.
        $this->postJson('/api/v1/sync/push', [
            'perangkat_id' => 'hp-kontrak-ditolak',
            'item' => [[
                'client_uuid' => (string) Str::uuid(),
                'jenis' => 'mutasi_parkir',
                'target_id' => (string) Str::uuid(),
                'payload' => ['arah' => 'masuk', 'jenis' => 'r4', 'jumlah' => 1],
                'waktu' => now()->toIso8601String(),
            ]],
        ], $this->masuk('parkir1'))
            ->assertValidRequest()
            ->assertValidResponse(200)
            ->assertJsonPath('hasil.0.status', 'ditolak')
            ->assertJsonPath('hasil.0.server_id', null)
            ->assertJsonPath('hasil.0.error.code', 'tidak_ditemukan')
            ->assertJsonPath('hasil.0.error.message', 'Kantong parkir tidak ditemukan.');
    }

    public function test_rekap_kendaraan_sesuai_kontrak(): void
    {
        $this->getJson('/api/v1/rekap-kendaraan?kelompok=zona_stiker', $this->masuk('admin'))
            ->assertValidRequest()->assertValidResponse(200);
    }

    public function test_daftar_relawan_sesuai_kontrak(): void
    {
        $this->getJson('/api/v1/relawan', $this->masuk('admin'))->assertValidResponse(200);
    }

    public function test_daftarkan_relawan_sesuai_kontrak(): void
    {
        $this->postJson('/api/v1/relawan', [
            'nama_lengkap' => 'Relawan Kontrak',
            'nik' => '6303010101900031',
            'hp' => '081200000031',
            'persetujuan' => true,
        ], $this->masuk('admin'))->assertValidRequest()->assertValidResponse(201);
    }

    public function test_verifikasi_relawan_sesuai_kontrak(): void
    {
        $id = $this->postJson('/api/v1/relawan', [
            'nama_lengkap' => 'Relawan Verifikasi',
            'nik' => '6303010101900032',
            'hp' => '081200000032',
            'persetujuan' => true,
        ], $this->masuk('admin'))->json('id');

        $this->postJson("/api/v1/relawan/{$id}/verifikasi", ['keputusan' => 'aktif'], $this->masuk('admin'))
            ->assertValidRequest()->assertValidResponse(200);
    }

    public function test_daftar_penugasan_sesuai_kontrak(): void
    {
        $this->getJson('/api/v1/penugasan', $this->masuk('admin'))->assertValidResponse(200);
    }

    public function test_daftar_laporan_sesuai_kontrak(): void
    {
        $this->getJson('/api/v1/laporan', $this->masuk('admin'))->assertValidResponse(200);
    }

    public function test_buat_laporan_sesuai_kontrak(): void
    {
        $this->postJson('/api/v1/laporan', [
            'jenis' => 'insiden',
            'deskripsi' => 'Uji kontrak laporan.',
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $this->masuk('admin'))->assertValidRequest()->assertValidResponse(201);
    }

    public function test_status_mundur_laporan_sesuai_kontrak(): void
    {
        $uuid = (string) Str::uuid();
        $id = $this->postJson('/api/v1/laporan', [
            'jenis' => 'insiden',
            'deskripsi' => 'Uji kontrak konflik.',
            'client_uuid' => $uuid,
            'waktu' => now()->toIso8601String(),
        ], $this->masuk('admin'))->json('id');

        $this->patchJson("/api/v1/laporan/{$id}", ['status' => 'selesai'], $this->masuk('admin'))->assertOk();

        $this->patchJson("/api/v1/laporan/{$id}", ['status' => 'baru'], $this->masuk('admin'))
            ->assertValidRequest()->assertValidResponse(409);
    }

    public function test_daftar_lalu_lintas_sesuai_kontrak(): void
    {
        foreach (['zona-stiker', 'persimpangan', 'jalur', 'rute'] as $jalan) {
            $this->getJson("/api/v1/{$jalan}", $this->masuk('admin'))->assertValidResponse(200);
        }
    }

    public function test_tambah_persimpangan_dan_jalur_sesuai_kontrak(): void
    {
        $kepala = $this->masuk('admin');

        $p1 = $this->postJson('/api/v1/persimpangan', [
            'kode' => 'P-91', 'nama' => 'Simpang Kontrak 1',
            'geom' => ['type' => 'Point', 'coordinates' => [114.86, -3.42]],
        ], $kepala)->assertValidRequest()->assertValidResponse(201)->json('id');

        $p2 = $this->postJson('/api/v1/persimpangan', [
            'kode' => 'P-92', 'nama' => 'Simpang Kontrak 2',
            'geom' => ['type' => 'Point', 'coordinates' => [114.87, -3.42]],
        ], $kepala)->json('id');

        $this->postJson('/api/v1/jalur', [
            'kode' => 'J-91', 'nama' => 'Jalur Kontrak',
            'p_awal_id' => $p1, 'p_akhir_id' => $p2,
            'geom' => ['type' => 'LineString', 'coordinates' => [[114.86, -3.42], [114.87, -3.42]]],
        ], $kepala)->assertValidRequest()->assertValidResponse(201);
    }

    public function test_rute_tidak_bersambung_sesuai_kontrak(): void
    {
        $kepala = $this->masuk('admin');

        $titik = [];
        foreach ([1, 2, 3, 4] as $n) {
            $titik[$n] = $this->postJson('/api/v1/persimpangan', [
                'kode' => 'P-8'.$n, 'nama' => 'Simpang '.$n,
                'geom' => ['type' => 'Point', 'coordinates' => [114.85 + ($n / 100), -3.42]],
            ], $kepala)->json('id');
        }

        $ruas = [];
        foreach ([[1, 2], [3, 4]] as $i => [$a, $b]) {
            $ruas[] = $this->postJson('/api/v1/jalur', [
                'kode' => 'J-8'.$i, 'nama' => 'Ruas '.$i,
                'p_awal_id' => $titik[$a], 'p_akhir_id' => $titik[$b],
                'geom' => ['type' => 'LineString', 'coordinates' => [
                    [114.85 + ($a / 100), -3.42], [114.85 + ($b / 100), -3.42],
                ]],
            ], $kepala)->json('id');
        }

        $rute = $this->postJson('/api/v1/rute', [
            'haul_id' => Haul::aktif()->id,
            'kode' => 'R-KONTRAK', 'nama' => 'Rute Kontrak', 'fase' => 'kedatangan',
            'zona_stiker_id' => ZonaStiker::value('id'),
        ], $kepala)->assertValidRequest()->assertValidResponse(201)->json('id');

        $this->putJson("/api/v1/rute/{$rute}/jalur", ['jalur' => [
            ['jalur_id' => $ruas[0], 'arah' => 'searah'],
            ['jalur_id' => $ruas[1], 'arah' => 'searah'],
        ]], $kepala)->assertValidRequest()->assertValidResponse(422);
    }

    public function test_kondisi_jalur_sesuai_kontrak(): void
    {
        $kepala = $this->masuk('admin');

        $p1 = $this->postJson('/api/v1/persimpangan', [
            'kode' => 'P-71', 'nama' => 'Simpang 71',
            'geom' => ['type' => 'Point', 'coordinates' => [114.86, -3.42]],
        ], $kepala)->json('id');
        $p2 = $this->postJson('/api/v1/persimpangan', [
            'kode' => 'P-72', 'nama' => 'Simpang 72',
            'geom' => ['type' => 'Point', 'coordinates' => [114.87, -3.42]],
        ], $kepala)->json('id');
        $jalur = $this->postJson('/api/v1/jalur', [
            'kode' => 'J-71', 'nama' => 'Ruas 71',
            'p_awal_id' => $p1, 'p_akhir_id' => $p2,
            'geom' => ['type' => 'LineString', 'coordinates' => [[114.86, -3.42], [114.87, -3.42]]],
        ], $kepala)->json('id');

        $this->postJson("/api/v1/jalur/{$jalur}/kondisi", [
            'status' => 'padat',
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $kepala)->assertValidRequest()->assertValidResponse(201);
    }

    /**
     * Sebelum kontrak v0.1.3, jenis_kelamin dan golongan_darah dinyatakan
     * `enum` + `nullable: true`, dan di OpenAPI 3.0 nullable hanya melonggarkan
     * `type`, bukan daftar enum — null selalu ditolak validator. Tes ini menjaga
     * agar null tetap sah setelah null masuk ke daftar enum.
     */
    public function test_relawan_tanpa_jenis_kelamin_mengirim_null_dan_tetap_sah(): void
    {
        $respons = $this->postJson('/api/v1/relawan', [
            'nama_lengkap' => 'Relawan Tanpa Jenis Kelamin',
            'nik' => '6303010101900033',
            'hp' => '081200000033',
            'persetujuan' => true,
        ], $this->masuk('admin'))->assertValidRequest()->assertValidResponse(201);

        $this->assertNull($respons->json('jenis_kelamin'));
        $this->assertArrayHasKey('jenis_kelamin', $respons->json(),
            'field nullable dikirim sebagai null, bukan dihilangkan, sejak kontrak v0.1.3');
        $this->assertNull($respons->json('golongan_darah'));
    }

    public function test_daftar_layanan_sesuai_kontrak(): void
    {
        foreach (['barang', 'mutasi-logistik', 'dapur', 'posko-kesehatan', 'penginapan', 'fasilitas-kebersihan'] as $jalan) {
            $this->getJson("/api/v1/{$jalan}", $this->masuk('admin'))->assertValidResponse(200);
        }
    }

    public function test_mutasi_logistik_sesuai_kontrak(): void
    {
        $barang = Barang::create([
            'haul_id' => Haul::aktif()->id,
            'nama' => 'Beras Kontrak', 'satuan' => 'karung', 'ambang_min' => 2,
        ]);

        $this->postJson('/api/v1/mutasi-logistik', [
            'barang_id' => $barang->id,
            'arah' => 'masuk',
            'jumlah' => 25,
            'sumber_donatur' => 'Donatur Kontrak',
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $this->masuk('admin'))->assertValidRequest()->assertValidResponse(201);
    }

    public function test_produksi_dapur_sesuai_kontrak(): void
    {
        $dapur = Dapur::create([
            'haul_id' => Haul::aktif()->id,
            'nama' => 'Dapur Kontrak', 'kapasitas_porsi' => 1000,
            'geom' => Dapur::titikDariLatLng(-3.42, 114.86),
        ]);

        $this->postJson("/api/v1/dapur/{$dapur->id}/produksi", [
            'porsi_masak' => 400,
            'porsi_salur' => 350,
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $this->masuk('admin'))->assertValidRequest()->assertValidResponse(201);
    }

    public function test_penginapan_dan_fasilitas_sesuai_kontrak(): void
    {
        $kepala = $this->masuk('admin');

        $this->postJson('/api/v1/penginapan', [
            'nama' => 'Penginapan Kontrak',
            'geom' => ['type' => 'Point', 'coordinates' => [114.857, -3.425]],
            'kapasitas' => 50,
            'status' => 'tersedia',
        ], $kepala)->assertValidRequest()->assertValidResponse(201);

        $this->postJson('/api/v1/fasilitas-kebersihan', [
            'jenis' => 'air_wudhu',
            'nama' => 'Air Wudhu Kontrak',
            'geom' => ['type' => 'Point', 'coordinates' => [114.855, -3.424]],
            'kondisi' => 'baik',
        ], $kepala)->assertValidRequest()->assertValidResponse(201);
    }

    public function test_push_layanan_dari_antrean_offline_sesuai_kontrak(): void
    {
        $dapur = Dapur::create([
            'haul_id' => Haul::aktif()->id,
            'nama' => 'Dapur Antrean', 'kapasitas_porsi' => 1000,
            'geom' => Dapur::titikDariLatLng(-3.42, 114.86),
        ]);

        $this->postJson('/api/v1/sync/push', [
            'perangkat_id' => 'hp-dapur',
            'item' => [[
                'client_uuid' => (string) Str::uuid(),
                'jenis' => 'produksi_dapur',
                'target_id' => $dapur->id,
                'payload' => ['porsi_masak' => 120],
                'waktu' => now()->toIso8601String(),
            ]],
        ], $this->masuk('dapur1'))->assertValidRequest()->assertValidResponse(200);
    }

    public function test_dasbor_dan_rekap_sesuai_kontrak(): void
    {
        $this->getJson('/api/v1/dasbor', $this->masuk('admin'))->assertValidResponse(200);
        $this->getJson('/api/v1/laporan/rekap', $this->masuk('admin'))->assertValidResponse(200);
    }

    public function test_pengumuman_sesuai_kontrak(): void
    {
        $this->getJson('/api/v1/pengumuman', $this->masuk('admin'))->assertValidResponse(200);

        $id = $this->postJson('/api/v1/pengumuman', [
            'judul' => 'Pengumuman Kontrak',
            'isi' => 'Isi pengumuman untuk uji kontrak.',
            'sasaran' => 'semua_petugas',
        ], $this->masuk('admin'))->assertValidRequest()->assertValidResponse(201)->json('id');

        $this->postJson("/api/v1/pengumuman/{$id}/terbitkan", ['konfirmasi' => true], $this->masuk('admin'))
            ->assertValidRequest()->assertValidResponse(200);
    }

    private function claudePalsu(): ClaudePalsu
    {
        /** @var ClaudePalsu $claude */
        $claude = $this->app->make(TanyaClaude::class);

        return $claude;
    }

    public function test_webhook_wa_sesuai_kontrak(): void
    {
        $this->claudePalsu()->balasJson(['jenis_pesan' => 'lainnya']);

        $nilai = ['messages' => [[
            'id' => 'wamid.kontrak',
            'from' => '628115559999',
            'timestamp' => (string) now()->getTimestamp(),
            'type' => 'text',
            'text' => ['body' => 'Assalamualaikum'],
        ]]];
        $muatan = ['entry' => [['changes' => [['value' => $nilai]]]]];
        $badan = (string) json_encode($muatan);

        $this->call('POST', '/api/v1/webhook/wa', [], [], [], [
            'CONTENT_TYPE' => 'application/json',
            'HTTP_ACCEPT' => 'application/json',
            'HTTP_X_HUB_SIGNATURE_256' => 'sha256='.hash_hmac('sha256', $badan, (string) config('wa.app_secret')),
        ], $badan)->assertValidRequest()->assertValidResponse(200);
    }

    public function test_kotak_masuk_wa_sesuai_kontrak(): void
    {
        PesanWa::create([
            'wa_msg_id' => 'wamid.kontrak2',
            'dari_hp' => '628115558888',
            'isi' => 'Dompet hilang di parkiran',
            'diterima_at' => now(),
            'jenis' => 'laporan',
            'status' => 'draf_siap',
            'draf_ai' => [
                'jenis' => 'barang_hilang',
                'deskripsi' => 'Dompet hilang di area parkir.',
                'sumber' => 'wa',
                'client_uuid' => (string) Str::uuid(),
                'waktu' => now()->toIso8601String(),
            ],
            'keyakinan_ai' => 0.75,
        ]);

        $this->getJson('/api/v1/pesan-wa?status=draf_siap', $this->masuk('admin'))
            ->assertValidResponse(200);
    }

    public function test_jadikan_laporan_sesuai_kontrak(): void
    {
        $pesan = PesanWa::create([
            'wa_msg_id' => 'wamid.kontrak3',
            'dari_hp' => '628115557777',
            'isi' => 'Ada keributan di gerbang',
            'diterima_at' => now(),
            'jenis' => 'laporan',
            'status' => 'draf_siap',
        ]);

        $this->postJson("/api/v1/pesan-wa/{$pesan->id}/jadikan-laporan", [
            'jenis' => 'insiden',
            'deskripsi' => 'Keributan kecil di gerbang utama.',
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $this->masuk('admin'))->assertValidRequest()->assertValidResponse(201);
    }

    public function test_ringkasan_ai_sesuai_kontrak(): void
    {
        $this->claudePalsu()->balasJson([
            'isi' => 'Keadaan terkendali.',
            'rekomendasi' => [['teks' => 'Pertahankan rotasi relawan.', 'modul' => 'relawan']],
        ]);

        $this->postJson('/api/v1/ai/ringkasan', ['lingkup' => 'semua'], $this->masuk('admin'))
            ->assertValidRequest()->assertValidResponse(202);

        $this->getJson('/api/v1/ai/ringkasan', $this->masuk('admin'))->assertValidResponse(200);
    }

    public function test_ringkasan_ai_batas_biaya_sesuai_kontrak(): void
    {
        PemakaianAi::create([
            'fitur' => 'ringkasan',
            'biaya_usd' => (float) config('ai.batas_biaya_harian_usd'),
        ]);

        $this->postJson('/api/v1/ai/ringkasan', ['lingkup' => 'semua'], $this->masuk('admin'))
            ->assertValidResponse(503);
    }

    public function test_prediksi_sesuai_kontrak(): void
    {
        $haulLalu = Haul::create([
            'ke' => 22, 'nama' => 'Haul ke-22',
            'tanggal_puncak' => now()->subYear()->toDateString(), 'status' => 'selesai',
        ]);
        DataHistoris::create([
            'haul_id' => $haulLalu->id, 'metrik' => 'porsi_dapur_puncak',
            'objek_id' => null, 'nilai' => 9000,
        ]);
        $this->claudePalsu()->balasJson([]);

        $this->postJson('/api/v1/prediksi', [], $this->masuk('admin'))->assertValidResponse(202);
        $this->getJson('/api/v1/prediksi', $this->masuk('admin'))->assertValidResponse(200);
    }

    public function test_prediksi_tanpa_data_historis_sesuai_kontrak(): void
    {
        $this->postJson('/api/v1/prediksi', [], $this->masuk('admin'))->assertValidResponse(409);
    }

    public function test_chat_publik_sesuai_kontrak(): void
    {
        $this->claudePalsu()->balasJson([
            'jawaban' => 'Silakan lihat peta resmi untuk status kantong parkir.',
            'sumber' => ['snapshot'],
            'arahkan_ke_posko' => false,
        ]);

        $this->postJson('/api/v1/publik/chat', ['pesan' => 'Parkir di mana?'])
            ->assertValidRequest()->assertValidResponse(200);
    }

    public function test_chat_publik_ai_mati_sesuai_kontrak(): void
    {
        $this->claudePalsu()->matikan();

        $this->postJson('/api/v1/publik/chat', ['pesan' => 'Parkir di mana?'])
            ->assertValidResponse(503);
    }

    public function test_haul_sesuai_kontrak(): void
    {
        $kepala = $this->masuk('admin');

        $this->getJson('/api/v1/haul', $kepala)->assertValidResponse(200);

        $id = $this->postJson('/api/v1/haul', ['ke' => 24, 'nama' => 'Haul Kontrak'], $kepala)
            ->assertValidRequest()->assertValidResponse(201)->json('id');

        $this->patchJson("/api/v1/haul/{$id}", ['nama' => 'Haul Kontrak Ubah'], $kepala)
            ->assertValidRequest()->assertValidResponse(200);
    }

    public function test_zona_koordinasi_sesuai_kontrak(): void
    {
        $kepala = $this->masuk('admin');

        $this->getJson('/api/v1/zona-koordinasi', $kepala)->assertValidResponse(200);

        $id = $this->postJson('/api/v1/zona-koordinasi', [
            'haul_id' => Haul::aktif()->id, 'nomor' => 12, 'nama' => 'Zona Kontrak', 'frekuensi_radio' => '147.200',
        ], $kepala)->assertValidRequest()->assertValidResponse(201)->json('id');

        $this->patchJson("/api/v1/zona-koordinasi/{$id}", [
            'haul_id' => Haul::aktif()->id, 'nomor' => 12, 'nama' => 'Zona Kontrak Ubah',
        ], $kepala)->assertValidRequest()->assertValidResponse(200);
    }

    public function test_posko_sesuai_kontrak(): void
    {
        $kepala = $this->masuk('admin');

        $this->getJson('/api/v1/posko', $kepala)->assertValidResponse(200);

        $id = $this->postJson('/api/v1/posko', [
            'zona_koordinasi_id' => ZonaKoordinasi::value('id'), 'nama' => 'Posko Kontrak',
            'geom' => ['type' => 'Point', 'coordinates' => [114.858, -3.427]],
        ], $kepala)->assertValidRequest()->assertValidResponse(201)->json('id');

        $this->patchJson("/api/v1/posko/{$id}", [
            'zona_koordinasi_id' => ZonaKoordinasi::value('id'), 'nama' => 'Posko Kontrak',
            'geom' => ['type' => 'Point', 'coordinates' => [114.858, -3.427]], 'aktif' => false,
        ], $kepala)->assertValidRequest()->assertValidResponse(200);
    }

    public function test_subposko_sesuai_kontrak(): void
    {
        $kepala = $this->masuk('admin');

        $this->getJson('/api/v1/subposko', $kepala)->assertValidResponse(200);

        $id = $this->postJson('/api/v1/subposko', [
            'posko_id' => Posko::value('id'), 'nama' => 'Subposko Kontrak', 'boleh_perempuan' => true,
        ], $kepala)->assertValidRequest()->assertValidResponse(201)->json('id');

        $this->patchJson("/api/v1/subposko/{$id}", [
            'posko_id' => Posko::value('id'), 'nama' => 'Subposko Kontrak', 'aktif' => false,
        ], $kepala)->assertValidRequest()->assertValidResponse(200);
    }

    public function test_organisasi_sesuai_kontrak(): void
    {
        $kepala = $this->masuk('admin');

        $this->getJson('/api/v1/organisasi', $kepala)->assertValidResponse(200);

        $id = $this->postJson('/api/v1/organisasi', ['nama' => 'Organisasi Kontrak', 'jenis' => 'mitra'], $kepala)
            ->assertValidRequest()->assertValidResponse(201)->json('id');

        $this->patchJson("/api/v1/organisasi/{$id}", [
            'nama' => 'Organisasi Kontrak', 'jenis' => 'mitra', 'aktif' => false,
        ], $kepala)->assertValidRequest()->assertValidResponse(200);
    }

    public function test_pengguna_sesuai_kontrak(): void
    {
        $kepala = $this->masuk('admin');

        $this->getJson('/api/v1/pengguna', $kepala)->assertValidResponse(200);

        $id = $this->postJson('/api/v1/pengguna', [
            'nama' => 'Petugas Kontrak', 'username' => 'petugaskontrak', 'password' => 'sandi-panjang-sekali',
            'peran' => 'petugas', 'modul' => ['parkir'],
        ], $kepala)->assertValidRequest()->assertValidResponse(201)->json('id');

        $this->patchJson("/api/v1/pengguna/{$id}", [
            'nama' => 'Petugas Kontrak', 'username' => 'petugaskontrak', 'peran' => 'petugas', 'aktif' => false,
        ], $kepala)->assertValidRequest()->assertValidResponse(200);
    }

    public function test_data_historis_sesuai_kontrak(): void
    {
        $kepala = $this->masuk('admin');

        $this->getJson('/api/v1/data-historis', $kepala)->assertValidResponse(200);

        $this->postJson('/api/v1/data-historis', [
            'haul_id' => Haul::aktif()->id, 'metrik' => 'uji_kontrak', 'nilai' => 42,
        ], $kepala)->assertValidRequest()->assertValidResponse(201);

        $id = DataHistoris::where('metrik', 'uji_kontrak')->value('id');
        $this->patchJson("/api/v1/data-historis/{$id}", [
            'haul_id' => Haul::aktif()->id, 'metrik' => 'uji_kontrak', 'nilai' => 43,
        ], $kepala)->assertValidRequest()->assertValidResponse(200);
    }

    public function test_wilayah_sesuai_kontrak(): void
    {
        $this->getJson('/api/v1/wilayah', $this->masuk('parkir1'))->assertValidResponse(200);
    }
}
