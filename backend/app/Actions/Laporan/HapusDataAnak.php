<?php

namespace App\Actions\Laporan;

use App\Models\Laporan;
use App\Models\LogAudit;
use Illuminate\Support\Facades\Storage;

/**
 * Retensi data anak hilang (docs/21): `data_anak` dan fotonya dihapus sekian hari
 * setelah laporan `selesai`. Yang tersisa hanyalah jejak bahwa penghapusan terjadi
 * — baris laporan sendiri tetap ada untuk rekap.
 */
class HapusDataAnak
{
    /** @return int jumlah laporan yang dibersihkan */
    public function __invoke(): int
    {
        $hari = (int) config('smarthaul.retensi_data_anak_hari');
        $batas = now()->subDays($hari);
        $jumlah = 0;

        Laporan::query()
            ->whereNotNull('data_anak')
            ->whereNull('data_anak_dihapus_at')
            ->whereNotNull('selesai_at')
            ->where('selesai_at', '<=', $batas)
            ->chunkById(100, function ($laporan) use (&$jumlah) {
                foreach ($laporan as $satu) {
                    $this->bersihkan($satu);
                    $jumlah++;
                }
            });

        return $jumlah;
    }

    private function bersihkan(Laporan $laporan): void
    {
        $path = $laporan->data_anak['foto_path'] ?? null;

        if (is_string($path) && $path !== '') {
            Storage::disk((string) config('smarthaul.disk_dokumen'))->delete($path);
        }

        $laporan->forceFill(['data_anak' => null, 'data_anak_dihapus_at' => now()])->save();

        LogAudit::catat(
            aksi: 'hapus_data_anak',
            entitas: 'laporan',
            entitasId: $laporan->id,
            perubahan: ['retensi_hari' => (int) config('smarthaul.retensi_data_anak_hari')],
        );
    }
}
