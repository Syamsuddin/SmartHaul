<?php

namespace App\Support;

use Closure;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\UniqueConstraintViolationException;
use Illuminate\Support\Facades\DB;

/**
 * Gerbang tunggal pencatatan kejadian append-only (docs/08, docs/12).
 *
 * Idempotensi: client_uuid dibuat klien dan UNIQUE per tabel kejadian. Pengiriman
 * ulang mengembalikan baris yang sama dengan status 'duplikat', bukan menambah baris
 * (docs/06 § Mutasi kantong parkir offline, docs/16).
 */
class Kejadian
{
    public const DITERIMA = 'diterima';

    public const DUPLIKAT = 'duplikat';

    /**
     * @param  Closure(): Model  $simpan  membuat baris kejadian baru
     * @param  null|Closure(): void  $periksa  pemeriksaan domain yang hanya berlaku bagi kejadian BARU;
     *                                         dijalankan di dalam transaksi SETELAH duplikat disingkirkan,
     *                                         sehingga kiriman ulang tidak pernah diuji ulang terhadap
     *                                         keadaan yang sudah diubah oleh kejadian aslinya
     * @param  null|Closure(Model): mixed  $sesudah  proyeksi yang dihitung ulang dalam transaksi yang sama; nilai baliknya diabaikan
     *                                               Pada jalur duplikat, baris yang sudah ada dikembalikan sebagai baris mentah
     *                                               (tak ada instance Eloquent untuknya); keduanya sama-sama mengekspos ->id.
     * @return array{status: string, model: Model|\stdClass}
     */
    public static function catat(
        string $tabel,
        string $clientUuid,
        Closure $simpan,
        ?Closure $sesudah = null,
        ?Closure $periksa = null,
    ): array {
        $adaSebelumnya = DB::table($tabel)->where('client_uuid', $clientUuid)->first();
        if ($adaSebelumnya) {
            return ['status' => self::DUPLIKAT, 'model' => $adaSebelumnya];
        }

        return DB::transaction(function () use ($tabel, $clientUuid, $simpan, $sesudah, $periksa) {
            // Kunci baris lain dengan client_uuid sama bila dua permintaan tiba bersamaan.
            $kembar = DB::table($tabel)->where('client_uuid', $clientUuid)->lockForUpdate()->first();
            if ($kembar) {
                return ['status' => self::DUPLIKAT, 'model' => $kembar];
            }

            if ($periksa) {
                $periksa();
            }

            // SELECT ... FOR UPDATE hanya mengunci baris yang DIKEMBALIKANNYA. Saat baris
            // belum ada, dua permintaan dengan client_uuid sama sama-sama lolos pemeriksaan
            // di atas, lalu keduanya menyisipkan; indeks unik memenangkan satu dan yang
            // kalah menerima 23505. Itu tetap kiriman ulang, jadi jawabannya duplikat.
            try {
                $model = $simpan();
            } catch (UniqueConstraintViolationException $e) {
                $sudah = DB::table($tabel)->where('client_uuid', $clientUuid)->first();
                if ($sudah === null) {
                    throw $e; // pelanggaran unik pada kolom lain: bukan urusan idempotensi
                }

                return ['status' => self::DUPLIKAT, 'model' => $sudah];
            }
            if ($sesudah) {
                $sesudah($model);
            }

            return ['status' => self::DITERIMA, 'model' => $model];
        });
    }
}
