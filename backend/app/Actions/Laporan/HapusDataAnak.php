<?php

namespace App\Actions\Laporan;

use App\Models\Laporan;
use App\Models\LogAudit;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;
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
                    if ($this->bersihkan($satu)) {
                        $jumlah++;
                    }
                }
            });

        return $jumlah;
    }

    private function bersihkan(Laporan $laporan): bool
    {
        $path = $laporan->data_anak['foto_path'] ?? null;

        // Berkas dihapus LEBIH DULU. Menandai retensi selesai sementara penghapusan
        // gagal akan membuang satu-satunya rujukan ke foto itu sekaligus mengeluarkan
        // laporan ini dari percobaan berikutnya — berkas sensitifnya tinggal selamanya.
        if (is_string($path) && $path !== '') {
            $disk = Storage::disk((string) config('smarthaul.disk_dokumen'));
            if ($disk->exists($path) && $disk->delete($path) === false) {
                Log::warning('retensi data_anak tertunda: berkas gagal dihapus', ['laporan_id' => $laporan->id]);

                return false;
            }
        }

        // Penandaan dan auditnya satu transaksi: penanda yang tersimpan tanpa audit
        // membuat laporan ini dilewati selamanya, dan jejak penghapusan yang diwajibkan
        // docs/21 hilang tanpa bisa dipulihkan.
        DB::transaction(function () use ($laporan) {
            $laporan->forceFill(['data_anak' => null, 'data_anak_dihapus_at' => now()])->save();

            LogAudit::catat(
                aksi: 'hapus_data_anak',
                entitas: 'laporan',
                entitasId: $laporan->id,
                perubahan: ['retensi_hari' => (int) config('smarthaul.retensi_data_anak_hari')],
            );
        });

        return true;
    }
}
