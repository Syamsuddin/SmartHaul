<?php

namespace Tests\Feature;

use App\Models\Laporan;
use App\Models\LogAudit;
use App\Models\PemakaianAi;
use App\Models\PesanWa;
use App\Services\Claude\ClaudePalsu;
use App\Services\Claude\TanyaClaude;
use App\Services\WhatsApp\KirimWa;
use App\Services\WhatsApp\KirimWaPalsu;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Str;
use Illuminate\Testing\TestResponse;
use Tests\TestCase;

/** Kriteria docs/23 § F-06 + F-12 — webhook WA bertanda tangan, draf AI, verifikasi petugas. */
class WaTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private function claude(): ClaudePalsu
    {
        /** @var ClaudePalsu $claude */
        $claude = $this->app->make(TanyaClaude::class);

        return $claude;
    }

    private function wa(): KirimWaPalsu
    {
        /** @var KirimWaPalsu $wa */
        $wa = $this->app->make(KirimWa::class);

        return $wa;
    }

    /** @param array<string, mixed> $muatan */
    private function kirimWebhook(array $muatan, ?string $rahasia = null): TestResponse
    {
        $badan = (string) json_encode($muatan);
        $rahasia ??= (string) config('wa.app_secret');

        return $this->call(
            'POST',
            '/api/v1/webhook/wa',
            [],
            [],
            [],
            [
                'CONTENT_TYPE' => 'application/json',
                'HTTP_ACCEPT' => 'application/json',
                'HTTP_X_HUB_SIGNATURE_256' => 'sha256='.hash_hmac('sha256', $badan, $rahasia),
            ],
            $badan,
        );
    }

    /** @return array<string, mixed> */
    private function muatan(string $waMsgId, string $isi, string $dari = '628115551234'): array
    {
        $nilai = [
            'contacts' => [['wa_id' => $dari, 'profile' => ['name' => 'Jemaah Uji']]],
            'messages' => [[
                'id' => $waMsgId,
                'from' => $dari,
                'timestamp' => (string) now()->getTimestamp(),
                'type' => 'text',
                'text' => ['body' => $isi],
            ]],
        ];

        return ['entry' => [['changes' => [['value' => $nilai]]]]];
    }

    public function test_webhook_bertanda_tangan_sah_hanya_menyimpan_satu_pesan(): void
    {
        $this->claude()->balasJson(['jenis_pesan' => 'lainnya']);
        $this->claude()->balasJson(['jenis_pesan' => 'lainnya']);
        $muatan = $this->muatan('wamid.X', 'Assalamualaikum panitia');

        $this->kirimWebhook($muatan)->assertOk();
        $this->kirimWebhook($muatan)->assertOk();

        $this->assertSame(1, PesanWa::where('wa_msg_id', 'wamid.X')->count());
    }

    public function test_tanda_tangan_salah_ditolak_403_tanpa_menyimpan(): void
    {
        $this->kirimWebhook($this->muatan('wamid.Y', 'Ada anak hilang'), 'rahasia-keliru')
            ->assertStatus(403)
            ->assertJsonPath('error.code', 'tanda_tangan_tidak_sah');

        $this->assertSame(0, PesanWa::count());
    }

    public function test_tanpa_tanda_tangan_ditolak_403(): void
    {
        $this->postJson('/api/v1/webhook/wa', $this->muatan('wamid.Z', 'Halo'))
            ->assertStatus(403);

        $this->assertSame(0, PesanWa::count());
    }

    public function test_verifikasi_langganan_meta_meniru_challenge(): void
    {
        $this->get('/api/v1/webhook/wa?hub.mode=subscribe&hub.verify_token=verify-uji&hub.challenge=12345')
            ->assertOk()
            ->assertSee('12345');

        $this->get('/api/v1/webhook/wa?hub.mode=subscribe&hub.verify_token=salah&hub.challenge=12345')
            ->assertStatus(403);
    }

    public function test_draf_anak_hilang_membuat_status_draf_siap(): void
    {
        $this->claude()->balasJson([
            'jenis_pesan' => 'laporan',
            'jenis' => 'anak_hilang',
            'prioritas' => 'darurat',
            'deskripsi' => 'Anak perempuan 6 tahun terpisah dari rombongan di dekat Posko 3.',
            'lokasi_teks' => 'Dekat Posko 3',
            'data_anak' => ['nama' => 'Aisyah', 'usia' => 6, 'ciri' => 'baju merah muda'],
            'keyakinan' => 0.91,
        ]);

        $this->kirimWebhook($this->muatan('wamid.A', 'Tolong anak saya Aisyah 6 tahun hilang di dekat posko 3'))->assertOk();

        $pesan = PesanWa::where('wa_msg_id', 'wamid.A')->firstOrFail();
        $this->assertSame('draf_siap', $pesan->status);
        $this->assertSame('laporan', $pesan->jenis);
        $this->assertSame('anak_hilang', $pesan->draf_ai['jenis']);
        $this->assertSame('darurat', $pesan->draf_ai['prioritas']);
        $this->assertSame(6, $pesan->draf_ai['data_anak']['usia']);
        $this->assertSame(0.91, $pesan->keyakinan_ai);
        $this->assertSame(1, PemakaianAi::where('fitur', 'draf_wa')->count());
    }

    public function test_nomor_dan_nik_dalam_isi_tidak_ikut_ke_claude(): void
    {
        $this->claude()->balasJson(['jenis_pesan' => 'lainnya']);

        $this->kirimWebhook($this->muatan(
            'wamid.B',
            'Saya Budi NIK 6303010101900021 nomor 081155512345 melapor',
        ))->assertOk();

        $dikirim = $this->claude()->panggilan[0]['pesan'];
        $this->assertStringNotContainsString('6303010101900021', $dikirim);
        $this->assertStringNotContainsString('081155512345', $dikirim);
        $this->assertStringContainsString('[nomor disamarkan]', $dikirim);
        // Nomor pengirim tidak pernah ikut, dalam bentuk apa pun.
        $this->assertStringNotContainsString('628115551234', $dikirim);
    }

    public function test_pertanyaan_dijawab_chatbot_dan_ditandai_tanya_dijawab(): void
    {
        $this->claude()->balasJson(['jenis_pesan' => 'tanya', 'keyakinan' => 0.8]);
        $this->claude()->balasJson([
            'jawaban' => 'Status kantong parkir dapat dilihat pada peta resmi.',
            'sumber' => ['snapshot'],
            'arahkan_ke_posko' => false,
        ]);

        $this->kirimWebhook($this->muatan('wamid.C', 'Kantong parkir mana yang masih kosong?'))->assertOk();

        $pesan = PesanWa::where('wa_msg_id', 'wamid.C')->firstOrFail();
        $this->assertSame('tanya', $pesan->jenis);
        $this->assertSame('tanya_dijawab', $pesan->status);
        $this->assertNotNull($pesan->dibalas_at);
        $this->assertCount(1, $this->wa()->terkirim);
        $this->assertSame('628115551234', $this->wa()->terkirim[0]['ke']);
    }

    public function test_balasan_wa_gagal_menyisakan_pesan_tetap_baru(): void
    {
        $this->claude()->balasJson(['jenis_pesan' => 'tanya']);
        $this->claude()->balasJson(['jawaban' => 'Silakan ke posko terdekat.', 'arahkan_ke_posko' => true]);
        $this->wa()->gagal = true;

        $this->kirimWebhook($this->muatan('wamid.D', 'Posko kesehatan di mana?'))->assertOk();

        $pesan = PesanWa::where('wa_msg_id', 'wamid.D')->firstOrFail();
        $this->assertSame('baru', $pesan->status);
        $this->assertNull($pesan->dibalas_at);
        $this->assertNotNull($pesan->balasan);
    }

    public function test_ai_mati_menyisakan_pesan_baru_tanpa_galat_ke_webhook(): void
    {
        $this->claude()->matikan();

        $this->kirimWebhook($this->muatan('wamid.E', 'Ada kecelakaan di jalan masuk'))->assertOk();

        $pesan = PesanWa::where('wa_msg_id', 'wamid.E')->firstOrFail();
        $this->assertSame('baru', $pesan->status);
        $this->assertNull($pesan->draf_ai);
    }

    public function test_batas_biaya_harian_menyisakan_pesan_baru(): void
    {
        PemakaianAi::create(['fitur' => 'ringkasan', 'biaya_usd' => (float) config('ai.batas_biaya_harian_usd')]);
        $this->claude()->balasJson(['jenis_pesan' => 'laporan', 'jenis' => 'insiden', 'deskripsi' => 'x']);

        $this->kirimWebhook($this->muatan('wamid.F', 'Ada keributan di gerbang'))->assertOk();

        $this->assertSame('baru', PesanWa::where('wa_msg_id', 'wamid.F')->firstOrFail()->status);
        $this->assertSame([], $this->claude()->panggilan, 'Claude tidak boleh dipanggil setelah kuota habis.');
    }

    public function test_kotak_masuk_menyamarkan_nomor_pengirim(): void
    {
        $this->claude()->balasJson(['jenis_pesan' => 'lainnya']);
        $this->kirimWebhook($this->muatan('wamid.G', 'Terima kasih panitia'))->assertOk();

        $isi = $this->getJson('/api/v1/pesan-wa', $this->masuk('admin'))->assertOk()->json();

        $this->assertSame('****1234', $isi['data'][0]['dari_hp_tersamar']);
        $this->assertArrayNotHasKey('dari_hp', $isi['data'][0]);
    }

    public function test_relawan_tidak_boleh_membuka_kotak_masuk(): void
    {
        $this->getJson('/api/v1/pesan-wa', $this->masuk('relawan1'))->assertStatus(403);
    }

    public function test_jadikan_laporan_memakai_isi_petugas_dan_menautkan_pesan(): void
    {
        $this->claude()->balasJson([
            'jenis_pesan' => 'laporan',
            'jenis' => 'barang_hilang',
            'deskripsi' => 'Dompet tertinggal di area parkir.',
            'keyakinan' => 0.6,
        ]);
        $this->kirimWebhook($this->muatan('wamid.H', 'Dompet saya hilang di parkiran'))->assertOk();
        $pesan = PesanWa::where('wa_msg_id', 'wamid.H')->firstOrFail();

        $respons = $this->postJson(
            "/api/v1/pesan-wa/{$pesan->id}/jadikan-laporan",
            [
                // Petugas MENGOREKSI jenis draf; koreksi inilah yang harus tersimpan.
                'jenis' => 'insiden',
                'deskripsi' => 'Dompet hilang diduga dicopet di area parkir A.',
                'client_uuid' => (string) Str::uuid(),
                'waktu' => now()->toIso8601String(),
            ],
            $this->masuk('admin'),
        )->assertStatus(201);

        $laporan = Laporan::findOrFail($respons->json('id'));
        $this->assertSame('insiden', $laporan->jenis);
        $this->assertSame('wa', $laporan->sumber);
        $this->assertSame($pesan->id, $laporan->pesan_wa_id);

        $pesan->refresh();
        $this->assertSame('dijadikan_laporan', $pesan->status);
        $this->assertSame($laporan->id, $pesan->laporan_id);

        $audit = LogAudit::where('aksi', 'wa_dijadikan_laporan')->firstOrFail();
        $this->assertTrue($audit->perubahan['draf_dikoreksi']);
        // Isi pesan dan nomor pengirim tidak pernah masuk audit (docs/20 butir 10).
        $this->assertStringNotContainsString('628115551234', (string) json_encode($audit->perubahan));
    }

    public function test_jadikan_laporan_dua_kali_ditolak_409(): void
    {
        $this->claude()->balasJson(['jenis_pesan' => 'laporan', 'jenis' => 'insiden', 'deskripsi' => 'Keributan.']);
        $this->kirimWebhook($this->muatan('wamid.I', 'Ada keributan'))->assertOk();
        $pesan = PesanWa::where('wa_msg_id', 'wamid.I')->firstOrFail();

        $isi = fn () => [
            'jenis' => 'insiden',
            'deskripsi' => 'Keributan di gerbang utama.',
            'client_uuid' => (string) Str::uuid(),
            'waktu' => now()->toIso8601String(),
        ];

        $this->postJson("/api/v1/pesan-wa/{$pesan->id}/jadikan-laporan", $isi(), $this->masuk('admin'))
            ->assertStatus(201);

        $this->postJson("/api/v1/pesan-wa/{$pesan->id}/jadikan-laporan", $isi(), $this->masuk('admin'))
            ->assertStatus(409)
            ->assertJsonPath('error.code', 'status_tidak_sesuai');

        $this->assertSame(1, Laporan::where('pesan_wa_id', $pesan->id)->count());
    }
}
