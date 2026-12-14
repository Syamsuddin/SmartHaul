<?php

namespace App\Actions\Wa;

use App\Actions\Laporan\BuatLaporan;
use App\Exceptions\GalatDomain;
use App\Models\Laporan;
use App\Models\LogAudit;
use App\Models\Pengguna;
use App\Models\PesanWa;
use App\Support\Kejadian;
use Illuminate\Support\Facades\DB;

/**
 * Petugas memverifikasi draf AI menjadi laporan (F-12, kontrak
 * POST /pesan-wa/{id}/jadikan-laporan).
 *
 * Inilah gerbang manusianya: isi yang disimpan adalah isi yang DIKIRIM petugas,
 * bukan `draf_ai`. Draf hanya mengisi formulir di layar; bila petugas mengoreksi
 * jenis atau deskripsinya, koreksi itulah yang menjadi laporan.
 */
class JadikanLaporanDariWa
{
    public function __construct(private readonly BuatLaporan $buat) {}

    /** @param array<string, mixed> $data LaporanInput dari petugas */
    public function __invoke(PesanWa $pesan, array $data, Pengguna $pengguna): Laporan
    {
        return DB::transaction(function () use ($pesan, $data, $pengguna) {
            // Dikunci: dua petugas membuka kotak masuk yang sama, dan tanpa kunci
            // keduanya bisa membuat laporan dari satu pesan.
            $terkunci = PesanWa::whereKey($pesan->id)->lockForUpdate()->firstOrFail();

            if ($terkunci->status === 'dijadikan_laporan') {
                throw GalatDomain::statusTidakSesuai(
                    'Pesan ini sudah dijadikan laporan.',
                    ['status' => $terkunci->status, 'laporan_id' => $terkunci->laporan_id],
                );
            }

            if ($terkunci->status === 'diarsipkan') {
                throw GalatDomain::statusTidakSesuai(
                    'Pesan ini sudah diarsipkan dan tidak dapat dijadikan laporan.',
                    ['status' => $terkunci->status],
                );
            }

            // Sumber selalu `wa` apa pun yang dikirim klien: asal pesannya fakta,
            // bukan pilihan petugas.
            $hasil = ($this->buat)(['sumber' => 'wa'] + $data, $pengguna);

            /** @var Laporan $laporan */
            $laporan = $hasil['status'] === Kejadian::DITERIMA
                ? $hasil['model']
                : Laporan::query()->denganGeometri()->whereKey($hasil['model']->id)->firstOrFail();

            $laporan->forceFill(['pesan_wa_id' => $terkunci->id])->save();

            $terkunci->update([
                'status' => 'dijadikan_laporan',
                'laporan_id' => $laporan->id,
            ]);

            LogAudit::catat(
                aksi: 'wa_dijadikan_laporan',
                entitas: 'pesan_wa',
                entitasId: $terkunci->id,
                // Isi pesan dan nomor pengirim TIDAK ikut ke audit (docs/20 butir 10);
                // yang dicatat hanya keputusan dan siapa yang mengambilnya.
                perubahan: [
                    'laporan_id' => $laporan->id,
                    'jenis' => $laporan->jenis,
                    'draf_dikoreksi' => $this->drafDikoreksi($terkunci, $laporan),
                ],
                penggunaId: $pengguna->id,
            );

            return $laporan;
        });
    }

    /**
     * Apakah petugas mengubah jenis atau deskripsi draf AI. Dicatat karena inilah
     * satu-satunya ukuran kualitas draf yang tersedia tanpa membaca isi pesan.
     */
    private function drafDikoreksi(PesanWa $pesan, Laporan $laporan): bool
    {
        $draf = $pesan->draf_ai;
        if (! is_array($draf)) {
            return false;
        }

        return ($draf['jenis'] ?? null) !== $laporan->jenis
            || trim((string) ($draf['deskripsi'] ?? '')) !== trim((string) $laporan->deskripsi);
    }
}
