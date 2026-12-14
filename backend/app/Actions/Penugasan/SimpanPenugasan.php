<?php

namespace App\Actions\Penugasan;

use App\Exceptions\GalatDomain;
use App\Models\Haul;
use App\Models\Penugasan;
use App\Models\Relawan;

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
    public function __invoke(array $data, ?Penugasan $penugasan = null): Penugasan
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

        if ($penugasan === null) {
            return Penugasan::create($atribut);
        }

        $penugasan->update($atribut);

        return $penugasan->refresh();
    }
}
