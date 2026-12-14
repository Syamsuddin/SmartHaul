<?php

namespace App\Actions\Penugasan;

use App\Exceptions\GalatDomain;
use App\Models\Penugasan;
use App\Models\Relawan;
use App\Support\Kejadian;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\DB;
use Symfony\Component\HttpKernel\Exception\NotFoundHttpException;

/**
 * Check-in relawan dari QR kartu (docs/06 § Relawan).
 *
 * Idempotensi tidak lewat Support\Kejadian karena check-in bukan tabel kejadian
 * tersendiri: ia menandai baris penugasan, dan `checkin_client_uuid` yang UNIQUE
 * itulah kuncinya. Pengiriman ulang dari perangkat offline mengembalikan baris
 * yang sama berstatus duplikat, bukan jam check-in yang bergeser.
 */
class CatatCheckin
{
    /**
     * @param  array{qr_token: string, client_uuid: string, waktu: string, penugasan_id?: string|null, lat?: float|null, lng?: float|null}  $data
     * @return array{status: string, model: Penugasan}
     */
    public function __invoke(array $data): array
    {
        $relawan = Relawan::where('qr_token', $data['qr_token'])->first();

        if ($relawan === null) {
            throw new NotFoundHttpException('QR tidak dikenali.');
        }

        $sudah = Penugasan::where('checkin_client_uuid', $data['client_uuid'])->first();
        if ($sudah !== null) {
            return ['status' => Kejadian::DUPLIKAT, 'model' => $sudah];
        }

        $penugasan = $this->penugasan($relawan, $data['penugasan_id'] ?? null);

        return DB::transaction(function () use ($penugasan, $data) {
            // Baris PENUGASAN-nya yang dikunci, bukan hasil pencarian UUID yang memang
            // belum ada: memindai ulang kartu dengan UUID baru akan menimpa jam check-in
            // pertama beserta kunci idempotensinya, dan kiriman ulang yang pertama lalu
            // tidak lagi dikenali sebagai duplikat.
            $terkunci = Penugasan::whereKey($penugasan->id)->lockForUpdate()->firstOrFail();

            $kembar = Penugasan::where('checkin_client_uuid', $data['client_uuid'])->first();
            if ($kembar !== null) {
                return ['status' => Kejadian::DUPLIKAT, 'model' => $kembar];
            }

            if ($terkunci->checkin_at !== null) {
                // Check-in pertama menang. Pemindaian berikutnya tidak menggeser jamnya.
                return ['status' => Kejadian::DUPLIKAT, 'model' => $terkunci];
            }

            $penugasan = $terkunci;
            $penugasan->forceFill([
                'checkin_at' => Carbon::parse($data['waktu']),
                'checkin_client_uuid' => $data['client_uuid'],
            ])->save();

            if (isset($data['lat'], $data['lng'])) {
                DB::statement(
                    'UPDATE penugasan SET checkin_geom = ST_SetSRID(ST_MakePoint(?, ?), 4326) WHERE id = ?',
                    [$data['lng'], $data['lat'], $penugasan->id],
                );
            }

            return ['status' => Kejadian::DITERIMA, 'model' => $penugasan->refresh()];
        });
    }

    private function penugasan(Relawan $relawan, ?string $penugasanId): Penugasan
    {
        $penugasan = $penugasanId === null
            ? Penugasan::where('relawan_id', $relawan->id)->where('status', 'aktif')->latest('created_at')->first()
            // Syarat status aktif berlaku pada KEDUA cabang: tanpa itu, mengirim
            // penugasan_id bisa men-check-in penugasan yang sudah selesai atau dibatalkan.
            : Penugasan::where('id', $penugasanId)->where('relawan_id', $relawan->id)
                ->where('status', 'aktif')->first();

        if ($penugasan === null) {
            throw GalatDomain::statusTidakSesuai(
                'Relawan ini tidak punya penugasan aktif untuk di-check-in.',
                ['relawan_id' => $relawan->id],
            );
        }

        return $penugasan;
    }
}
