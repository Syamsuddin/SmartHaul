<?php

namespace Tests\Feature;

use App\Actions\Laporan\HapusDataAnak;
use App\Models\Haul;
use App\Models\Laporan;
use App\Models\LogAudit;
use App\Models\Pengguna;
use App\Models\Penugasan;
use App\Models\Posko;
use App\Models\Relawan;
use App\Support\Nik;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;
use Illuminate\Testing\TestResponse;
use Tests\TestCase;

/** Kriteria docs/23 § F-06 — laporan kejadian, penugasan, retensi data anak. */
class LaporanTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private function posko(string $akunKoordinator = 'koord1'): Posko
    {
        $zona = Pengguna::where('username', $akunKoordinator)->firstOrFail()->zona_koordinasi_id;

        return Posko::where('zona_koordinasi_id', $zona)->firstOrFail();
    }

    private function relawanAktif(string $akunKoordinator = 'koord1'): Relawan
    {
        $relawan = Relawan::create([
            'nama_lengkap' => 'Relawan Penanganan',
            'nik' => '6303010101900021',
            'nik_hash' => Nik::hash('6303010101900021'),
            'qr_token' => Str::random(32),
            'status_keanggotaan' => 'aktif',
        ]);

        Penugasan::create([
            'relawan_id' => $relawan->id,
            'haul_id' => Haul::aktif()->id,
            'posko_id' => $this->posko($akunKoordinator)->id,
            'status' => 'aktif',
        ]);

        return $relawan;
    }

    /** @param array<string, mixed> $ubah */
    private function buat(array $ubah = [], string $akun = 'admin'): TestResponse
    {
        return $this->postJson('/api/v1/laporan', array_merge([
            'jenis' => 'insiden',
            'deskripsi' => 'Pagar pembatas roboh di dekat gerbang timur.',
            'posko_id' => $this->posko()->id,
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $ubah), $this->masuk($akun));
    }

    public function test_laporan_lahir_berstatus_baru_dan_idempoten(): void
    {
        $clientUuid = (string) Str::uuid();

        $pertama = $this->buat(['client_uuid' => $clientUuid])->assertCreated();
        $this->assertSame('baru', $pertama->json('status'));
        $this->assertSame('normal', $pertama->json('prioritas'));

        $this->buat(['client_uuid' => $clientUuid, 'deskripsi' => 'Kiriman ulang'])->assertOk();

        $this->assertSame(1, Laporan::count());
        $this->assertSame('Pagar pembatas roboh di dekat gerbang timur.', Laporan::first()->deskripsi,
            'kiriman ulang tidak boleh menimpa isi laporan pertama');
    }

    public function test_tugaskan_mengisi_ditugaskan_at(): void
    {
        $id = $this->buat()->assertCreated()->json('id');
        $relawan = $this->relawanAktif();

        $respons = $this->postJson("/api/v1/laporan/{$id}/tugaskan", [
            'relawan_id' => $relawan->id,
        ], $this->masuk('admin'))->assertOk();

        $this->assertSame('ditugaskan', $respons->json('status'));
        $this->assertNotNull($respons->json('ditugaskan_at'));
        $this->assertSame($relawan->id, $respons->json('relawan_id'));
    }

    public function test_tugaskan_ke_relawan_calon_ditolak_409(): void
    {
        $id = $this->buat()->assertCreated()->json('id');
        $calon = Relawan::create([
            'nama_lengkap' => 'Calon',
            'nik' => '6303010101900022',
            'nik_hash' => Nik::hash('6303010101900022'),
            'qr_token' => Str::random(32),
            'status_keanggotaan' => 'calon',
        ]);

        $this->postJson("/api/v1/laporan/{$id}/tugaskan", ['relawan_id' => $calon->id], $this->masuk('admin'))
            ->assertStatus(409)
            ->assertJsonPath('error.code', 'status_tidak_sesuai');
    }

    public function test_status_mundur_dari_selesai_ke_baru_ditolak_409(): void
    {
        $id = $this->buat()->assertCreated()->json('id');
        $kepala = $this->masuk('admin');

        $this->patchJson("/api/v1/laporan/{$id}", ['status' => 'ditangani'], $kepala)->assertOk();
        $selesai = $this->patchJson("/api/v1/laporan/{$id}", ['status' => 'selesai'], $kepala)->assertOk();
        $this->assertNotNull($selesai->json('selesai_at'));

        $this->patchJson("/api/v1/laporan/{$id}", ['status' => 'baru'], $kepala)
            ->assertStatus(409)
            ->assertJsonPath('error.code', 'status_tidak_sesuai');

        $this->assertSame('selesai', Laporan::find($id)->status);
    }

    public function test_data_anak_dihapus_setelah_masa_retensi_dan_utuh_sebelumnya(): void
    {
        Storage::fake('local');
        $hari = (int) config('smarthaul.retensi_data_anak_hari');

        $kedaluwarsa = $this->laporanAnak('kedaluwarsa.jpg', now()->subDays($hari + 1));
        $masihDalam = $this->laporanAnak('masih.jpg', now()->subDays($hari - 1));

        $jumlah = app(HapusDataAnak::class)();

        $this->assertSame(1, $jumlah);

        $kedaluwarsa->refresh();
        $this->assertNull($kedaluwarsa->data_anak);
        $this->assertNotNull($kedaluwarsa->data_anak_dihapus_at);
        Storage::disk('local')->assertMissing('laporan_anak/kedaluwarsa.jpg');

        $masihDalam->refresh();
        $this->assertNotNull($masihDalam->data_anak);
        $this->assertNull($masihDalam->data_anak_dihapus_at);
        Storage::disk('local')->assertExists('laporan_anak/masih.jpg');

        $this->assertSame(1, LogAudit::where('aksi', 'hapus_data_anak')->count());
    }

    public function test_foto_anak_disimpan_sebagai_path_bukan_base64(): void
    {
        Storage::fake('local');

        $respons = $this->buat([
            'jenis' => 'anak_hilang',
            'data_anak' => [
                'nama' => 'Anak Hilang',
                'usia' => 7,
                'ciri' => 'Baju koko putih',
                'foto_base64' => base64_encode('jpeg-palsu'),
            ],
        ])->assertCreated();

        $dataAnak = $respons->json('data_anak');
        $this->assertArrayNotHasKey('foto_base64', $dataAnak, 'base64 tidak boleh tersimpan di jsonb');
        $this->assertArrayHasKey('foto_path', $dataAnak);
        Storage::disk('local')->assertExists($dataAnak['foto_path']);
    }

    public function test_petugas_hanya_melihat_laporan_buatannya(): void
    {
        $this->buat()->assertCreated();
        $milikPetugas = $this->buat([], 'parkir1')->assertCreated()->json('id');

        $data = $this->getJson('/api/v1/laporan', $this->masuk('parkir1'))->assertOk()->json('data');

        $this->assertCount(1, $data);
        $this->assertSame($milikPetugas, $data[0]['id']);
    }

    public function test_petugas_tidak_boleh_mengubah_status_laporan(): void
    {
        $id = $this->buat([], 'parkir1')->assertCreated()->json('id');

        $this->patchJson("/api/v1/laporan/{$id}", ['status' => 'selesai'], $this->masuk('parkir1'))
            ->assertForbidden();

        $this->assertSame('baru', Laporan::find($id)->status);
    }

    public function test_koordinator_zona_lain_tidak_bisa_menugaskan(): void
    {
        $id = $this->buat()->assertCreated()->json('id');
        $relawan = $this->relawanAktif();

        $this->postJson("/api/v1/laporan/{$id}/tugaskan", ['relawan_id' => $relawan->id], $this->masuk('koord2'))
            ->assertForbidden();

        $this->postJson("/api/v1/laporan/{$id}/tugaskan", ['relawan_id' => $relawan->id], $this->masuk('koord1'))
            ->assertOk();
    }

    public function test_geom_di_luar_kalimantan_selatan_ditolak(): void
    {
        $this->buat(['geom' => ['type' => 'Point', 'coordinates' => [106.8, -6.2]]])
            ->assertStatus(422);

        $this->assertSame(0, Laporan::count());
    }

    private function laporanAnak(string $namaBerkas, Carbon $selesaiAt): Laporan
    {
        $path = 'laporan_anak/'.$namaBerkas;
        Storage::disk('local')->put($path, 'jpeg-palsu');

        $uuid = (string) Str::uuid();

        return Laporan::create([
            'id' => $uuid,
            'haul_id' => Haul::aktif()->id,
            'jenis' => 'anak_hilang',
            'deskripsi' => 'Anak terpisah dari rombongan.',
            'status' => 'selesai',
            'client_uuid' => $uuid,
            'dibuat_at' => $selesaiAt->copy()->subHour(),
            'selesai_at' => $selesaiAt,
            'data_anak' => ['nama' => 'Anak', 'usia' => 6, 'foto_path' => $path],
        ]);
    }
}
