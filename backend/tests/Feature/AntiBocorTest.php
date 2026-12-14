<?php

namespace Tests\Feature;

use App\Actions\Relawan\TerbitkanKartu;
use App\Models\Pengguna;
use App\Models\Relawan;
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
}
