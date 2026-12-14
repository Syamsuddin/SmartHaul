<?php

namespace Tests\Feature;

use App\Actions\Relawan\TerbitkanKartu;
use App\Models\Haul;
use App\Models\LogAudit;
use App\Models\Pengguna;
use App\Models\Penugasan;
use App\Models\Posko;
use App\Models\Relawan;
use App\Support\Nik;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;
use Illuminate\Testing\TestResponse;
use Tests\TestCase;

/** Kriteria docs/23 § F-01 — relawan, verifikasi, kartu, check-in, dokumen. */
class RelawanTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    /** @param array<string, mixed> $ubah */
    private function daftar(array $ubah = [], string $akun = 'admin'): TestResponse
    {
        return $this->postJson('/api/v1/relawan', array_merge([
            'nama_lengkap' => 'Ahmad Relawan',
            'nik' => '6303010101900001',
            'hp' => '081234567890',
            'alamat' => 'Jalan Sekumpul 1',
            'tanggal_lahir' => '1990-01-01',
            'golongan_darah' => 'O',
            'persetujuan' => true,
        ], $ubah), $this->masuk($akun));
    }

    private function poskoZona(string $akunKoordinator): Posko
    {
        $zona = Pengguna::where('username', $akunKoordinator)->firstOrFail()->zona_koordinasi_id;

        return Posko::where('zona_koordinasi_id', $zona)->firstOrFail();
    }

    private function relawanAktif(string $akunKoordinator = 'koord1'): Relawan
    {
        $relawan = Relawan::create([
            'nama_lengkap' => 'Relawan Aktif',
            'nik' => '6303010101900009',
            'nik_hash' => Nik::hash('6303010101900009'),
            'hp' => '081200000009',
            'alamat' => 'Jalan Martapura',
            'qr_token' => Str::random(32),
            'status_keanggotaan' => 'aktif',
        ]);

        Penugasan::create([
            'relawan_id' => $relawan->id,
            'haul_id' => Haul::aktif()->id,
            'posko_id' => $this->poskoZona($akunKoordinator)->id,
            'status' => 'aktif',
        ]);

        return $relawan;
    }

    public function test_nik_disimpan_terenkripsi_dan_berhash_unik(): void
    {
        $respons = $this->daftar()->assertCreated();
        $id = $respons->json('id');

        $mentah = DB::table('relawan')->where('id', $id)->first();
        $this->assertNotNull($mentah);
        $this->assertStringNotContainsString('6303010101900001', (string) $mentah->nik,
            'kolom nik tidak boleh menyimpan NIK apa adanya');
        $this->assertSame(Nik::hash('6303010101900001'), $mentah->nik_hash);
        $this->assertSame('****0001', $respons->json('nik_tersamar'));
        $this->assertSame('calon', $respons->json('status_keanggotaan'));
    }

    public function test_nik_yang_sama_ditolak_422_pada_field_nik(): void
    {
        $this->daftar()->assertCreated();

        $this->daftar(['nama_lengkap' => 'Orang Lain'])
            ->assertStatus(422)
            ->assertJsonPath('error.code', 'validasi')
            ->assertJsonPath('error.details.nik.0', 'NIK ini sudah terdaftar sebagai relawan.');

        $this->assertSame(1, Relawan::count());
    }

    public function test_nik_bukan_16_digit_ditolak(): void
    {
        $this->daftar(['nik' => '630301010190'])->assertStatus(422);
        $this->assertSame(0, Relawan::count());
    }

    public function test_kartu_hanya_terbit_setelah_relawan_aktif(): void
    {
        $id = $this->daftar()->assertCreated()->json('id');

        $this->getJson("/api/v1/relawan/{$id}/kartu", $this->masuk('admin'))
            ->assertStatus(409)
            ->assertJsonPath('error.code', 'status_tidak_sesuai');

        $this->postJson("/api/v1/relawan/{$id}/verifikasi", ['keputusan' => 'aktif'], $this->masuk('admin'))
            ->assertOk()
            ->assertJsonPath('status_keanggotaan', 'aktif');

        $respons = $this->get("/api/v1/relawan/{$id}/kartu", $this->masuk('admin'))->assertOk();
        $this->assertSame('application/pdf', $respons->headers->get('Content-Type'));
        $this->assertStringStartsWith('%PDF', $respons->getContent());
    }

    public function test_kartu_memuat_qr_token_relawan(): void
    {
        $relawan = $this->relawanAktif();

        $html = app(TerbitkanKartu::class)->html($relawan);

        $this->assertStringContainsString($relawan->qr_token, $html);

        // QR ditanam sebagai data URI, bukan <svg> sebaris: dompdf tidak merender SVG
        // sebaris (README § Limitations), jadi kartunya akan terbit tanpa QR tergambar.
        $this->assertMatchesRegularExpression('#src="data:image/svg\+xml;base64,([A-Za-z0-9+/=]+)"#', $html);
        preg_match('#src="data:image/svg\+xml;base64,([A-Za-z0-9+/=]+)"#', $html, $cocok);
        $svg = (string) base64_decode($cocok[1], true);
        $this->assertStringContainsString('<svg', $svg);
        $this->assertStringNotContainsString('<svg', str_replace($cocok[0], '', $html),
            'tidak boleh ada SVG sebaris yang tersisa di kartu');
        $this->assertStringNotContainsString('6303010101900009', $html, 'NIK utuh tidak boleh tercetak di kartu');
    }

    public function test_verifikasi_ulang_relawan_aktif_ditolak_409(): void
    {
        $relawan = $this->relawanAktif();

        $this->postJson("/api/v1/relawan/{$relawan->id}/verifikasi", ['keputusan' => 'ditolak'], $this->masuk('admin'))
            ->assertStatus(409)
            ->assertJsonPath('error.code', 'status_tidak_sesuai');
    }

    public function test_checkin_dari_qr_mengisi_checkin_at_dan_idempoten(): void
    {
        $relawan = $this->relawanAktif();
        $clientUuid = (string) Str::uuid();
        $isi = ['qr_token' => $relawan->qr_token, 'client_uuid' => $clientUuid, 'waktu' => now()->toIso8601String()];

        $pertama = $this->postJson('/api/v1/checkin', $isi, $this->masuk('parkir1'))->assertCreated();
        $this->assertNotNull($pertama->json('checkin_at'));

        $kedua = $this->postJson('/api/v1/checkin', $isi, $this->masuk('parkir1'))->assertOk();
        $this->assertSame($pertama->json('checkin_at'), $kedua->json('checkin_at'),
            'kiriman ulang tidak boleh menggeser jam check-in');
        $this->assertSame(1, Penugasan::whereNotNull('checkin_at')->count());
    }

    public function test_checkin_qr_tak_dikenal_404_dan_tanpa_penugasan_409(): void
    {
        $this->postJson('/api/v1/checkin', [
            'qr_token' => Str::random(32),
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $this->masuk('parkir1'))->assertNotFound();

        $relawan = Relawan::create([
            'nama_lengkap' => 'Tanpa Tugas',
            'nik' => '6303010101900077',
            'nik_hash' => Nik::hash('6303010101900077'),
            'qr_token' => Str::random(32),
            'status_keanggotaan' => 'aktif',
        ]);

        $this->postJson('/api/v1/checkin', [
            'qr_token' => $relawan->qr_token,
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $this->masuk('parkir1'))->assertStatus(409);
    }

    public function test_penugasan_hanya_untuk_relawan_aktif(): void
    {
        $id = $this->daftar()->assertCreated()->json('id');

        $this->postJson('/api/v1/penugasan', [
            'relawan_id' => $id,
            'posko_id' => $this->poskoZona('koord1')->id,
        ], $this->masuk('admin'))
            ->assertStatus(409)
            ->assertJsonPath('error.code', 'status_tidak_sesuai');
    }

    public function test_relawan_tidak_menerima_field_pribadi_bahkan_miliknya_sendiri(): void
    {
        $sendiri = $this->relawanAktif();
        Pengguna::where('username', 'relawan1')->update(['relawan_id' => $sendiri->id]);

        $data = $this->getJson('/api/v1/relawan', $this->masuk('relawan1'))->assertOk()->json('data.0');

        foreach (['nik', 'alamat', 'tanggal_lahir', 'golongan_darah'] as $kunci) {
            $this->assertArrayNotHasKey($kunci, $data, "field {$kunci} harus hilang, bukan null");
        }
        $this->assertArrayHasKey('nik_tersamar', $data);
    }

    public function test_petugas_tidak_boleh_membaca_daftar_relawan(): void
    {
        $this->relawanAktif();

        // docs/05 memberi petugas tanda ✗ pada baris data relawan, bukan baca-saja.
        $this->getJson('/api/v1/relawan', $this->masuk('parkir1'))->assertForbidden();
    }

    public function test_admin_menerima_field_pribadi(): void
    {
        $this->relawanAktif();

        $data = $this->getJson('/api/v1/relawan', $this->masuk('admin'))->assertOk()->json('data.0');

        $this->assertSame('6303010101900009', $data['nik']);
        $this->assertArrayHasKey('alamat', $data);
    }

    public function test_dokumen_relawan_dicatat_di_log_audit_dan_terbatas_lingkup(): void
    {
        Storage::fake('local');
        $relawan = $this->relawanAktif('koord1');
        $relawan->forceFill(['foto_ktp_path' => 'dokumen_relawan/'.$relawan->id.'/foto_ktp-abc.jpg'])->save();
        Storage::disk('local')->put($relawan->foto_ktp_path, 'jpeg-palsu');

        $this->get("/api/v1/relawan/{$relawan->id}/dokumen/foto_ktp", $this->masuk('koord1'))
            ->assertOk()
            ->assertHeader('Content-Type', 'image/jpeg');

        $this->assertSame(1, LogAudit::where('aksi', 'lihat_dokumen')->where('entitas_id', $relawan->id)->count());

        $this->get("/api/v1/relawan/{$relawan->id}/dokumen/foto_ktp", $this->masuk('koord2'))
            ->assertForbidden();

        $this->assertSame(1, LogAudit::where('aksi', 'lihat_dokumen')->count(),
            'akses yang ditolak tidak menambah baris lihat_dokumen');
    }

    public function test_impor_csv_menerima_baris_sah_dan_menolak_sisanya_dengan_nomor_baris(): void
    {
        $csv = "nama_lengkap,nik,hp,divisi\n"
            ."Relawan Satu,6303010101900011,081200000011,Lalu Lintas\n"
            ."Relawan Dua,123,081200000012,Dapur\n"
            ."Relawan Tiga,6303010101900013,081200000013,Kesehatan\n"
            ."Relawan Empat,6303010101900011,081200000014,Parkir\n";

        $respons = $this->post('/api/v1/relawan/impor', [
            'berkas' => UploadedFile::fake()->createWithContent('relawan.csv', $csv),
        ], $this->masuk('admin'))->assertStatus(202);

        $this->assertSame(2, $respons->json('diterima'));
        $this->assertSame(2, $respons->json('ditolak'));
        $this->assertSame(3, $respons->json('galat.0.baris'));
        $this->assertSame('NIK harus 16 digit.', $respons->json('galat.0.pesan'));
        $this->assertSame(5, $respons->json('galat.1.baris'));
        $this->assertSame('NIK sudah terdaftar.', $respons->json('galat.1.pesan'));
        $this->assertSame(2, Relawan::count());
    }

    public function test_relawan_hanya_melihat_dirinya_sendiri(): void
    {
        $milikOrang = $this->relawanAktif();
        $sendiri = Relawan::create([
            'nama_lengkap' => 'Relawan Demo',
            'nik' => '6303010101900055',
            'nik_hash' => Nik::hash('6303010101900055'),
            'qr_token' => Str::random(32),
            'status_keanggotaan' => 'aktif',
        ]);
        Pengguna::where('username', 'relawan1')->update(['relawan_id' => $sendiri->id]);

        $data = $this->getJson('/api/v1/relawan', $this->masuk('relawan1'))->assertOk()->json('data');

        $this->assertCount(1, $data);
        $this->assertSame($sendiri->id, $data[0]['id']);
        $this->assertNotSame($milikOrang->id, $data[0]['id']);
    }

    public function test_petugas_tidak_boleh_mendaftarkan_relawan(): void
    {
        $this->daftar([], 'parkir1')->assertForbidden();
        $this->assertSame(0, Relawan::count());
    }

    public function test_relawan_tidak_bisa_menyunting_datanya_sendiri(): void
    {
        $sendiri = $this->relawanAktif();
        Pengguna::where('username', 'relawan1')->update(['relawan_id' => $sendiri->id]);

        $this->patchJson("/api/v1/relawan/{$sendiri->id}", [
            'nik' => '6303010101999999',
        ], $this->masuk('relawan1'))->assertForbidden();

        $this->assertSame(Nik::hash('6303010101900009'), $sendiri->refresh()->nik_hash,
            'NIK terverifikasi tidak boleh diganti tanpa tinjauan koordinator');
    }

    public function test_koordinator_organisasi_tidak_melihat_relawan_organisasi_lain(): void
    {
        $this->relawanAktif();

        $data = $this->getJson('/api/v1/relawan', $this->masuk('koordmitra'))->assertOk()->json('data');

        $this->assertSame([], $data);
    }

    public function test_nik_pada_kolom_bytea_benar_benar_bukan_plaintext(): void
    {
        $this->daftar()->assertCreated();

        // bytea dikembalikan PDO sebagai stream: meng-cast-nya ke string hanya
        // menghasilkan "Resource id #n", sehingga asersi plaintext jadi hampa.
        $mentah = DB::table('relawan')->value('nik');
        $isi = is_resource($mentah) ? (string) stream_get_contents($mentah) : (string) $mentah;

        $this->assertNotSame('', $isi);
        $this->assertStringNotContainsString('6303010101900001', $isi);
        $this->assertStringNotContainsString('Resource id', $isi);
    }

    public function test_koordinator_tidak_bisa_menugaskan_ke_posko_zona_lain(): void
    {
        $relawan = $this->relawanAktif('koord1');
        $poskoZonaLain = $this->poskoZona('koord2');

        $this->postJson('/api/v1/penugasan', [
            'relawan_id' => $relawan->id,
            'posko_id' => $poskoZonaLain->id,
            'tanggal_mulai' => now()->addDays(10)->toDateString(),
            'tanggal_selesai' => now()->addDays(11)->toDateString(),
        ], $this->masuk('koord1'))
            ->assertForbidden()
            ->assertJsonPath('error.code', 'di_luar_lingkup');
    }

    public function test_penugasan_beririsan_ditolak_409_bukan_500(): void
    {
        $relawan = $this->relawanAktif('koord1');
        $posko = $this->poskoZona('koord1')->id;

        // relawanAktif() sudah membuat satu penugasan aktif tanpa batas tanggal,
        // sehingga rentang apa pun beririsan dengannya.
        $this->postJson('/api/v1/penugasan', [
            'relawan_id' => $relawan->id,
            'posko_id' => $posko,
            'tanggal_mulai' => now()->toDateString(),
            'tanggal_selesai' => now()->addDay()->toDateString(),
        ], $this->masuk('admin'))
            ->assertStatus(409)
            ->assertJsonPath('error.code', 'status_tidak_sesuai');
    }

    public function test_checkin_dengan_penugasan_id_selesai_ditolak(): void
    {
        $relawan = $this->relawanAktif();
        $penugasan = Penugasan::where('relawan_id', $relawan->id)->firstOrFail();
        $penugasan->forceFill(['status' => 'selesai'])->save();

        $this->postJson('/api/v1/checkin', [
            'qr_token' => $relawan->qr_token,
            'penugasan_id' => $penugasan->id,
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $this->masuk('parkir1'))->assertStatus(409);

        $this->assertNull($penugasan->refresh()->checkin_at);
    }

    public function test_pemindaian_kedua_dengan_uuid_berbeda_tidak_menggeser_jam_checkin(): void
    {
        $relawan = $this->relawanAktif();

        $pertama = $this->postJson('/api/v1/checkin', [
            'qr_token' => $relawan->qr_token,
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->subMinutes(30)->toIso8601String(),
        ], $this->masuk('parkir1'))->assertCreated();

        $kedua = $this->postJson('/api/v1/checkin', [
            'qr_token' => $relawan->qr_token,
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $this->masuk('parkir1'))->assertOk();

        $this->assertSame($pertama->json('checkin_at'), $kedua->json('checkin_at'),
            'check-in pertama menang; pemindaian ulang tidak menimpa jamnya');
    }

    public function test_dokumen_bukan_jpeg_ditolak(): void
    {
        $this->daftar(['pas_foto_base64' => base64_encode('ini-bukan-gambar')])
            ->assertStatus(422);

        $this->assertSame(0, Relawan::count(), 'pendaftaran tidak boleh lolos dengan foto yang tak terpakai');
    }

    public function test_impor_menjaga_alamat_berbaris_banyak_di_dalam_tanda_kutip(): void
    {
        $csv = "nama_lengkap,nik,hp,alamat\n"
            ."\"Relawan Berbaris\",6303010101900061,081200000061,\"Jalan Sekumpul No. 1\nRT 03 RW 02\"\n"
            ."Relawan Biasa,6303010101900062,081200000062,Jalan Martapura\n";

        $respons = $this->post('/api/v1/relawan/impor', [
            'berkas' => UploadedFile::fake()->createWithContent('relawan.csv', $csv),
        ], $this->masuk('admin'))->assertStatus(202);

        // Pemotongan naif per baris memecah satu relawan jadi dua dan memunculkan
        // baris tolak palsu; fgetcsv menjaga baris baru tetap di dalam fieldnya.
        $this->assertSame(2, $respons->json('diterima'));
        $this->assertSame(0, $respons->json('ditolak'));

        $berbaris = Relawan::where('nik_hash', Nik::hash('6303010101900061'))->firstOrFail();
        $this->assertStringContainsString('RT 03 RW 02', (string) $berbaris->alamat);
    }
}
