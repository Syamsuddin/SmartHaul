<?php

namespace App\Actions\LaluLintas;

use App\Models\Rute;

/**
 * Gabungkan geometri ruas sebuah rute menjadi satu LineString terurut
 * (kontrak: `rute[].geom` pada snapshot publik).
 *
 * Sengaja digabung di PHP, bukan dengan ST_LineMerge: fungsi itu menyambung
 * berdasarkan kedekatan titik dan boleh membalik arah hasilnya, sedangkan di sini
 * urutan dan arah justru yang bermakna — rute kepulangan adalah ruas yang sama
 * dengan kedatangan, dibaca terbalik. Titik sambung di persimpangan muncul sekali,
 * bukan dua kali.
 *
 * @see SusunJalurRute untuk aturan bersambungnya
 */
class GabungGeometriRute
{
    /** @return array{type: string, coordinates: list<list<float>>}|null */
    public function __invoke(Rute $rute): ?array
    {
        $rute->loadMissing('jalur');
        $titik = [];

        foreach ($rute->jalur as $ruas) {
            $geom = $ruas->geometri('geom');
            $koordinat = $geom['coordinates'] ?? null;

            if (! is_array($koordinat) || $koordinat === []) {
                continue;
            }

            if ($ruas->pivot?->getAttribute('arah') === 'berlawanan') {
                $koordinat = array_reverse($koordinat);
            }

            foreach ($koordinat as $satu) {
                $baru = [(float) $satu[0], (float) $satu[1]];
                if ($titik !== [] && end($titik) === $baru) {
                    continue; // titik sambung di persimpangan hanya sekali
                }
                $titik[] = $baru;
            }
        }

        return count($titik) < 2 ? null : ['type' => 'LineString', 'coordinates' => $titik];
    }
}
