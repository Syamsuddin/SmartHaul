<?php

namespace App\Actions\Ai;

use App\Actions\Komando\SusunDasbor;
use App\Models\Pengguna;
use App\Models\RingkasanAi;
use App\Services\Claude\AiTidakTersedia;
use App\Support\BatasBiayaAi;

/**
 * Susun isi ringkasan AI dari angka dasbor (F-13).
 *
 * Bahan ringkasan adalah dasbor pemohon, jadi lingkup yang sudah ditegakkan di
 * B5b berlaku apa adanya di sini: ringkasan tidak pernah memuat angka yang tidak
 * boleh dibaca pemohonnya.
 */
class SusunRingkasan
{
    public function __construct(
        private readonly BatasBiayaAi $ai,
        private readonly SusunDasbor $dasbor,
    ) {}

    public function __invoke(RingkasanAi $ringkasan): RingkasanAi
    {
        if ($ringkasan->status !== 'antre') {
            return $ringkasan;
        }

        $pemohon = $ringkasan->diminta_oleh === null
            ? null
            : Pengguna::find($ringkasan->diminta_oleh);

        if ($pemohon === null) {
            $ringkasan->update(['status' => 'gagal']);

            return $ringkasan;
        }

        $mulai = now()->subDay();
        $angka = ($this->dasbor)($pemohon, $ringkasan->haul);

        try {
            $isi = $this->ai->tanya('ringkasan', $this->instruksi(), (string) json_encode($angka))->sebagaiJson();
        } catch (AiTidakTersedia) {
            $ringkasan->update(['status' => 'gagal', 'periode_mulai' => $mulai, 'periode_selesai' => now()]);

            return $ringkasan;
        }

        if ($isi === null || ! is_string($isi['isi'] ?? null)) {
            $ringkasan->update(['status' => 'gagal', 'periode_mulai' => $mulai, 'periode_selesai' => now()]);

            return $ringkasan;
        }

        $ringkasan->update([
            'isi' => trim($isi['isi']),
            'rekomendasi' => $this->rekomendasi($isi),
            'status' => 'selesai',
            'periode_mulai' => $mulai,
            'periode_selesai' => now(),
        ]);

        return $ringkasan;
    }

    /**
     * Rekomendasi dibersihkan terhadap bentuk kontrak RingkasanAi.rekomendasi[].
     * `objek_id` yang bukan UUID dibuang, bukan disimpan: klien memakainya untuk
     * menautkan ke objek, dan tautan yang salah lebih buruk daripada tanpa tautan.
     *
     * @param  array<string, mixed>  $isi
     * @return list<array<string, mixed>>
     */
    private function rekomendasi(array $isi): array
    {
        $hasil = [];

        foreach ((array) ($isi['rekomendasi'] ?? []) as $satu) {
            if (! is_array($satu) || ! is_string($satu['teks'] ?? null) || trim($satu['teks']) === '') {
                continue;
            }

            $objekId = $satu['objek_id'] ?? null;
            $hasil[] = array_filter([
                'teks' => trim($satu['teks']),
                'modul' => is_string($satu['modul'] ?? null) ? $satu['modul'] : 'umum',
                'objek_id' => is_string($objekId) && preg_match('/^[0-9a-f-]{36}$/i', $objekId) === 1 ? $objekId : null,
            ], fn ($nilai) => $nilai !== null);
        }

        return $hasil;
    }

    private function instruksi(): string
    {
        return <<<'TEKS'
        Anda membantu komando Haul Abah Guru Sekumpul membaca angka dasbor. Anda MEMBANTU, tidak memutuskan: tulis temuan dan saran, bukan perintah.

        Dari angka yang diberikan, tulis:
        - isi: ringkasan keadaan dalam 3-5 kalimat bahasa Indonesia, menyebut angka apa adanya;
        - rekomendasi: 1-5 saran tindakan, masing-masing {teks, modul, objek_id}. modul diisi salah satu dari parkir, logistik, dapur, kesehatan, kebersihan, relawan, laporan, lalu_lintas, umum. objek_id hanya diisi bila UUID objeknya benar-benar ada di data; bila tidak, kosongkan.

        Jangan menambah angka yang tidak ada di data, dan jangan menyebut data pribadi siapa pun.

        Balas HANYA sebagai JSON tanpa pagar kode:
        {"isi": "...", "rekomendasi": [{"teks": "...", "modul": "...", "objek_id": null}]}
        TEKS;
    }
}
