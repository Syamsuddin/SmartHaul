<?php

namespace App\Actions\Kesehatan;

use App\Models\KunjunganKesehatan;
use App\Models\Pengguna;
use App\Models\PoskoKesehatan;
use App\Support\Kejadian;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Carbon;

/**
 * Catat kunjungan posko kesehatan secara AGREGAT per jam (docs/21).
 *
 * Jam dibulatkan ke bawah ke awal jam sebelum disimpan: pencatatan per menit
 * akan mendekati jejak kunjungan perorangan, dan yang dibutuhkan posko terpadu
 * hanyalah beban per jam.
 */
class CatatKunjungan
{
    /**
     * @param  array{jam: string, jumlah: int, kategori_keluhan?: string|null, dirujuk?: int|null, client_uuid: string}  $data
     * @return array{status: string, model: Model|\stdClass}
     */
    public function __invoke(PoskoKesehatan $posko, array $data, Pengguna $pengguna): array
    {
        $jam = Carbon::parse($data['jam'])->startOfHour();

        return Kejadian::catat(
            'kunjungan_kesehatan',
            $data['client_uuid'],
            fn () => KunjunganKesehatan::create([
                'id' => $data['client_uuid'],
                'posko_kesehatan_id' => $posko->id,
                'jam' => $jam,
                'jumlah' => $data['jumlah'],
                'kategori_keluhan' => $data['kategori_keluhan'] ?? null,
                'dirujuk' => $data['dirujuk'] ?? 0,
                'client_uuid' => $data['client_uuid'],
                'pengguna_id' => $pengguna->id,
            ]),
        );
    }
}
