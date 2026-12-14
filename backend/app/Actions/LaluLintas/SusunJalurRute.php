<?php

namespace App\Actions\LaluLintas;

use App\Exceptions\GalatDomain;
use App\Models\Jalur;
use App\Models\Rute;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;

/**
 * Simpan urutan ruas sebuah rute, menolak rantai yang tidak bersambung
 * (docs/06 § Rute resmi, kontrak PUT /rute/{id}/jalur).
 *
 * Arah tidak melekat pada jalur melainkan pada pemakaiannya dalam rute: ruas yang
 * sama bisa dipakai searah pada fase kedatangan dan berlawanan pada kepulangan.
 * Karena itu pangkal dan ujung satu langkah dihitung dari `arah`, bukan dari kolom
 * jalur. Seluruh urutan ditulis dalam satu transaksi: rute setengah tersimpan akan
 * menayangkan jalan yang tidak pernah disetujui siapa pun.
 */
class SusunJalurRute
{
    /** @param list<array{jalur_id: string, arah: string}> $langkah */
    public function __invoke(Rute $rute, array $langkah): Rute
    {
        // Hanya ruas AKTIF yang boleh menyusun rute (docs/06): rute yang tersusun dari
        // ruas nonaktif tetap ditayangkan snapshot seolah jalan itu masih dipakai.
        $jalur = Jalur::whereIn('id', array_column($langkah, 'jalur_id'))
            ->where('aktif', true)
            ->get()->keyBy('id');

        $this->pastikanBersambung($langkah, $jalur);

        DB::transaction(function () use ($rute, $langkah) {
            // Baris rute induk dikunci lebih dulu: dua penggantian serentak sama-sama
            // menyelesaikan DELETE lalu berebut menyisipkan (rute_id, urutan) yang sama,
            // dan yang kalah gagal dengan 500.
            Rute::whereKey($rute->getKey())->lockForUpdate()->firstOrFail();

            DB::table('rute_jalur')->where('rute_id', $rute->id)->delete();

            $baris = [];
            foreach ($langkah as $i => $satu) {
                $baris[] = [
                    'rute_id' => $rute->id,
                    'jalur_id' => $satu['jalur_id'],
                    'urutan' => $i + 1,
                    'arah' => $satu['arah'],
                ];
            }

            if ($baris !== []) {
                DB::table('rute_jalur')->insert($baris);
            }
        });

        return $rute->refresh();
    }

    /**
     * @param  list<array{jalur_id: string, arah: string}>  $langkah
     * @param  Collection<string, Jalur>  $jalur
     */
    private function pastikanBersambung(array $langkah, $jalur): void
    {
        $ujungSebelumnya = null;

        foreach ($langkah as $i => $satu) {
            $ruas = $jalur->get($satu['jalur_id']);
            if ($ruas === null) {
                // Tak ditemukan di antara ruas aktif: bisa karena memang tak ada, bisa
                // karena nonaktif. Keduanya membuat rantai tak sah.
                throw GalatDomain::ruteTidakBersambung(max(1, $i));
            }

            [$pangkal, $ujung] = self::ujung($ruas, $satu['arah']);

            if ($ujungSebelumnya !== null && $ujungSebelumnya !== $pangkal) {
                // Ruas ke-($i+1) tidak menyambung, jadi rantai masih utuh sampai ke-$i.
                throw GalatDomain::ruteTidakBersambung($i);
            }

            $ujungSebelumnya = $ujung;
        }
    }

    /**
     * Pangkal dan ujung satu langkah menurut arah pemakaiannya.
     *
     * @return array{0: string, 1: string}
     */
    public static function ujung(Jalur $jalur, string $arah): array
    {
        return $arah === 'berlawanan'
            ? [$jalur->p_akhir_id, $jalur->p_awal_id]
            : [$jalur->p_awal_id, $jalur->p_akhir_id];
    }
}
