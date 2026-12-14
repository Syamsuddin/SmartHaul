<?php

namespace App\Actions\Publik;

use App\Services\Claude\AiTidakTersedia;
use App\Support\BatasBiayaAi;
use App\Support\Samarkan;

/**
 * Chatbot jemaah (F-15, docs/06 § Snapshot publik & chatbot).
 *
 * Jawaban hanya boleh bersumber dari snapshot publik dan FAQ resmi. Batasnya
 * bukan gaya bahasa melainkan keselamatan: jemaah bertanya soal jalan yang
 * ditutup dan kantong parkir yang masih kosong, dan jawaban yang dikarang akan
 * mengirim ribuan orang ke tempat yang salah. Karena itu bila pertanyaan tidak
 * terjawab oleh dua sumber itu, bot mengarahkan ke posko, bukan menebak.
 */
class JawabChat
{
    /**
     * FAQ resmi Tim Induk. Mengubah isinya adalah keputusan penyelenggara, bukan
     * keputusan teknis — karena itu daftarnya tertulis, bukan dikarang model.
     *
     * @var array<string, string>
     */
    private const FAQ = [
        'parkir' => 'Kendaraan diarahkan ke kantong parkir sesuai warna stiker. Status tiap kantong parkir (tersedia, hampir penuh, penuh) dapat dilihat di peta resmi.',
        'shuttle' => 'Sebagian kantong parkir dilayani shuttle menuju kawasan Sekumpul; kantong parkir yang punya layanan ini ditandai pada peta resmi.',
        'kesehatan' => 'Posko kesehatan tersedia di beberapa titik. Untuk keadaan darurat, hubungi posko terdekat atau petugas berompi di lapangan.',
        'kehilangan' => 'Kehilangan orang atau barang dilaporkan ke posko terdekat agar langsung ditangani petugas. Laporan lewat WhatsApp resmi juga diterima.',
        'penginapan' => 'Penginapan dan tempat istirahat jemaah terdaftar pada peta resmi beserta daya tampungnya.',
        'kebersihan' => 'Titik MCK dan fasilitas kebersihan ditandai pada peta resmi.',
    ];

    public function __construct(
        private readonly BatasBiayaAi $ai,
        private readonly BangunSnapshot $snapshot,
    ) {}

    /**
     * @return array{jawaban: string, sumber: list<string>, arahkan_ke_posko: bool}
     *
     * @throws AiTidakTersedia
     */
    public function __invoke(string $pesan): array
    {
        $ringkas = $this->ringkasSnapshot();

        $jawaban = $this->ai->tanya(
            'chat',
            $this->instruksi(),
            "KEADAAN TERKINI (snapshot resmi):\n".$ringkas
            ."\n\nFAQ RESMI:\n".$this->faq()
            ."\n\nPERTANYAAN JEMAAH:\n".Samarkan::teks($pesan),
        );

        $isi = $jawaban->sebagaiJson();
        if ($isi === null || ! isset($isi['jawaban']) || ! is_string($isi['jawaban']) || trim($isi['jawaban']) === '') {
            // Jawaban yang tak terbaca diperlakukan seperti tak terjawab, bukan
            // diteruskan apa adanya ke jemaah.
            return [
                'jawaban' => 'Maaf, pertanyaan ini belum dapat dijawab dari informasi resmi. Silakan tanyakan ke posko terdekat.',
                'sumber' => [],
                'arahkan_ke_posko' => true,
            ];
        }

        /** @var list<string> $sumber */
        $sumber = array_values(array_filter(
            (array) ($isi['sumber'] ?? []),
            fn ($satu) => is_string($satu) && $satu !== '',
        ));

        return [
            'jawaban' => trim($isi['jawaban']),
            'sumber' => $sumber,
            'arahkan_ke_posko' => (bool) ($isi['arahkan_ke_posko'] ?? false),
        ];
    }

    private function instruksi(): string
    {
        return <<<'TEKS'
        Anda asisten informasi Haul Abah Guru Sekumpul untuk jemaah. Jawab dalam bahasa Indonesia yang singkat, sopan, dan mudah dibaca di layar ponsel.

        Aturan yang tidak boleh dilanggar:
        - Jawab HANYA dari KEADAAN TERKINI dan FAQ RESMI yang diberikan. Jangan menambah fakta dari pengetahuan Anda sendiri.
        - Bila pertanyaan tidak terjawab oleh kedua sumber itu, jawab bahwa informasinya belum tersedia dan setel arahkan_ke_posko = true.
        - Jangan memberi nasihat medis, hukum, atau keagamaan; arahkan ke posko atau panitia.
        - Jangan menyebut nomor telepon, nama pelapor, atau data pribadi siapa pun.

        Balas HANYA sebagai JSON tanpa pagar kode, dengan bentuk:
        {"jawaban": "...", "sumber": ["snapshot" atau kunci FAQ], "arahkan_ke_posko": true|false}
        TEKS;
    }

    private function faq(): string
    {
        $baris = [];
        foreach (self::FAQ as $kunci => $isi) {
            $baris[] = "- {$kunci}: {$isi}";
        }

        return implode("\n", $baris);
    }

    /**
     * Snapshot dipadatkan menjadi teks pendek: mengirim JSON penuh berarti
     * membayar puluhan ribu token tiap pertanyaan untuk data yang tidak ditanya.
     */
    private function ringkasSnapshot(): string
    {
        $data = $this->snapshot->terakhir();
        $baris = [];

        $haul = (array) ($data['haul'] ?? []);
        if ($haul !== []) {
            $baris[] = 'Haul ke-'.($haul['ke'] ?? '?').', fase aktif: '.($haul['fase_aktif'] ?? 'belum ditetapkan').'.';
        }

        foreach ((array) ($data['kantong_parkir'] ?? []) as $kp) {
            $baris[] = 'Kantong parkir '.($kp['kode'] ?? '?').' ('.($kp['nama'] ?? '?').'): '
                .($kp['status'] ?? '?').(($kp['shuttle'] ?? false) ? ', ada shuttle' : '').'.';
        }

        // Lapisan ini memuat jalur macet DAN ditutup; statusnya ikut disebut supaya
        // bot tidak mengubah "macet" menjadi "ditutup" ketika menjawab.
        $terganggu = (array) ($data['jalur_ditutup'] ?? []);
        $baris[] = $terganggu === []
            ? 'Tidak ada jalur yang sedang macet atau ditutup.'
            : 'Jalur terganggu: '.implode(', ', array_map(
                fn ($j) => (string) ($j['nama'] ?? '?').' ('.(string) ($j['status'] ?? '?').')',
                $terganggu,
            )).'.';

        foreach ((array) ($data['pengumuman'] ?? []) as $satu) {
            $baris[] = 'Pengumuman: '.($satu['judul'] ?? '').' — '.($satu['isi'] ?? '');
        }

        return implode("\n", $baris);
    }
}
