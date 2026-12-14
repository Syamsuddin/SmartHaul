<?php

namespace App\Actions\Wa;

use App\Actions\Publik\JawabChat;
use App\Models\PesanWa;
use App\Services\Claude\AiTidakTersedia;
use App\Services\WhatsApp\KirimWa;
use App\Support\BatasBiayaAi;
use App\Support\Samarkan;

/**
 * Klasifikasi pesan WA + draf laporan (F-12, docs/06 § Laporan dari WhatsApp).
 *
 * AI membantu, tidak memutuskan: hasilnya hanya `draf_ai` berstatus `draf_siap`
 * yang masih harus diverifikasi petugas. Tidak ada jalur yang membuat laporan
 * langsung dari jawaban model (docs/00, docs/01 § F-12).
 */
class SusunDraf
{
    private const JENIS_SAH = ['anak_hilang', 'barang_hilang', 'medis', 'insiden', 'kemacetan', 'lainnya'];

    private const PRIORITAS_SAH = ['darurat', 'tinggi', 'normal', 'rendah'];

    public function __construct(
        private readonly BatasBiayaAi $ai,
        private readonly JawabChat $jawabChat,
        private readonly KirimWa $wa,
    ) {}

    public function __invoke(PesanWa $pesan): PesanWa
    {
        // Pesan yang sudah ditangani petugas tidak ditimpa oleh job yang telat jalan.
        if ($pesan->status !== 'baru') {
            return $pesan;
        }

        $isi = $this->ai->tanya(
            'draf_wa',
            $this->instruksi(),
            Samarkan::teks($pesan->isi),
        )->sebagaiJson();

        if ($isi === null) {
            // Jawaban tak terbaca = tidak ada draf. Pesan tetap `baru` dan petugas
            // mengetik manual; itu lebih baik daripada draf yang salah isi.
            return $pesan;
        }

        $jenis = $this->jenisPesan($isi);

        if ($jenis === 'tanya') {
            return $this->jawabPertanyaan($pesan);
        }

        if ($jenis !== 'laporan') {
            $pesan->update(['jenis' => 'lainnya']);

            return $pesan;
        }

        $pesan->update([
            'jenis' => 'laporan',
            'draf_ai' => $this->draf($isi, $pesan),
            'keyakinan_ai' => $this->keyakinan($isi),
            'status' => 'draf_siap',
        ]);

        return $pesan;
    }

    /** Pertanyaan dijawab chatbot yang sama dengan /publik/chat (docs/06). */
    private function jawabPertanyaan(PesanWa $pesan): PesanWa
    {
        try {
            $jawaban = ($this->jawabChat)($pesan->isi)['jawaban'];
        } catch (AiTidakTersedia) {
            // Klasifikasinya sudah benar walau jawabannya gagal; pesan tetap `baru`
            // supaya petugas melihatnya di kotak masuk dan membalas sendiri.
            $pesan->update(['jenis' => 'tanya']);

            return $pesan;
        }

        $terkirim = $this->wa->balas($pesan->dari_hp, $jawaban);

        $pesan->update([
            'jenis' => 'tanya',
            'balasan' => $jawaban,
            'dibalas_at' => $terkirim ? now() : null,
            // Tanpa balasan yang benar-benar terkirim, pesan belum terjawab bagi
            // jemaah — jadi ia tetap `baru` agar tidak hilang dari kotak masuk.
            'status' => $terkirim ? 'tanya_dijawab' : 'baru',
        ]);

        return $pesan;
    }

    /** @param array<string, mixed> $isi */
    private function jenisPesan(array $isi): string
    {
        $jenis = is_string($isi['jenis_pesan'] ?? null) ? $isi['jenis_pesan'] : 'lainnya';

        return in_array($jenis, ['laporan', 'tanya', 'lainnya'], true) ? $jenis : 'lainnya';
    }

    /**
     * Draf dibersihkan terhadap enum kontrak sebelum disimpan: `draf_ai` dibaca
     * kembali sebagai LaporanInput, dan nilai di luar enum akan membuat petugas
     * tidak dapat menyimpannya sama sekali.
     *
     * @param  array<string, mixed>  $isi
     * @return array<string, mixed>
     */
    private function draf(array $isi, PesanWa $pesan): array
    {
        $jenis = is_string($isi['jenis'] ?? null) && in_array($isi['jenis'], self::JENIS_SAH, true)
            ? $isi['jenis']
            : 'lainnya';

        $prioritas = is_string($isi['prioritas'] ?? null) && in_array($isi['prioritas'], self::PRIORITAS_SAH, true)
            ? $isi['prioritas']
            : 'normal';

        $deskripsi = is_string($isi['deskripsi'] ?? null) && trim($isi['deskripsi']) !== ''
            ? trim($isi['deskripsi'])
            : $pesan->isi;

        $draf = [
            'jenis' => $jenis,
            'prioritas' => $prioritas,
            'deskripsi' => $deskripsi,
            'sumber' => 'wa',
        ];

        if (is_string($isi['lokasi_teks'] ?? null) && trim($isi['lokasi_teks']) !== '') {
            $draf['lokasi_teks'] = trim($isi['lokasi_teks']);
        }

        if ($jenis === 'anak_hilang' && is_array($isi['data_anak'] ?? null)) {
            $draf['data_anak'] = array_filter([
                'nama' => is_string($isi['data_anak']['nama'] ?? null) ? $isi['data_anak']['nama'] : null,
                'usia' => is_numeric($isi['data_anak']['usia'] ?? null) ? (int) $isi['data_anak']['usia'] : null,
                'ciri' => is_string($isi['data_anak']['ciri'] ?? null) ? $isi['data_anak']['ciri'] : null,
            ], fn ($nilai) => $nilai !== null);
        }

        return $draf;
    }

    /** @param array<string, mixed> $isi */
    private function keyakinan(array $isi): ?float
    {
        $nilai = $isi['keyakinan'] ?? null;

        return is_numeric($nilai) ? round(max(0.0, min(1.0, (float) $nilai)), 3) : null;
    }

    private function instruksi(): string
    {
        $jenis = implode('|', self::JENIS_SAH);
        $prioritas = implode('|', self::PRIORITAS_SAH);

        return <<<TEKS
        Anda membaca pesan WhatsApp yang masuk ke nomor resmi penyelenggara Haul Abah Guru Sekumpul. Tugas Anda HANYA menyusun draf untuk diverifikasi petugas; Anda tidak membuat keputusan apa pun.

        Tentukan dulu jenis_pesan:
        - "laporan" bila pesan melaporkan kejadian yang perlu ditangani petugas;
        - "tanya" bila pesan menanyakan informasi (parkir, rute, posko, penginapan);
        - "lainnya" bila pesan berupa salam, ucapan terima kasih, atau tidak jelas.

        Bila "laporan", isi juga: jenis ($jenis), prioritas ($prioritas), deskripsi (ringkas, maksimal 2 kalimat, memakai kata-kata pelapor), lokasi_teks bila disebut, dan untuk anak_hilang isi data_anak {nama, usia, ciri} sejauh disebut pelapor. Jangan mengarang nama, usia, atau lokasi yang tidak ada di pesan.

        keyakinan adalah angka 0 sampai 1 yang menyatakan seberapa yakin Anda pada klasifikasi ini.

        Balas HANYA sebagai JSON tanpa pagar kode:
        {"jenis_pesan": "...", "jenis": "...", "prioritas": "...", "deskripsi": "...", "lokasi_teks": "...", "data_anak": {}, "keyakinan": 0.0}
        TEKS;
    }
}
