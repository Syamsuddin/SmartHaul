<?php

namespace App\Actions\Dapur;

use App\Models\Dapur;
use App\Models\Pengguna;
use App\Models\ProduksiDapur;
use App\Support\Kejadian;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Carbon;

/** Catat porsi dimasak & disalurkan (docs/06 § Dapur). Idempoten per client_uuid. */
class CatatProduksiDapur
{
    /**
     * @param  array{porsi_masak?: int|null, porsi_salur?: int|null, client_uuid: string, waktu: string}  $data
     * @return array{status: string, model: Model|\stdClass}
     */
    public function __invoke(Dapur $dapur, array $data, Pengguna $pengguna): array
    {
        return Kejadian::catat(
            'produksi_dapur',
            $data['client_uuid'],
            fn () => ProduksiDapur::create([
                'id' => $data['client_uuid'],
                'dapur_id' => $dapur->id,
                'porsi_masak' => $data['porsi_masak'] ?? 0,
                'porsi_salur' => $data['porsi_salur'] ?? 0,
                'client_uuid' => $data['client_uuid'],
                'waktu' => Carbon::parse($data['waktu']),
                'pengguna_id' => $pengguna->id,
            ]),
        );
    }
}
