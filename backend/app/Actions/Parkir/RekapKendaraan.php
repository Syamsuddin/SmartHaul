<?php

namespace App\Actions\Parkir;

use App\Models\Haul;
use Illuminate\Database\Query\Builder;
use Illuminate\Support\Facades\DB;

/**
 * Rekap Bus/R4/R2 per zona stiker, kantong parkir, atau jam (kontrak GET /rekap-kendaraan).
 * Stiker yang dihitung adalah yang TERLIHAT petugas, bukan zona resmi KP — selisih
 * keduanya menandakan kebocoran arahan di jalan (docs/01 user story).
 */
class RekapKendaraan
{
    /** Ekspresi kunci & label per pengelompokan; keduanya dipakai di SELECT dan GROUP BY. */
    private const KELOMPOK = [
        'zona_stiker' => ["coalesce(zs.id::text, 'tanpa_stiker')", "coalesce(zs.nama, 'Tanpa stiker')"],
        'kantong_parkir' => ['kp.id::text', 'kp.kode'],
        'jam' => ["to_char(date_trunc('hour', m.waktu), 'YYYY-MM-DD\"T\"HH24:00:00')", "to_char(date_trunc('hour', m.waktu), 'HH24:00')"],
    ];

    /** @return list<array{kunci: string, label: string, fase: string, bus: int, r4: int, r2: int, tanpa_stiker: int}> */
    public function __invoke(?Haul $haul, ?string $fase, string $kelompok = 'zona_stiker'): array
    {
        $haul ??= Haul::aktif();
        if ($haul === null) {
            return [];
        }

        [$kunci, $label] = self::KELOMPOK[$kelompok] ?? self::KELOMPOK['zona_stiker'];
        $masuk = fn (string $kondisi) => "sum(case when m.arah = 'masuk' and {$kondisi} then m.jumlah else 0 end)";

        return $this->dasar($haul->id, $fase)
            ->selectRaw("{$kunci} as kunci, {$label} as label, m.fase")
            ->selectRaw($masuk("m.jenis = 'bus'").' as bus')
            ->selectRaw($masuk("m.jenis = 'r4'").' as r4')
            ->selectRaw($masuk("m.jenis = 'r2'").' as r2')
            ->selectRaw($masuk('m.zona_stiker_id is null').' as tanpa_stiker')
            ->groupByRaw("{$kunci}, {$label}, m.fase")
            ->orderByRaw('2')
            ->get()
            ->map(fn ($b) => [
                'kunci' => (string) $b->kunci,
                'label' => (string) $b->label,
                'fase' => (string) $b->fase,
                'bus' => (int) $b->bus,
                'r4' => (int) $b->r4,
                'r2' => (int) $b->r2,
                'tanpa_stiker' => (int) $b->tanpa_stiker,
            ])
            ->values()
            ->all();
    }

    private function dasar(string $haulId, ?string $fase): Builder
    {
        return DB::table('mutasi_parkir as m')
            ->join('kantong_parkir as kp', 'kp.id', '=', 'm.kantong_parkir_id')
            ->leftJoin('zona_stiker as zs', 'zs.id', '=', 'm.zona_stiker_id')
            ->where('kp.haul_id', $haulId)
            ->when($fase !== null, fn ($q) => $q->where('m.fase', $fase));
    }
}
