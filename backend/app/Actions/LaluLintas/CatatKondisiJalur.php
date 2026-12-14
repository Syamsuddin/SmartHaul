<?php

namespace App\Actions\LaluLintas;

use App\Models\Jalur;
use App\Models\KondisiJalur;
use App\Models\Pengguna;
use App\Support\Kejadian;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Carbon;

/**
 * Lapor kondisi satu ruas (docs/06 § Kondisi jalur). Append-only dan idempoten
 * per client_uuid: laporan dari perangkat yang baru tersambung kembali tidak boleh
 * menumpuk jadi riwayat palsu.
 */
class CatatKondisiJalur
{
    /**
     * @param  array{status: string, catatan?: string|null, client_uuid: string, waktu: string}  $data
     * @return array{status: string, model: Model|\stdClass}
     */
    public function __invoke(Jalur $jalur, array $data, Pengguna $pengguna): array
    {
        return Kejadian::catat(
            'kondisi_jalur',
            $data['client_uuid'],
            fn () => KondisiJalur::create([
                'id' => $data['client_uuid'],
                'jalur_id' => $jalur->id,
                'status' => $data['status'],
                'catatan' => $data['catatan'] ?? null,
                'client_uuid' => $data['client_uuid'],
                'waktu' => Carbon::parse($data['waktu']),
                'pengguna_id' => $pengguna->id,
            ]),
        );
    }
}
