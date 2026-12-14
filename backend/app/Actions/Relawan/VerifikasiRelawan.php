<?php

namespace App\Actions\Relawan;

use App\Exceptions\GalatDomain;
use App\Models\LogAudit;
use App\Models\Pengguna;
use App\Models\Relawan;
use Illuminate\Support\Facades\DB;

/**
 * calon → aktif / ditolak (docs/06 § Relawan). Hanya status `calon` yang bisa
 * diverifikasi: memverifikasi ulang relawan aktif akan menghapus jejak siapa yang
 * meluluskannya, jadi ditolak 409.
 */
class VerifikasiRelawan
{
    public function __invoke(Relawan $relawan, string $keputusan, ?string $catatan, Pengguna $pengguna): Relawan
    {
        // Baris dikunci dan dibaca ulang DI DALAM transaksi: penjaga "sekali saja" yang
        // membaca model tanpa kunci bisa dilewati dua permintaan serentak, dan yang
        // terakhir menimpa verifikasi_oleh — justru jejak yang hendak dijaga aksi ini.
        // Auditnya ikut dalam transaksi yang sama agar tak pernah ada keputusan tanpa jejak.
        return DB::transaction(function () use ($relawan, $keputusan, $catatan, $pengguna) {
            $terkunci = Relawan::whereKey($relawan->id)->lockForUpdate()->firstOrFail();

            if ($terkunci->status_keanggotaan !== 'calon') {
                throw GalatDomain::statusTidakSesuai(
                    'Hanya relawan berstatus calon yang bisa diverifikasi.',
                    ['status_sekarang' => $terkunci->status_keanggotaan],
                );
            }

            $terkunci->update([
                'status_keanggotaan' => $keputusan,
                'verifikasi_oleh' => $pengguna->id,
                'verifikasi_at' => now(),
                'catatan_verifikasi' => $catatan,
            ]);

            LogAudit::catat(
                aksi: 'verifikasi_relawan',
                entitas: 'relawan',
                entitasId: $terkunci->id,
                perubahan: ['keputusan' => $keputusan],
                penggunaId: $pengguna->id,
            );

            return $terkunci->refresh();
        });
    }
}
