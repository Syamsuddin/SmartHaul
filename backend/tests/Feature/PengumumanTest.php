<?php

namespace Tests\Feature;

use App\Actions\Publik\BangunSnapshot;
use App\Models\LogAudit;
use App\Models\Pengguna;
use App\Models\Pengumuman;
use App\Services\Push\KirimPush;
use App\Services\Push\KirimPushPalsu;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Str;
use Illuminate\Testing\TestResponse;
use Tests\TestCase;

/** Kriteria docs/23 § F-18 — pengumuman, gerbang manusia, dan push. */
class PengumumanTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private function push(): KirimPushPalsu
    {
        $push = app(KirimPush::class);
        $this->assertInstanceOf(KirimPushPalsu::class, $push);

        return $push;
    }

    /** @param array<string, mixed> $ubah */
    private function buat(array $ubah = [], string $akun = 'admin'): TestResponse
    {
        return $this->postJson('/api/v1/pengumuman', array_merge([
            'judul' => 'Penutupan jalur menuju kubah',
            'isi' => 'Jalur menuju kubah ditutup sementara mulai pukul 19.00 WITA.',
            'sasaran' => 'publik',
        ], $ubah), $this->masuk($akun));
    }

    public function test_pengumuman_lahir_sebagai_draf(): void
    {
        $respons = $this->buat()->assertCreated();

        $this->assertSame('draf', $respons->json('status'));
        $this->assertNull($respons->json('terbit_at'));
        $this->assertCount(0, $this->push()->terkirim, 'draf tidak mengirim push');
    }

    public function test_koordinator_tidak_boleh_menerbitkan_pengumuman_publik(): void
    {
        $id = $this->buat()->assertCreated()->json('id');

        $this->postJson("/api/v1/pengumuman/{$id}/terbitkan", ['konfirmasi' => true], $this->masuk('koord1'))
            ->assertForbidden();

        $this->assertSame('draf', Pengumuman::find($id)->status);
        $this->assertCount(0, $this->push()->terkirim);
    }

    public function test_admin_tanpa_konfirmasi_ditolak(): void
    {
        $id = $this->buat()->assertCreated()->json('id');

        $this->postJson("/api/v1/pengumuman/{$id}/terbitkan", ['konfirmasi' => false], $this->masuk('admin'))
            ->assertStatus(409)
            ->assertJsonPath('error.code', 'status_tidak_sesuai');

        $this->assertSame('draf', Pengumuman::find($id)->status);
        $this->assertCount(0, $this->push()->terkirim);
    }

    public function test_admin_dengan_konfirmasi_menerbitkan_dan_mengirim_push_publik(): void
    {
        $id = $this->buat()->assertCreated()->json('id');

        $respons = $this->postJson("/api/v1/pengumuman/{$id}/terbitkan", ['konfirmasi' => true], $this->masuk('admin'))
            ->assertOk();

        $this->assertSame('terbit', $respons->json('status'));
        $this->assertNotNull($respons->json('terbit_at'));

        $terkirim = $this->push()->keTopikTertentu('publik');
        $this->assertCount(1, $terkirim, 'pengumuman publik dikirim ke topik publik, sekali');
        $this->assertSame('Penutupan jalur menuju kubah', $terkirim[0]['judul']);

        $this->assertSame(
            Pengguna::where('username', 'admin')->value('id'),
            Pengumuman::find($id)->konfirmasi_oleh,
            'siapa yang mengonfirmasi disimpan di kolomnya sendiri, bukan hanya di log',
        );
        $this->assertSame(1, LogAudit::where('aksi', 'terbitkan_pengumuman')->count());
    }

    public function test_pengumuman_publik_terbit_muncul_di_snapshot(): void
    {
        $id = $this->buat()->assertCreated()->json('id');
        $this->postJson("/api/v1/pengumuman/{$id}/terbitkan", ['konfirmasi' => true], $this->masuk('admin'))->assertOk();

        Cache::forget(BangunSnapshot::KUNCI_CACHE);
        $snapshot = app(BangunSnapshot::class)();

        $di = collect($snapshot['pengumuman'])->firstWhere('judul', 'Penutupan jalur menuju kubah');
        $this->assertNotNull($di, 'snapshot dibangun ulang tiap 30 detik, jadi terbit tampak dalam ≤ 60 detik');
        $this->assertNotNull($di['terbit_at']);
    }

    public function test_pengumuman_internal_tidak_bocor_ke_snapshot(): void
    {
        $zona = Pengguna::where('username', 'koord1')->value('zona_koordinasi_id');
        $id = $this->buat([
            'judul' => 'Rapat koordinator zona',
            'sasaran' => 'zona_koordinasi',
            'sasaran_id' => $zona,
        ])->assertCreated()->json('id');

        $this->postJson("/api/v1/pengumuman/{$id}/terbitkan", ['konfirmasi' => true], $this->masuk('admin'))->assertOk();

        Cache::forget(BangunSnapshot::KUNCI_CACHE);
        $snapshot = app(BangunSnapshot::class)();

        $this->assertNull(collect($snapshot['pengumuman'])->firstWhere('judul', 'Rapat koordinator zona'),
            'snapshot hanya memuat sasaran publik');
        $this->assertCount(1, $this->push()->keTopikTertentu('zona'));
    }

    public function test_koordinator_boleh_menerbitkan_pengumuman_zonanya(): void
    {
        $zona = Pengguna::where('username', 'koord1')->value('zona_koordinasi_id');
        $id = $this->buat([
            'judul' => 'Apel pagi zona',
            'sasaran' => 'zona_koordinasi',
            'sasaran_id' => $zona,
        ], 'koord1')->assertCreated()->json('id');

        $this->postJson("/api/v1/pengumuman/{$id}/terbitkan", ['konfirmasi' => true], $this->masuk('koord1'))
            ->assertOk()->assertJsonPath('status', 'terbit');

        // Zona lain tetap tidak boleh menyentuhnya.
        $lain = $this->buat([
            'judul' => 'Apel zona lain',
            'sasaran' => 'zona_koordinasi',
            'sasaran_id' => $zona,
        ])->assertCreated()->json('id');

        $this->postJson("/api/v1/pengumuman/{$lain}/terbitkan", ['konfirmasi' => true], $this->masuk('koord2'))
            ->assertForbidden();
    }

    public function test_menerbitkan_dua_kali_ditolak(): void
    {
        $id = $this->buat()->assertCreated()->json('id');
        $kepala = $this->masuk('admin');

        $this->postJson("/api/v1/pengumuman/{$id}/terbitkan", ['konfirmasi' => true], $kepala)->assertOk();
        $this->postJson("/api/v1/pengumuman/{$id}/terbitkan", ['konfirmasi' => true], $kepala)->assertStatus(409);

        $this->assertCount(1, $this->push()->terkirim, 'push tidak boleh terkirim dua kali');
    }

    public function test_sasaran_berlingkup_tanpa_sasaran_id_ditolak(): void
    {
        $this->buat(['sasaran' => 'zona_koordinasi'])->assertStatus(422);
        $this->buat(['sasaran' => 'publik', 'sasaran_id' => (string) Str::uuid()])->assertStatus(422);
    }

    public function test_relawan_hanya_melihat_pengumuman_terbit(): void
    {
        $this->buat()->assertCreated();
        $id = $this->buat(['judul' => 'Sudah terbit'])->assertCreated()->json('id');
        $this->postJson("/api/v1/pengumuman/{$id}/terbitkan", ['konfirmasi' => true], $this->masuk('admin'))->assertOk();

        $data = $this->getJson('/api/v1/pengumuman', $this->masuk('relawan1'))->assertOk()->json('data');

        $this->assertCount(1, $data);
        $this->assertSame('Sudah terbit', $data[0]['judul']);
    }

    public function test_petugas_tidak_boleh_membuka_daftar_pengumuman(): void
    {
        $this->getJson('/api/v1/pengumuman', $this->masuk('parkir1'))->assertForbidden();
    }
}
