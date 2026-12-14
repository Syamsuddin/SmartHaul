<?php

namespace App\Actions\Dapur;

use App\Models\Dapur;
use Illuminate\Support\Facades\DB;

/**
 * Porsi dimasak & disalurkan HARI INI untuk satu dapur (docs/06 § Dapur).
 *
 * Dihitung dari kejadian setiap kali dibaca, bukan disimpan sebagai kolom:
 * "hari ini" bergeser tiap tengah malam, dan kolom yang ditimpa akan membawa
 * angka kemarin ke hari berikutnya.
 */
class HitungPorsiDapur
{
    /** @return array{porsi_masak_hari_ini: int, porsi_salur_hari_ini: int} */
    public function __invoke(Dapur $dapur): array
    {
        $baris = DB::table('produksi_dapur')
            ->where('dapur_id', $dapur->id)
            ->whereBetween('waktu', [now()->startOfDay(), now()->endOfDay()])
            ->selectRaw('COALESCE(SUM(porsi_masak), 0) as masak, COALESCE(SUM(porsi_salur), 0) as salur')
            ->first();

        return [
            'porsi_masak_hari_ini' => (int) ($baris->masak ?? 0),
            'porsi_salur_hari_ini' => (int) ($baris->salur ?? 0),
        ];
    }
}
