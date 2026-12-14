<?php

namespace App\Actions\Ai;

use App\Exceptions\GalatDomain;
use App\Models\Haul;
use App\Models\Prediksi;
use App\Services\Claude\AiTidakTersedia;
use App\Support\BatasBiayaAi;
use Illuminate\Support\Facades\DB;

/**
 * Prediksi beban haul dari data historis (F-14, docs/01).
 *
 * Angkanya STATISTIK, bukan keluaran model: median antar-haul per objek, dengan
 * rentang dari nilai terendah dan tertinggi yang pernah terjadi. AI hanya boleh
 * menuliskan penjelasannya. Alasannya sederhana — angka prediksi dipakai untuk
 * memesan nasi dan menyiapkan lahan parkir, dan angka yang tidak dapat ditelusuri
 * ke data tidak layak dipakai untuk itu.
 */
class HitungPrediksi
{
    /**
     * Satu haul tidak mengandung keterangan apa pun tentang ragam antar-haul,
     * jadi rentangnya dilebarkan ±20% alih-alih dilaporkan setajam nol. Rentang
     * selebar nol akan dibaca komando sebagai kepastian yang tidak ada.
     */
    private const LEBAR_HAUL_TUNGGAL = 0.2;

    public function __construct(private readonly BatasBiayaAi $ai) {}

    /** @return int jumlah baris prediksi yang ditulis */
    public function __invoke(Haul $haul): int
    {
        $baris = DB::table('data_historis')
            ->where('haul_id', '!=', $haul->id)
            ->get(['haul_id', 'metrik', 'objek_id', 'nilai']);

        $haulTerekam = $baris->pluck('haul_id')->unique()->count();
        if ($haulTerekam < 1) {
            throw GalatDomain::dataHistorisKurang($haulTerekam);
        }

        $label = $this->label($baris->pluck('objek_id')->filter()->unique()->all());

        /** @var array<string, list<float>> $perObjek */
        $perObjek = [];
        foreach ($baris as $satu) {
            $objek = $satu->metrik.':'.($satu->objek_id === null
                ? 'total'
                : ($label[$satu->objek_id] ?? $satu->objek_id));
            $perObjek[$objek][] = (float) $satu->nilai;
        }

        $hitung = [];
        foreach ($perObjek as $objek => $nilai) {
            $hitung[$objek] = $this->statistik($nilai);
        }

        $penjelasan = $this->penjelasan($hitung);

        DB::transaction(function () use ($haul, $hitung, $penjelasan) {
            foreach ($hitung as $objek => $angka) {
                Prediksi::updateOrCreate(
                    ['haul_id' => $haul->id, 'objek' => $objek],
                    $angka + [
                        'metode' => 'median_historis',
                        'penjelasan_ai' => $penjelasan[$objek] ?? null,
                        'dihitung_at' => now(),
                    ],
                );
            }
        });

        return count($hitung);
    }

    /**
     * @param  list<float>  $nilai
     * @return array{nilai: float, rentang_bawah: float, rentang_atas: float}
     */
    private function statistik(array $nilai): array
    {
        sort($nilai);
        $n = count($nilai);
        $tengah = (int) floor(($n - 1) / 2);
        $median = $n % 2 === 1
            ? $nilai[$tengah]
            : ($nilai[$tengah] + $nilai[$tengah + 1]) / 2;

        if ($n < 2) {
            $bawah = $median * (1 - self::LEBAR_HAUL_TUNGGAL);
            $atas = $median * (1 + self::LEBAR_HAUL_TUNGGAL);
        } else {
            $bawah = $nilai[0];
            $atas = $nilai[$n - 1];
        }

        // Pembulatan dilakukan setelah pelebaran, lalu rentangnya dijepit: tanpa ini
        // nilai kecil yang dibulatkan bisa jatuh di luar rentangnya sendiri.
        $median = round($median, 2);

        return [
            'nilai' => $median,
            'rentang_bawah' => min(round($bawah, 2), $median),
            'rentang_atas' => max(round($atas, 2), $median),
        ];
    }

    /**
     * Nama objek dicocokkan lewat KODE/NAMA, bukan id: kantong parkir dan dapur
     * dibuat ulang tiap haul, jadi id haul lalu tidak pernah sama dengan id haul ini.
     *
     * @param  list<string>  $objekId
     * @return array<string, string>
     */
    private function label(array $objekId): array
    {
        if ($objekId === []) {
            return [];
        }

        $peta = [];
        foreach ([
            ['kantong_parkir', 'kode'],
            ['barang', 'nama'],
            ['dapur', 'nama'],
            ['posko', 'nama'],
        ] as [$tabel, $kolom]) {
            foreach (DB::table($tabel)->whereIn('id', $objekId)->get(['id', $kolom]) as $satu) {
                $peta[$satu->id] ??= (string) $satu->{$kolom};
            }
        }

        return $peta;
    }

    /**
     * Penjelasan bersifat tambahan: bila AI mati atau kuota habis, prediksinya
     * tetap tersimpan tanpa penjelasan (docs/08 § degradasi anggun).
     *
     * @param  array<string, array{nilai: float, rentang_bawah: float, rentang_atas: float}>  $hitung
     * @return array<string, string>
     */
    private function penjelasan(array $hitung): array
    {
        if ($hitung === []) {
            return [];
        }

        try {
            $isi = $this->ai->tanya(
                'prediksi',
                <<<'TEKS'
                Anda menjelaskan angka prediksi beban Haul Abah Guru Sekumpul kepada panitia. Angka sudah dihitung secara statistik dari haul-haul terdahulu (median, dengan rentang dari nilai terendah dan tertinggi yang pernah terjadi).

                JANGAN mengubah, membulatkan, atau mengusulkan angka lain. Tugas Anda hanya menuliskan satu kalimat bahasa Indonesia per objek yang menjelaskan arti angkanya bagi persiapan di lapangan.

                Balas HANYA sebagai JSON tanpa pagar kode: {"<objek>": "<satu kalimat>"}
                TEKS,
                (string) json_encode($hitung),
            )->sebagaiJson();
        } catch (AiTidakTersedia) {
            return [];
        }

        if ($isi === null) {
            return [];
        }

        $hasil = [];
        foreach ($isi as $objek => $teks) {
            // Kunci dicor ke string: PHP mengubah kunci JSON yang berupa angka menjadi
            // int, dan objek di sini selalu berbentuk "metrik:label".
            $kunci = (string) $objek;
            if (is_string($teks) && isset($hitung[$kunci])) {
                $hasil[$kunci] = trim($teks);
            }
        }

        return $hasil;
    }
}
