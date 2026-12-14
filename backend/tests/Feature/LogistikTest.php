<?php

namespace Tests\Feature;

use App\Models\Barang;
use App\Models\Haul;
use App\Models\LogAudit;
use App\Services\Push\KirimPush;
use App\Services\Push\KirimPushPalsu;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Str;
use Illuminate\Testing\TestResponse;
use Tests\TestCase;

/** Kriteria docs/23 § F-02 — barang, ambang, mutasi gudang. */
class LogistikTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private function push(): KirimPushPalsu
    {
        $push = app(KirimPush::class);
        $this->assertInstanceOf(KirimPushPalsu::class, $push, 'tes tidak boleh menembak FCM sungguhan');

        return $push;
    }

    private function barang(float $ambang = 5): Barang
    {
        return Barang::create([
            'haul_id' => Haul::aktif()->id,
            'nama' => 'Air Mineral Gelas',
            'satuan' => 'dus',
            'ambang_min' => $ambang,
        ]);
    }

    /** @param array<string, mixed> $ubah */
    private function mutasi(Barang $barang, array $ubah = [], string $akun = 'admin'): TestResponse
    {
        return $this->postJson('/api/v1/mutasi-logistik', array_merge([
            'barang_id' => $barang->id,
            'arah' => 'masuk',
            'jumlah' => 10,
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ], $ubah), $this->masuk($akun));
    }

    public function test_stok_adalah_proyeksi_dan_ambang_memberi_kabar_sekali(): void
    {
        $barang = $this->barang(ambang: 5);

        $this->mutasi($barang, ['jumlah' => 10])->assertCreated();
        $this->assertSame(10.0, (float) $barang->refresh()->stok_cache);
        $this->assertCount(0, $this->push()->terkirim, 'di atas ambang: belum perlu memberi kabar');

        $this->mutasi($barang, ['arah' => 'keluar', 'jumlah' => 6])->assertCreated();

        $daftar = $this->getJson('/api/v1/barang', $this->masuk('admin'))->assertOk()->json('data.0');
        // JSON memulangkan 4.0 sebagai int 4; kontrak menyebutnya number, jadi nilainya yang diuji.
        $this->assertEqualsWithDelta(4.0, $daftar['stok'], 0.001);
        $this->assertTrue($daftar['di_bawah_ambang']);

        $this->assertCount(1, $this->push()->keTopikTertentu('logistik'),
            'ambang memberi kabar sekali per turun-lintas, bukan setiap pengeluaran');
    }

    public function test_pengeluaran_melebihi_stok_ditolak_422_dan_dicatat(): void
    {
        $barang = $this->barang();
        $this->mutasi($barang, ['jumlah' => 10])->assertCreated();
        $this->mutasi($barang, ['arah' => 'keluar', 'jumlah' => 6])->assertCreated();

        $this->mutasi($barang, ['arah' => 'keluar', 'jumlah' => 6])
            ->assertStatus(422)
            ->assertJsonPath('error.code', 'kapasitas_terlampaui')
            ->assertJsonPath('error.details.stok_sekarang', 4);

        $this->assertSame(4.0, (float) $barang->refresh()->stok_cache, 'penolakan tidak boleh mengubah stok');
        $this->assertSame(1, LogAudit::where('aksi', 'mutasi_logistik_ditolak')->count());
    }

    public function test_ambang_memberi_kabar_lagi_setelah_stok_pulih_lalu_turun(): void
    {
        $barang = $this->barang(ambang: 5);

        $this->mutasi($barang, ['jumlah' => 10])->assertCreated();
        $this->mutasi($barang, ['arah' => 'keluar', 'jumlah' => 6])->assertCreated();
        $this->assertCount(1, $this->push()->keTopikTertentu('logistik'));

        $this->mutasi($barang, ['jumlah' => 20])->assertCreated();
        $this->assertNull($barang->refresh()->notifikasi_ambang_at, 'penanda dibersihkan saat stok pulih');

        $this->mutasi($barang, ['arah' => 'keluar', 'jumlah' => 20])->assertCreated();
        $this->assertCount(2, $this->push()->keTopikTertentu('logistik'));
    }

    public function test_mutasi_idempoten_per_client_uuid(): void
    {
        $barang = $this->barang();
        $uuid = (string) Str::uuid();

        $this->mutasi($barang, ['jumlah' => 7, 'client_uuid' => $uuid])->assertCreated();
        $this->mutasi($barang, ['jumlah' => 7, 'client_uuid' => $uuid])->assertOk();

        $this->assertSame(7.0, (float) $barang->refresh()->stok_cache, 'kiriman ulang tidak menggandakan stok');
    }

    public function test_hanya_petugas_logistik_atau_admin_yang_mencatat_mutasi(): void
    {
        $barang = $this->barang();

        $this->mutasi($barang, [], 'parkir1')->assertForbidden();
        $this->mutasi($barang, [], 'relawan1')->assertForbidden();
    }

    public function test_jumlah_nol_atau_negatif_ditolak(): void
    {
        $barang = $this->barang();

        $this->mutasi($barang, ['jumlah' => 0])->assertStatus(422);
        $this->mutasi($barang, ['jumlah' => -5])->assertStatus(422);
    }
}
