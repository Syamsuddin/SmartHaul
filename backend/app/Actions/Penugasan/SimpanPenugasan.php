<?php

namespace App\Actions\Penugasan;

use App\Exceptions\GalatDomain;
use App\Models\Haul;
use App\Models\Pengguna;
use App\Models\Penugasan;
use App\Models\Posko;
use App\Models\Relawan;
use App\Models\Subposko;
use Illuminate\Database\QueryException;

/**
 * Tugaskan relawan ke posko/subposko (docs/06 § Relawan).
 *
 * Hanya relawan `aktif` yang boleh ditugaskan — penugasan adalah izin kerja di
 * lapangan, bukan antrean verifikasi. Irisan tanggal ditolak oleh constraint
 * EXCLUDE di basis data; di sini ia diterjemahkan jadi 409 yang terbaca.
 */
class SimpanPenugasan
{
    /** @param array<string, mixed> $data */
    public function __invoke(array $data, ?Penugasan $penugasan = null, ?Pengguna $pengguna = null): Penugasan
    {
        $relawan = Relawan::findOrFail($data['relawan_id'] ?? ($penugasan === null ? null : $penugasan->relawan_id));

        if ($relawan->status_keanggotaan !== 'aktif') {
            throw GalatDomain::statusTidakSesuai(
                'Hanya relawan berstatus aktif yang bisa ditugaskan.',
                ['status_sekarang' => $relawan->status_keanggotaan],
            );
        }

        $atribut = array_filter([
            'relawan_id' => $relawan->id,
            'haul_id' => $data['haul_id'] ?? ($penugasan === null ? null : $penugasan->haul_id) ?? Haul::aktif()?->id,
            'posko_id' => $data['posko_id'] ?? null,
            'subposko_id' => $data['subposko_id'] ?? null,
            'peran_lapangan' => $data['peran_lapangan'] ?? null,
            'tugas' => $data['tugas'] ?? null,
            'shift_mulai' => $data['shift_mulai'] ?? null,
            'shift_selesai' => $data['shift_selesai'] ?? null,
            'tanggal_mulai' => $data['tanggal_mulai'] ?? null,
            'tanggal_selesai' => $data['tanggal_selesai'] ?? null,
            'status' => $data['status'] ?? null,
        ], fn ($nilai) => $nilai !== null);

        if ($pengguna !== null) {
            $this->pastikanDalamLingkup($relawan, $atribut, $pengguna);
        }

        try {
            if ($penugasan === null) {
                return Penugasan::create($atribut);
            }

            $penugasan->update($atribut);

            return $penugasan->refresh();
        } catch (QueryException $e) {
            // 23P01 = exclusion_violation, dilempar constraint penugasan_tanpa_irisan.
            // Tanpa terjemahan ini, irisan tanggal muncul sebagai 500, bukan 409 yang
            // dijanjikan kontrak.
            if ($e->getCode() === '23P01') {
                throw GalatDomain::statusTidakSesuai(
                    'Relawan ini sudah punya penugasan aktif pada rentang tanggal yang beririsan.',
                    ['relawan_id' => $relawan->id],
                );
            }

            throw $e;
        }
    }

    /**
     * Koordinator hanya boleh menugaskan relawan lingkupnya ke lokasi lingkupnya.
     * Policy pada controller hanya memeriksa peran dan baris LAMA, sehingga tanpa
     * pemeriksaan ini koordinator zona A dapat menempatkan relawan ke posko zona B.
     *
     * @param  array<string, mixed>  $atribut
     */
    private function pastikanDalamLingkup(Relawan $relawan, array $atribut, Pengguna $pengguna): void
    {
        if ($pengguna->adalahAdmin()) {
            return;
        }

        if (! Relawan::query()->dalamLingkup($pengguna)->whereKey($relawan->id)->exists()) {
            throw GalatDomain::diLuarLingkup('relawan di dalam lingkup Anda');
        }

        $zona = $pengguna->lingkupZonaId();
        if ($zona === null) {
            return;
        }

        $poskoId = $atribut['posko_id'] ?? null;
        if ($poskoId !== null && ! Posko::where('id', $poskoId)->where('zona_koordinasi_id', $zona)->exists()) {
            throw GalatDomain::diLuarLingkup('posko di dalam zona Anda');
        }

        $subposkoId = $atribut['subposko_id'] ?? null;
        if ($subposkoId !== null && ! Subposko::where('subposko.id', $subposkoId)
            ->whereExists(fn ($q) => $q->selectRaw('1')->from('posko')
                ->whereColumn('posko.id', 'subposko.posko_id')
                ->where('posko.zona_koordinasi_id', $zona))->exists()) {
            throw GalatDomain::diLuarLingkup('subposko di dalam zona Anda');
        }
    }
}
