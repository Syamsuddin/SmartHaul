<?php

namespace Tests\Feature;

use App\Actions\Relawan\TerbitkanKartu;
use App\Models\Haul;
use App\Models\Laporan;
use App\Models\Pengguna;
use App\Models\Penugasan;
use App\Models\PesanWa;
use App\Models\Posko;
use App\Models\Relawan;
use App\Services\Claude\ClaudePalsu;
use App\Services\Claude\TanyaClaude;
use App\Support\Nik;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Str;
use Tests\TestCase;

/**
 * Gerbang kebocoran (docs/13, docs/21). Cacat sistem lama: endpoint peta publik
 * mengirim kolom user & password subposko. Tes ini menolaknya untuk selamanya.
 */
class AntiBocorTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    /** Kunci yang tidak boleh muncul di respons mana pun yang dibaca peran rendah/publik. */
    private const TERLARANG = ['password', 'nik', 'nik_hash', 'alamat', 'foto_ktp_path', 'pas_foto_path',
        'remember_token', 'token', 'pelapor_hp', 'data_anak', 'dari_hp', 'user'];

    /** @return list<string> jalur kunci yang melanggar */
    private function pindai(mixed $data, string $jalur = ''): array
    {
        $temuan = [];
        if (is_array($data)) {
            foreach ($data as $kunci => $nilai) {
                $jalurKini = $jalur === '' ? (string) $kunci : $jalur.'.'.$kunci;
                if (is_string($kunci) && in_array(strtolower($kunci), self::TERLARANG, true)) {
                    $temuan[] = $jalurKini;
                }
                $temuan = array_merge($temuan, $this->pindai($nilai, $jalurKini));
            }
        }

        return $temuan;
    }

    public function test_peta_tidak_memuat_kolom_akun_atau_pribadi(): void
    {
        $data = $this->getJson('/api/v1/peta', $this->masuk('admin'))->assertOk()->json();

        $this->assertSame([], $this->pindai($data), 'lapisan peta hanya kolom tampilan');
    }

    public function test_sync_pull_untuk_petugas_bersih(): void
    {
        $data = $this->getJson('/api/v1/sync/pull?sejak=2000-01-01T00:00:00%2B08:00', $this->masuk('parkir1'))
            ->assertOk()->json();

        $this->assertSame([], $this->pindai($data));
    }

    public function test_sync_pull_untuk_relawan_bersih(): void
    {
        $data = $this->getJson('/api/v1/sync/pull?sejak=2000-01-01T00:00:00%2B08:00', $this->masuk('relawan1'))
            ->assertOk()->json();

        $this->assertSame([], $this->pindai($data));
    }

    public function test_snapshot_publik_bersih_dari_kolom_akun_dan_pribadi(): void
    {
        // Cacat sistem lama: endpoint peta publik mengirim kolom user & password
        // subposko. Snapshot SmartHaul tidak boleh mengulanginya (docs/16).
        $data = $this->getJson('/api/v1/publik/snapshot')->assertOk()->json();

        $this->assertSame([], $this->pindai($data));
        $this->assertCount(638, $data['titik']['features']);
    }

    public function test_snapshot_tidak_memuat_angka_internal_kantong_parkir(): void
    {
        $kp = collect($this->getJson('/api/v1/publik/snapshot')->json('kantong_parkir'))->first();

        // Jemaah cukup tahu status; kapasitas dan terisi adalah angka operasional.
        $this->assertSame(['kode', 'nama', 'zona_stiker_id', 'titik', 'jarak_km', 'shuttle', 'status'], array_keys($kp));
        $this->assertArrayNotHasKey('terisi', $kp);
        $this->assertArrayNotHasKey('kapasitas', $kp);
    }

    public function test_profil_tidak_membocorkan_sandi_atau_token(): void
    {
        $data = $this->getJson('/api/v1/me', $this->masuk('admin'))->assertOk()->json();

        $this->assertSame([], $this->pindai($data));
        $this->assertArrayHasKey('peran', $data);
    }

    public function test_respons_login_hanya_membawa_token_dan_profil_aman(): void
    {
        $data = $this->postJson('/api/v1/auth/login', [
            'login' => 'admin', 'password' => $this->sandiDemo(), 'perangkat' => 'uji',
        ])->assertOk()->json();

        $this->assertSame([], $this->pindai($data['pengguna']));
        $this->assertArrayNotHasKey('password', $data['pengguna']);
    }

    public function test_model_relawan_menyembunyikan_nik(): void
    {
        $relawan = new Relawan(['nama_lengkap' => 'Uji', 'nik' => '6301010101010001']);

        $this->assertArrayNotHasKey('nik', $relawan->toArray());
        $this->assertArrayNotHasKey('nik_hash', $relawan->toArray());
    }

    public function test_galat_tidak_membocorkan_detail_teknis(): void
    {
        $respons = $this->getJson('/api/v1/sync/pull', $this->masuk('admin'))->assertStatus(422);

        $isi = $respons->getContent();
        $this->assertStringNotContainsString('SQLSTATE', $isi);
        $this->assertStringNotContainsString('vendor/', $isi);
        $this->assertStringNotContainsString('Exception', $isi);
    }

    public function test_daftar_relawan_untuk_relawan_bersih(): void
    {
        $relawan = Relawan::create([
            'nama_lengkap' => 'Relawan Bocor',
            'nik' => '6303010101900051',
            'nik_hash' => Nik::hash('6303010101900051'),
            'alamat' => 'Jalan Rahasia',
            'qr_token' => Str::random(32),
            'status_keanggotaan' => 'aktif',
        ]);
        Pengguna::where('username', 'relawan1')->update(['relawan_id' => $relawan->id]);

        $respons = $this->getJson('/api/v1/relawan', $this->masuk('relawan1'))->assertOk();

        $this->assertSame([], $this->pindai($respons->json()), 'relawan tidak menerima field pribadi');
        $this->assertStringNotContainsString('6303010101900051', $respons->getContent(),
            'NIK utuh tidak boleh muncul di badan respons dalam bentuk apa pun');
    }

    public function test_laporan_untuk_petugas_tanpa_pelapor_hp_dan_data_anak(): void
    {
        $this->postJson('/api/v1/laporan', [
            'jenis' => 'anak_hilang',
            'deskripsi' => 'Anak terpisah di gerbang utara.',
            'pelapor_hp' => '081299999999',
            'data_anak' => ['nama' => 'Anak', 'usia' => 5],
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $this->masuk('parkir1'))->assertCreated();

        $respons = $this->getJson('/api/v1/laporan', $this->masuk('parkir1'))->assertOk();

        $this->assertSame([], $this->pindai($respons->json()),
            'petugas melihat laporannya sendiri tanpa nomor pelapor dan data anak');
        $this->assertStringNotContainsString('081299999999', $respons->getContent());
    }

    public function test_kartu_relawan_tidak_memuat_nik_utuh(): void
    {
        $relawan = Relawan::create([
            'nama_lengkap' => 'Relawan Kartu',
            'nik' => '6303010101900052',
            'nik_hash' => Nik::hash('6303010101900052'),
            'qr_token' => Str::random(32),
            'status_keanggotaan' => 'aktif',
        ]);

        $html = app(TerbitkanKartu::class)->html($relawan);

        $this->assertStringNotContainsString('6303010101900052', $html);
        $this->assertStringContainsString('****0052', $html);
    }

    private function claudePalsu(): ClaudePalsu
    {
        /** @var ClaudePalsu $claude */
        $claude = $this->app->make(TanyaClaude::class);

        return $claude;
    }

    public function test_jawaban_chat_publik_bersih_dari_kolom_pribadi(): void
    {
        $this->claudePalsu()->balasJson([
            'jawaban' => 'Silakan lihat peta resmi.',
            'sumber' => ['snapshot'],
            'arahkan_ke_posko' => false,
        ]);

        $isi = $this->postJson('/api/v1/publik/chat', ['pesan' => 'Parkir di mana?'])->assertOk()->json();

        $this->assertSame([], $this->pindai($isi));
    }

    public function test_konteks_chat_tidak_memuat_data_laporan_atau_pelapor(): void
    {
        $pengguna = Pengguna::where('username', 'admin')->firstOrFail();
        Laporan::create([
            'id' => (string) Str::uuid(),
            'haul_id' => Haul::aktif()->id,
            'jenis' => 'anak_hilang',
            'deskripsi' => 'Anak hilang di dekat gerbang.',
            'pelapor_nama' => 'Hamdan Rahasia',
            'pelapor_hp' => '628119998877',
            'data_anak' => ['nama' => 'Aisyah Rahasia', 'usia' => 6],
            'dibuat_oleh' => $pengguna->id,
            'client_uuid' => (string) Str::uuid(),
            'dibuat_at' => now(),
        ]);

        $this->claudePalsu()->balasJson(['jawaban' => 'ok']);
        $this->postJson('/api/v1/publik/chat', ['pesan' => 'Ada kabar anak hilang?'])->assertOk();

        // Chatbot hanya boleh melihat snapshot publik dan FAQ. Bila suatu saat ada
        // yang "memperkaya" konteksnya dengan kueri laporan, tes inilah yang jatuh.
        $konteks = $this->claudePalsu()->panggilan[0]['pesan'];
        $this->assertStringNotContainsString('Hamdan Rahasia', $konteks);
        $this->assertStringNotContainsString('628119998877', $konteks);
        $this->assertStringNotContainsString('Aisyah Rahasia', $konteks);
    }

    public function test_kotak_masuk_wa_tidak_membocorkan_nomor_pengirim(): void
    {
        PesanWa::create([
            'wa_msg_id' => 'wamid.bocor',
            'dari_hp' => '628117776655',
            'isi' => 'Halo panitia',
            'diterima_at' => now(),
            'jenis' => 'lainnya',
            'status' => 'baru',
        ]);

        $isi = $this->getJson('/api/v1/pesan-wa', $this->masuk('admin'))->assertOk()->json();

        $this->assertSame([], $this->pindai($isi));
        $this->assertStringNotContainsString('628117776655', (string) json_encode($isi));
    }

    /**
     * Temuan review B1 (T1). Pemindai kunci terlarang TIDAK menangkap kebocoran ini:
     * `penugasan` beserta `relawan_nama` tidak memuat satu pun kunci terlarang,
     * sehingga test_sync_pull_untuk_petugas_bersih lulus sementara seluruh
     * penugasan tetap terkirim. Kebocoran lingkup harus diuji dengan menghitung
     * BARISNYA, bukan dengan memindai nama kunci.
     */
    public function test_sync_pull_tidak_mengirim_penugasan_kepada_petugas(): void
    {
        $this->buatPenugasan();

        $data = $this->getJson('/api/v1/sync/pull?sejak=2000-01-01T00:00:00%2B08:00', $this->masuk('parkir1'))
            ->assertOk()->json();

        $this->assertSame([], $data['penugasan'], 'docs/05 memberi petugas tanda ✗ pada baris penugasan.');
    }

    public function test_sync_pull_tidak_mengirim_penugasan_luar_organisasi_kepada_koordinator_mitra(): void
    {
        // Penugasan ini milik relawan TANPA organisasi, jadi bukan lingkup koordmitra.
        $this->buatPenugasan();

        $data = $this->getJson('/api/v1/sync/pull?sejak=2000-01-01T00:00:00%2B08:00', $this->masuk('koordmitra'))
            ->assertOk()->json();

        $this->assertSame([], $data['penugasan'], 'Koordinator mitra hanya melihat penugasan relawan organisasinya.');
    }

    public function test_sync_pull_tetap_mengirim_penugasan_kepada_relawan_yang_bersangkutan(): void
    {
        // Pagar tidak boleh menutup yang memang berhak: relawan melihat tugasnya sendiri.
        $penugasan = $this->buatPenugasan();
        $relawan = Pengguna::where('username', 'relawan1')->firstOrFail();
        $relawan->forceFill(['relawan_id' => $penugasan->relawan_id])->save();

        $data = $this->getJson('/api/v1/sync/pull?sejak=2000-01-01T00:00:00%2B08:00', $this->masuk('relawan1'))
            ->assertOk()->json();

        $this->assertCount(1, $data['penugasan']);
    }

    private function buatPenugasan(): Penugasan
    {
        $nik = '6303010101900077';
        $relawan = Relawan::create([
            'nama_lengkap' => 'Relawan Lingkup Uji',
            'nik' => $nik,
            'nik_hash' => Nik::hash($nik),
            'qr_token' => Str::random(32),
            'status_keanggotaan' => 'aktif',
        ]);

        return Penugasan::create([
            'relawan_id' => $relawan->id,
            'haul_id' => Haul::aktif()->id,
            'posko_id' => Posko::query()->firstOrFail()->id,
            'status' => 'aktif',
        ]);
    }
}
