<?php

namespace App\Actions\Relawan;

use App\Exceptions\GalatDomain;
use App\Models\LogAudit;
use App\Models\Pengguna;
use App\Models\Relawan;

/**
 * calon → aktif / ditolak (docs/06 § Relawan). Hanya status `calon` yang bisa
 * diverifikasi: memverifikasi ulang relawan aktif akan menghapus jejak siapa yang
 * meluluskannya, jadi ditolak 409.
 */
class VerifikasiRelawan
{
    public function __invoke(Relawan $relawan, string $keputusan, ?string $catatan, Pengguna $pengguna): Relawan
    {
        if ($relawan->status_keanggotaan !== 'calon') {
            throw GalatDomain::statusTidakSesuai(
                'Hanya relawan berstatus calon yang bisa diverifikasi.',
                ['status_sekarang' => $relawan->status_keanggotaan],
            );
        }

        $relawan->update([
            'status_keanggotaan' => $keputusan,
            'verifikasi_oleh' => $pengguna->id,
            'verifikasi_at' => now(),
            'catatan_verifikasi' => $catatan,
        ]);

        LogAudit::catat(
            aksi: 'verifikasi_relawan',
            entitas: 'relawan',
            entitasId: $relawan->id,
            perubahan: ['keputusan' => $keputusan],
            penggunaId: $pengguna->id,
        );

        return $relawan->refresh();
    }
}
