<?php

namespace Tests\Feature;

use App\Models\PemakaianAi;
use App\Services\Claude\ClaudePalsu;
use App\Services\Claude\TanyaClaude;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\RateLimiter;
use Tests\TestCase;

/** Kriteria docs/23 § F-10 F-15 — chatbot publik: batas laju, degradasi, dan batas sumber. */
class ChatTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private function claude(): ClaudePalsu
    {
        /** @var ClaudePalsu $claude */
        $claude = $this->app->make(TanyaClaude::class);

        return $claude;
    }

    protected function setUp(): void
    {
        parent::setUp();
        RateLimiter::clear('chat-publik');
    }

    public function test_chat_menjawab_dari_snapshot_tanpa_token(): void
    {
        $this->claude()->balasJson([
            'jawaban' => 'Kantong parkir KP-01 masih tersedia.',
            'sumber' => ['snapshot'],
            'arahkan_ke_posko' => false,
        ]);

        $this->postJson('/api/v1/publik/chat', ['pesan' => 'Parkir mana yang kosong?'])
            ->assertOk()
            ->assertJsonPath('jawaban', 'Kantong parkir KP-01 masih tersedia.')
            ->assertJsonPath('sumber.0', 'snapshot')
            ->assertJsonPath('arahkan_ke_posko', false);

        $this->assertSame(1, PemakaianAi::where('fitur', 'chat')->count());
    }

    public function test_konteks_berisi_keadaan_snapshot_dan_faq_resmi(): void
    {
        $this->claude()->balasJson(['jawaban' => 'ok']);

        $this->postJson('/api/v1/publik/chat', ['pesan' => 'Halo'])->assertOk();

        $pesan = $this->claude()->panggilan[0]['pesan'];
        $this->assertStringContainsString('KEADAAN TERKINI', $pesan);
        $this->assertStringContainsString('FAQ RESMI', $pesan);
        $this->assertStringContainsString('Kantong parkir', $pesan);
    }

    public function test_jawaban_tak_terbaca_diarahkan_ke_posko(): void
    {
        $this->claude()->balas('maaf saya tidak tahu');

        $this->postJson('/api/v1/publik/chat', ['pesan' => 'Berapa jumlah jemaah tahun ini?'])
            ->assertOk()
            ->assertJsonPath('arahkan_ke_posko', true)
            ->assertJsonPath('sumber', []);
    }

    public function test_sebelas_pertanyaan_semenit_dari_satu_ip_ditolak_429(): void
    {
        for ($ke = 1; $ke <= 10; $ke++) {
            $this->claude()->balasJson(['jawaban' => 'jawaban '.$ke]);
            $this->postJson('/api/v1/publik/chat', ['pesan' => 'Pertanyaan '.$ke])->assertOk();
        }

        $this->postJson('/api/v1/publik/chat', ['pesan' => 'Pertanyaan ke-11'])
            ->assertStatus(429)
            ->assertJsonPath('error.code', 'terlalu_sering');

        // Permintaan ke-11 tidak boleh berbiaya: itulah gunanya batas laju.
        $this->assertSame(10, PemakaianAi::where('fitur', 'chat')->count());
    }

    public function test_ai_mati_dijawab_503_ai_tidak_tersedia(): void
    {
        $this->claude()->matikan();

        $this->postJson('/api/v1/publik/chat', ['pesan' => 'Parkir di mana?'])
            ->assertStatus(503)
            ->assertJsonPath('error.code', 'ai_tidak_tersedia');
    }

    public function test_batas_biaya_harian_dijawab_503(): void
    {
        PemakaianAi::create(['fitur' => 'chat', 'biaya_usd' => (float) config('ai.batas_biaya_harian_usd')]);
        $this->claude()->balasJson(['jawaban' => 'tidak boleh terpakai']);

        $this->postJson('/api/v1/publik/chat', ['pesan' => 'Parkir di mana?'])
            ->assertStatus(503)
            ->assertJsonPath('error.code', 'ai_tidak_tersedia');

        $this->assertSame([], $this->claude()->panggilan);
    }

    public function test_pesan_melebihi_500_karakter_ditolak(): void
    {
        $this->postJson('/api/v1/publik/chat', ['pesan' => str_repeat('a', 501)])
            ->assertStatus(422)
            ->assertJsonPath('error.code', 'validasi');
    }

    public function test_chat_memakai_model_termurah(): void
    {
        $this->claude()->balasJson(['jawaban' => 'ok']);

        $this->postJson('/api/v1/publik/chat', ['pesan' => 'Halo'])->assertOk();

        $this->assertSame(config('ai.model.chat'), $this->claude()->panggilan[0]['model']);
    }
}
