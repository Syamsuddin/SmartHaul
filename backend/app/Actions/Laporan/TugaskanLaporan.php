<?php

namespace App\Actions\Laporan;

use App\Exceptions\GalatDomain;
use App\Models\Laporan;
use App\Models\Relawan;

/** Tugaskan laporan ke relawan aktif; status menjadi `ditugaskan` (docs/06). */
class TugaskanLaporan
{
    public function __invoke(Laporan $laporan, string $relawanId, ?string $catatan): Laporan
    {
        $relawan = Relawan::findOrFail($relawanId);

        if ($relawan->status_keanggotaan !== 'aktif') {
            throw GalatDomain::statusTidakSesuai(
                'Laporan hanya bisa ditugaskan kepada relawan berstatus aktif.',
                ['status_sekarang' => $relawan->status_keanggotaan],
            );
        }

        if (in_array($laporan->status, ['selesai', 'diarsipkan'], true)) {
            throw GalatDomain::statusTidakSesuai(
                'Laporan yang sudah selesai tidak bisa ditugaskan ulang.',
                ['status_sekarang' => $laporan->status],
            );
        }

        $laporan->update(array_filter([
            'relawan_id' => $relawan->id,
            // Status hanya MAJU ke 'ditugaskan'. Laporan yang sudah 'ditangani' tidak
            // dimundurkan hanya karena relawannya diganti; itu akan menembus aturan
            // hanya-maju yang ditegakkan PATCH.
            'status' => $laporan->status === 'baru' ? 'ditugaskan' : null,
            'ditugaskan_at' => $laporan->ditugaskan_at ?? now(),
            'catatan' => $catatan,
        ], fn ($nilai) => $nilai !== null));

        return $laporan->muatGeometri();
    }
}
