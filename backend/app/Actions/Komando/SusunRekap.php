<?php

namespace App\Actions\Komando;

use App\Models\Haul;
use App\Models\Pengguna;
use Illuminate\Database\Query\Builder;
use Illuminate\Support\Facades\DB;

/**
 * Rekap relawan, posko, logistik, dan dapur per kelompok (docs/06 § Rekap, F-11).
 *
 * Satu baris per kelompok, dengan kunci dan label terpisah: kunci dipakai klien
 * untuk menautkan baris ke objeknya, label untuk dibaca manusia di xlsx.
 */
class SusunRekap
{
    public const KELOMPOK = ['zona_koordinasi', 'posko', 'organisasi'];

    /** @return array{kelompok: string, baris: list<array<string, mixed>>} */
    public function __invoke(Pengguna $pengguna, ?Haul $haul, string $kelompok): array
    {
        $baris = match ($kelompok) {
            'posko' => $this->perPosko($pengguna, $haul),
            'organisasi' => $this->perOrganisasi($haul),
            default => $this->perZona($pengguna, $haul),
        };

        return ['kelompok' => $kelompok, 'baris' => $baris];
    }

    /** @return list<array<string, mixed>> */
    private function perZona(Pengguna $pengguna, ?Haul $haul): array
    {
        $zona = DB::table('zona_koordinasi')
            ->when($haul, fn ($q) => $q->where('haul_id', $haul->id))
            ->when($pengguna->lingkupZonaId(), fn ($q, $z) => $q->where('id', $z))
            ->orderBy('nomor')
            ->get(['id', 'nomor', 'nama']);

        return $zona->map(fn ($z) => $this->baris(
            kunci: (string) $z->id,
            label: 'Zona '.$z->nomor.' — '.$z->nama,
            poskoDalam: fn ($q) => $q->where('posko.zona_koordinasi_id', $z->id),
        ))->values()->all();
    }

    /** @return list<array<string, mixed>> */
    private function perPosko(Pengguna $pengguna, ?Haul $haul): array
    {
        $posko = DB::table('posko')
            ->when($haul, fn ($q) => $q->where('haul_id', $haul->id))
            ->when($pengguna->lingkupZonaId(), fn ($q, $z) => $q->where('zona_koordinasi_id', $z))
            ->orderBy('nama')
            ->limit(500)
            ->get(['id', 'nama']);

        return $posko->map(fn ($p) => $this->baris(
            kunci: (string) $p->id,
            label: (string) $p->nama,
            poskoDalam: fn ($q) => $q->where('posko.id', $p->id),
        ))->values()->all();
    }

    /** @return list<array<string, mixed>> */
    private function perOrganisasi(?Haul $haul): array
    {
        $organisasi = DB::table('organisasi')->orderBy('nama')->get(['id', 'nama']);

        return $organisasi->map(fn ($o) => [
            'kunci' => (string) $o->id,
            'label' => (string) $o->nama,
            'relawan_aktif' => DB::table('relawan')->where('organisasi_id', $o->id)
                ->where('status_keanggotaan', 'aktif')->count(),
            'relawan_calon' => DB::table('relawan')->where('organisasi_id', $o->id)
                ->where('status_keanggotaan', 'calon')->count(),
            'posko' => 0,
            'subposko' => 0,
            'penugasan_aktif' => DB::table('penugasan')
                ->join('relawan', 'relawan.id', '=', 'penugasan.relawan_id')
                ->where('relawan.organisasi_id', $o->id)
                ->where('penugasan.status', 'aktif')->count(),
            'checkin' => DB::table('penugasan')
                ->join('relawan', 'relawan.id', '=', 'penugasan.relawan_id')
                ->where('relawan.organisasi_id', $o->id)
                ->whereNotNull('penugasan.checkin_at')->count(),
            'laporan_selesai' => 0,
            'barang_di_bawah_ambang' => DB::table('barang')->where('organisasi_id', $o->id)
                ->whereNotNull('ambang_min')->whereColumn('stok_cache', '<', 'ambang_min')->count(),
            'porsi_salur' => (int) DB::table('produksi_dapur as p')
                ->join('dapur as d', 'd.id', '=', 'p.dapur_id')
                ->where('d.organisasi_id', $o->id)
                ->sum('p.porsi_salur'),
        ])->values()->all();
    }

    /**
     * Satu baris rekap untuk sehimpunan posko.
     *
     * @param  \Closure(Builder): Builder  $poskoDalam
     * @return array<string, mixed>
     */
    private function baris(string $kunci, string $label, \Closure $poskoDalam): array
    {
        $poskoId = $poskoDalam(DB::table('posko'))->pluck('posko.id');

        $relawanDiPosko = DB::table('penugasan')
            ->whereIn('penugasan.posko_id', $poskoId);

        return [
            'kunci' => $kunci,
            'label' => $label,
            'relawan_aktif' => (clone $relawanDiPosko)
                ->join('relawan', 'relawan.id', '=', 'penugasan.relawan_id')
                ->where('relawan.status_keanggotaan', 'aktif')
                ->distinct()->count('relawan.id'),
            'relawan_calon' => (clone $relawanDiPosko)
                ->join('relawan', 'relawan.id', '=', 'penugasan.relawan_id')
                ->where('relawan.status_keanggotaan', 'calon')
                ->distinct()->count('relawan.id'),
            'posko' => $poskoId->count(),
            'subposko' => DB::table('subposko')->whereIn('posko_id', $poskoId)->count(),
            'penugasan_aktif' => (clone $relawanDiPosko)->where('penugasan.status', 'aktif')->count(),
            'checkin' => (clone $relawanDiPosko)->whereNotNull('penugasan.checkin_at')->count(),
            'laporan_selesai' => DB::table('laporan')->whereIn('posko_id', $poskoId)
                ->where('status', 'selesai')->count(),
            'barang_di_bawah_ambang' => 0,
            'porsi_salur' => 0,
        ];
    }
}
