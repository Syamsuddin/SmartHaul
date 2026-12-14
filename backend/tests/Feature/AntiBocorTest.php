<?php

namespace Tests\Feature;

use App\Models\Relawan;
use Illuminate\Foundation\Testing\RefreshDatabase;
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
}
