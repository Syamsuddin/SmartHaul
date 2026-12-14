<?php

namespace Tests\Feature;

use App\Models\Haul;
use App\Models\KantongParkir;
use App\Models\LogAudit;
use App\Models\MutasiParkir;
use App\Models\ZonaStiker;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Str;
use Illuminate\Testing\TestResponse;
use Tests\TestCase;

/** Kriteria docs/23 § F-03 — kantong parkir, mutasi, rekap kendaraan. */
class ParkirTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private function kp(string $kode = 'KP-01'): KantongParkir
    {
        return KantongParkir::where('kode', $kode)->firstOrFail();
    }

    /** @param array<string, mixed> $ubah */
    private function mutasi(KantongParkir $kp, array $ubah = [], string $akun = 'parkir1'): TestResponse
    {
        return $this->postJson("/api/v1/kantong-parkir/{$kp->id}/mutasi", array_merge([
            'arah' => 'masuk',
            'jenis' => 'r4',
            'jumlah' => 10,
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $ubah), $this->masuk($akun));
    }

    public function test_terisi_naik_dan_turun_mengikuti_mutasi(): void
    {
        $kp = $this->kp();
        $kp->forceFill(['kap_bus' => 0, 'kap_r4' => 100, 'kap_r2' => 0])->save();

        $this->mutasi($kp, ['jumlah' => 50])->assertCreated();
        $this->mutasi($kp, ['jumlah' => 10])->assertCreated();
        $respons = $this->mutasi($kp, ['arah' => 'keluar', 'jumlah' => 10])->assertCreated();

        $this->assertSame(50, $respons->json('terisi.r4'));
        $this->assertSame(50, $respons->json('persen_terisi'));
    }

    public function test_status_publik_mengikuti_persen_terisi(): void
    {
        $kp = $this->kp();
        $kp->forceFill(['kap_bus' => 0, 'kap_r4' => 100, 'kap_r2' => 0])->save();

        $this->mutasi($kp, ['jumlah' => 50])->assertCreated();
        $this->assertSame('tersedia', $kp->fresh()->status());

        $this->mutasi($kp, ['jumlah' => 30])->assertCreated();
        $this->assertSame('hampir_penuh', $kp->fresh()->status());

        $this->mutasi($kp, ['jumlah' => 20])->assertCreated();
        $this->assertSame('penuh', $kp->fresh()->status());
    }

    public function test_keluar_melebihi_terisi_ditolak_dan_tercatat(): void
    {
        $kp = $this->kp();
        $this->mutasi($kp, ['jenis' => 'bus', 'jumlah' => 2])->assertCreated();

        $respons = $this->mutasi($kp, ['arah' => 'keluar', 'jenis' => 'bus', 'jumlah' => 5])
            ->assertStatus(422);

        $this->assertSame('kapasitas_terlampaui', $respons->json('error.code'));
        $this->assertSame(2, $respons->json('error.details.terisi_sekarang'));
        $this->assertSame(2, $kp->fresh()->terisi_bus, 'terisi tidak berubah');
        $this->assertNotNull(LogAudit::where('aksi', 'mutasi_parkir_ditolak')->first());
    }

    public function test_mutasi_idempoten_per_client_uuid(): void
    {
        $kp = $this->kp();
        $uuid = (string) Str::uuid();

        $this->mutasi($kp, ['jumlah' => 7, 'client_uuid' => $uuid])->assertCreated();
        $this->mutasi($kp, ['jumlah' => 7, 'client_uuid' => $uuid])->assertOk();

        $this->assertSame(1, MutasiParkir::where('client_uuid', $uuid)->count());
        $this->assertSame(7, $kp->fresh()->terisi_r4);
    }

    public function test_jumlah_di_luar_batas_ditolak_validasi(): void
    {
        $kp = $this->kp();

        $this->mutasi($kp, ['jumlah' => 0])->assertStatus(422);
        $this->mutasi($kp, ['jumlah' => 51])->assertStatus(422);
    }

    public function test_hanya_petugas_parkir_dan_admin_boleh_mencatat(): void
    {
        $kp = $this->kp();

        $this->mutasi($kp, [], 'dapur1')->assertStatus(403);
        $this->mutasi($kp, [], 'relawan1')->assertStatus(403);
        $this->mutasi($kp, [], 'admin')->assertCreated();
    }

    public function test_rekap_memperlihatkan_stiker_yang_terlihat_bukan_zona_kp(): void
    {
        $kp = $this->kp();                                   // KP zona biru
        $kuning = ZonaStiker::where('warna', 'kuning')->firstOrFail();

        $this->mutasi($kp, ['jenis' => 'r4', 'jumlah' => 4, 'zona_stiker_id' => $kuning->id])->assertCreated();
        $this->mutasi($kp, ['jenis' => 'r2', 'jumlah' => 6])->assertCreated();   // tanpa stiker

        $rekap = $this->getJson('/api/v1/rekap-kendaraan?kelompok=kantong_parkir', $this->masuk('admin'))
            ->assertOk()->json('data');

        $baris = collect($rekap)->firstWhere('label', 'KP-01');
        $this->assertSame(4, $baris['r4'], 'r4 berstiker kuning tetap dihitung di KP zona biru');
        $this->assertSame(6, $baris['tanpa_stiker']);
    }

    public function test_rekap_per_zona_stiker_memisahkan_tanpa_stiker(): void
    {
        $kp = $this->kp();
        $biru = ZonaStiker::where('warna', 'biru')->firstOrFail();

        $this->mutasi($kp, ['jumlah' => 3, 'zona_stiker_id' => $biru->id])->assertCreated();
        $this->mutasi($kp, ['jumlah' => 2])->assertCreated();

        $rekap = collect($this->getJson('/api/v1/rekap-kendaraan', $this->masuk('admin'))->assertOk()->json('data'));

        $this->assertSame(3, $rekap->firstWhere('label', 'Stiker Biru')['r4']);
        $this->assertSame(2, $rekap->firstWhere('label', 'Tanpa stiker')['r4']);
    }

    public function test_rekap_tertutup_bagi_petugas(): void
    {
        $this->getJson('/api/v1/rekap-kendaraan', $this->masuk('parkir1'))->assertStatus(403);
    }

    public function test_hanya_admin_yang_boleh_mengubah_data_kp(): void
    {
        $kp = $this->kp();

        $this->patchJson("/api/v1/kantong-parkir/{$kp->id}", ['nama' => 'Diubah petugas'], $this->masuk('parkir1'))
            ->assertStatus(403);
        $this->patchJson("/api/v1/kantong-parkir/{$kp->id}", ['nama' => 'Diubah admin'], $this->masuk('admin'))
            ->assertOk()->assertJsonPath('nama', 'Diubah admin');
    }

    public function test_koordinat_di_luar_kalsel_ditolak(): void
    {
        $this->postJson('/api/v1/kantong-parkir', [
            'haul_id' => $this->kp()->haul_id,
            'kode' => 'KP-99',
            'nama' => 'Di luar wilayah',
            'zona_stiker_id' => ZonaStiker::value('id'),
            'titik' => ['type' => 'Point', 'coordinates' => [106.8, -6.2]],  // Jakarta
            'kapasitas' => ['bus' => 1, 'r4' => 1, 'r2' => 1],
        ], $this->masuk('admin'))->assertStatus(422)->assertJsonPath('error.code', 'validasi');
    }

    public function test_kiriman_ulang_keluar_tetap_duplikat_meski_kp_sudah_kosong(): void
    {
        $kp = $this->kp();
        $kp->forceFill(['kap_bus' => 0, 'kap_r4' => 100, 'kap_r2' => 0])->save();
        $uuid = (string) Str::uuid();

        $this->mutasi($kp, ['jumlah' => 10])->assertCreated();
        $this->mutasi($kp, ['arah' => 'keluar', 'jumlah' => 10, 'client_uuid' => $uuid])->assertCreated();
        $this->assertSame(0, $kp->fresh()->terisi_r4);

        // Kiriman ulang diuji terhadap keadaan yang sudah diubah kejadian aslinya:
        // tanpa urutan yang benar, ia ditolak kapasitas_terlampaui alih-alih duplikat.
        $this->mutasi($kp, ['arah' => 'keluar', 'jumlah' => 10, 'client_uuid' => $uuid])->assertOk();

        $this->assertSame(0, $kp->fresh()->terisi_r4);
        $this->assertSame(1, MutasiParkir::where('client_uuid', $uuid)->count());
    }

    public function test_kiriman_ulang_tetap_duplikat_meski_fase_sudah_dicabut(): void
    {
        $kp = $this->kp();
        $uuid = (string) Str::uuid();

        $this->mutasi($kp, ['jumlah' => 5, 'client_uuid' => $uuid])->assertCreated();

        Haul::aktif()->forceFill(['fase_aktif' => null])->save();

        $this->mutasi($kp, ['jumlah' => 5, 'client_uuid' => $uuid])->assertOk();
        $this->assertSame(1, MutasiParkir::where('client_uuid', $uuid)->count());
    }

    public function test_kp_nonaktif_menolak_mutasi_baru(): void
    {
        $kp = $this->kp();
        $kp->forceFill(['aktif' => false])->save();

        $this->mutasi($kp, ['jumlah' => 5])->assertNotFound();
        $this->assertSame(0, MutasiParkir::where('kantong_parkir_id', $kp->id)->count());
    }

    public function test_haul_id_tak_dikenal_ditolak_bukan_diabaikan(): void
    {
        $acak = (string) Str::uuid();

        $this->getJson("/api/v1/kantong-parkir?haul_id={$acak}", $this->masuk('admin'))
            ->assertStatus(422);

        $this->getJson("/api/v1/rekap-kendaraan?haul_id={$acak}", $this->masuk('admin'))
            ->assertStatus(422);
    }

    public function test_titik_tanpa_koordinat_pada_patch_ditolak_bukan_500(): void
    {
        $kp = $this->kp();

        $this->patchJson("/api/v1/kantong-parkir/{$kp->id}", [
            'titik' => ['type' => 'Point'],
        ], $this->masuk('admin'))->assertStatus(422);
    }

    public function test_penolakan_fase_tidak_aktif_ikut_tercatat_di_log_audit(): void
    {
        $kp = $this->kp();
        Haul::aktif()->forceFill(['fase_aktif' => null])->save();

        $this->mutasi($kp, ['jumlah' => 5])
            ->assertStatus(409)
            ->assertJsonPath('error.code', 'fase_tidak_aktif');

        // docs/06 dan docs/14 mewajibkan penyimpangan ini punya jejak audit,
        // bukan hanya kapasitas yang terlampaui.
        $this->assertSame(1, LogAudit::where('aksi', 'mutasi_parkir_ditolak')->count());
    }

    public function test_payload_kosong_pada_batch_tidak_menjatuhkan_item_lain(): void
    {
        $kp = $this->kp();

        $hasil = $this->postJson('/api/v1/sync/push', [
            'perangkat_id' => 'hp-kosong',
            'item' => [
                [
                    'client_uuid' => (string) Str::uuid(),
                    'jenis' => 'jenis_belum_dilayani',
                    'payload' => new \stdClass,
                    'waktu' => now()->toIso8601String(),
                ],
                [
                    'client_uuid' => (string) Str::uuid(),
                    'jenis' => 'mutasi_parkir',
                    'target_id' => $kp->id,
                    'payload' => ['arah' => 'masuk', 'jenis' => 'r2', 'jumlah' => 4],
                    'waktu' => now()->toIso8601String(),
                ],
            ],
        ], $this->masuk('parkir1'))->assertOk()->json();

        // Kontrak mengizinkan payload objek kosong, dan Laravel mendekodekannya jadi
        // array kosong. Dengan aturan 'required', item ini ditolak karena payload-nya
        // dianggap tidak ada; yang benar, ia ditolak karena JENISNYA belum dilayani.
        // Yang diuji di sini adalah alasan penolakannya, bukan sekadar bahwa ia ditolak.
        $this->assertSame('ditolak', $hasil['hasil'][0]['status']);
        $this->assertSame('status_tidak_sesuai', $hasil['hasil'][0]['error']['code'],
            'payload objek kosong itu sah; penolakannya harus karena jenis, bukan karena payload');
        $this->assertSame('diterima', $hasil['hasil'][1]['status']);
    }
}
