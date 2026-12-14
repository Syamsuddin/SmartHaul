<?php

namespace App\Actions\Komando;

use App\Exceptions\GalatDomain;
use App\Models\LogAudit;
use App\Models\Pengguna;
use App\Models\Pengumuman;
use App\Services\Push\KirimPush;
use Illuminate\Support\Facades\DB;

/**
 * Terbitkan pengumuman + kirim push (docs/06 § Pengumuman, F-18).
 *
 * Pengumuman publik adalah GERBANG MANUSIA (docs/22): ia terbaca jemaah di luar
 * sistem dan tidak bisa benar-benar ditarik kembali, jadi hanya admin yang boleh,
 * dan hanya dengan konfirmasi ulang yang eksplisit. Siapa yang mengonfirmasi
 * disimpan di kolomnya sendiri, bukan hanya di log.
 */
class TerbitkanPengumuman
{
    /** Topik push per sasaran; publik memakai topik yang juga disetel aplikasi jemaah. */
    private const TOPIK = [
        'publik' => 'publik',
        'semua_petugas' => 'petugas',
        'zona_koordinasi' => 'zona',
        'organisasi' => 'organisasi',
    ];

    public function __construct(private readonly KirimPush $push) {}

    public function __invoke(Pengumuman $pengumuman, bool $konfirmasi, Pengguna $pengguna): Pengumuman
    {
        if (! $konfirmasi) {
            throw GalatDomain::statusTidakSesuai(
                'Penerbitan pengumuman memerlukan konfirmasi ulang.',
                ['butuh' => 'konfirmasi=true'],
            );
        }

        if ($pengumuman->status === 'terbit') {
            throw GalatDomain::statusTidakSesuai(
                'Pengumuman ini sudah terbit.',
                ['status_sekarang' => $pengumuman->status],
            );
        }

        $terbit = DB::transaction(function () use ($pengumuman, $pengguna) {
            $terkunci = Pengumuman::whereKey($pengumuman->getKey())->lockForUpdate()->firstOrFail();

            if ($terkunci->status === 'terbit') {
                throw GalatDomain::statusTidakSesuai('Pengumuman ini sudah terbit.', ['status_sekarang' => 'terbit']);
            }

            $terkunci->update([
                'status' => 'terbit',
                'terbit_at' => now(),
                'konfirmasi_oleh' => $pengguna->id,
            ]);

            LogAudit::catat(
                aksi: 'terbitkan_pengumuman',
                entitas: 'pengumuman',
                entitasId: $terkunci->id,
                perubahan: ['sasaran' => $terkunci->sasaran],
                penggunaId: $pengguna->id,
            );

            return $terkunci->refresh();
        });

        // Push dikirim SESUDAH transaksi: kegagalan FCM tidak boleh membatalkan
        // penerbitan yang sudah sah (docs/14 § Degradasi), dan sebaliknya penerbitan
        // yang gagal tidak boleh menyisakan notifikasi yang sudah telanjur terkirim.
        $this->push->keTopik(
            self::TOPIK[$terbit->sasaran] ?? 'petugas',
            $terbit->judul,
            $terbit->isi,
            array_filter([
                'pengumuman_id' => (string) $terbit->id,
                'sasaran_id' => $terbit->sasaran_id === null ? null : (string) $terbit->sasaran_id,
            ], fn ($nilai) => $nilai !== null),
        );

        return $terbit;
    }
}
