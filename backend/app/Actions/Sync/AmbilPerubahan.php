<?php

namespace App\Actions\Sync;

use App\Models\Barang;
use App\Models\Dapur;
use App\Models\FasilitasKebersihan;
use App\Models\Haul;
use App\Models\Jalur;
use App\Models\KantongParkir;
use App\Models\Laporan;
use App\Models\Pengguna;
use App\Models\Pengumuman;
use App\Models\Penugasan;
use App\Models\Posko;
use App\Models\PoskoKesehatan;
use App\Models\Subposko;
use App\Models\ZonaStiker;
use Illuminate\Support\Carbon;

/**
 * Delta data acuan sejak waktu tertentu, dibatasi lingkup pengguna
 * (docs/06 § Masuk & muat awal, docs/05). Dipakai GET /sync/pull.
 */
class AmbilPerubahan
{
    /** @return array<string, mixed> */
    public function __invoke(Pengguna $pengguna, Carbon $sejak, ?Haul $haul): array
    {
        $haul ??= Haul::aktif();
        $sejakFilter = fn ($q) => $q->where('updated_at', '>', $sejak);
        $perHaul = fn ($q) => $haul ? $q->where('haul_id', $haul->id) : $q->whereRaw('false');

        return [
            'server_time' => now()->toIso8601String(),
            'haul' => $haul,
            'penugasan' => Penugasan::query()
                ->with(['relawan:id,nama_lengkap', 'posko:id,nama', 'subposko:id,nama'])
                ->dalamLingkup($pengguna)
                ->when($haul, fn ($q) => $q->where('haul_id', $haul->id))
                ->tap($sejakFilter)->get(),
            'kantong_parkir' => KantongParkir::query()->denganGeometri()->tap($perHaul)->tap($sejakFilter)->get(),
            'zona_stiker' => ZonaStiker::query()->tap($perHaul)->tap($sejakFilter)->get(),
            'barang' => Barang::query()->tap($perHaul)->tap($sejakFilter)->get(),
            'dapur' => Dapur::query()->denganGeometri()->tap($perHaul)->tap($sejakFilter)->get(),
            'posko' => Posko::query()->denganGeometri()->dalamLingkup($pengguna)->tap($sejakFilter)->get(),
            'subposko' => Subposko::query()->denganGeometri()->dalamLingkup($pengguna)->tap($sejakFilter)->get(),
            'posko_kesehatan' => PoskoKesehatan::query()->denganGeometri()->tap($perHaul)->tap($sejakFilter)->get(),
            'fasilitas_kebersihan' => FasilitasKebersihan::query()->denganGeometri()->tap($perHaul)->tap($sejakFilter)->get(),
            'jalur' => Jalur::query()->denganGeometri()->tap($sejakFilter)->get(),
            'laporan_saya' => Laporan::query()->denganGeometri()->dalamLingkup($pengguna)
                ->when($haul, fn ($q) => $q->where('haul_id', $haul->id))
                ->tap($sejakFilter)->get(),
            'pengumuman' => Pengumuman::query()->where('status', 'terbit')->tap($perHaul)->tap($sejakFilter)->get(),
        ];
    }
}
