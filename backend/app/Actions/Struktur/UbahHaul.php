<?php

namespace App\Actions\Struktur;

use App\Exceptions\GalatDomain;
use App\Models\Haul;
use App\Models\LogAudit;
use App\Models\Pengguna;
use Illuminate\Database\UniqueConstraintViolationException;
use Illuminate\Support\Facades\DB;

/**
 * Buat atau ubah periode haul (docs/06 § P-10). Tepat satu haul berstatus aktif;
 * mengaktifkan yang kedua ditolak 409, bukan menimpa yang sedang berjalan.
 * Indeks partial unique tetap menjadi penjaga terakhir bila dua permintaan
 * aktif bersamaan — pelanggarannya diterjemahkan ke 409, bukan 500 (docs/16).
 */
class UbahHaul
{
    /** @param array<string, mixed> $data */
    public function __invoke(?Haul $haul, array $data, Pengguna $pengguna, ?string $ip = null): Haul
    {
        $baru = $haul === null;
        $haul ??= new Haul;

        $atribut = array_intersect_key($data, array_flip(['ke', 'nama', 'tanggal_puncak', 'status', 'fase_aktif']));
        $statusHasil = $atribut['status'] ?? $haul->status ?? 'persiapan';
        $atribut['status'] = $statusHasil;

        if ($statusHasil === 'aktif') {
            $this->pastikanBelumAdaYangAktif($haul);
        }

        if (array_key_exists('fase_aktif', $atribut) && $statusHasil !== 'aktif') {
            throw GalatDomain::statusTidakSesuai(
                'Fase hanya dapat ditetapkan pada haul berstatus aktif.',
                ['status_sekarang' => $statusHasil],
            );
        }

        // Fase adalah keadaan operasional, bukan riwayat: haul yang tidak aktif
        // tidak boleh membawa fase lama ke aktivasi berikutnya.
        if ($statusHasil !== 'aktif') {
            $atribut['fase_aktif'] = null;
        }

        try {
            DB::transaction(function () use ($haul, $atribut): void {
                $haul->fill($atribut)->save();
            });
        } catch (UniqueConstraintViolationException $e) {
            $this->pastikanBelumAdaYangAktif($haul);

            throw $e;
        }

        LogAudit::catat(
            aksi: $baru ? 'buat_haul' : 'ubah_haul',
            entitas: 'haul',
            entitasId: $haul->id,
            perubahan: $atribut,
            penggunaId: $pengguna->id,
            ip: $ip,
        );

        return $haul;
    }

    private function pastikanBelumAdaYangAktif(Haul $haul): void
    {
        $aktif = Haul::where('status', 'aktif')
            ->when($haul->exists, fn ($q) => $q->whereKeyNot($haul->getKey()))
            ->first();

        if ($aktif !== null) {
            throw GalatDomain::statusTidakSesuai(
                'Haul ke-'.$aktif->ke.' masih aktif; selesaikan dulu sebelum mengaktifkan haul ini.',
                ['status_sekarang' => $aktif->status, 'haul_aktif_id' => $aktif->id],
            );
        }
    }
}
