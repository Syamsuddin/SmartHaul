<?php

namespace App\Actions\Struktur;

use App\Exceptions\GalatDomain;
use App\Models\LogAudit;
use App\Models\Pengguna;
use Illuminate\Validation\ValidationException;

/**
 * Ubah peran / modul / aktif (docs/05). Koordinator hanya menyentuh akun
 * petugas & relawan dalam lingkupnya dan tidak boleh menaikkan peran;
 * admin mengubah semuanya. Menonaktifkan akun mencabut tokennya seketika
 * (docs/21) — validitas token Sanctum juga memeriksa `aktif`, ini pencabutan eksplisit.
 */
class UbahPengguna
{
    /** @param array<string, mixed> $data */
    public function __invoke(Pengguna $target, array $data, Pengguna $aktor, ?string $ip = null): Pengguna
    {
        if (! $aktor->adalahAdmin()) {
            $this->pastikanLingkupKoordinator($aktor, $target, $data);
        }

        $hasil = [...$target->only(['peran', 'modul', 'organisasi_id', 'zona_koordinasi_id']), ...$data];
        $this->pastikanBentukAkun($hasil);

        $target->update($data);

        if (array_key_exists('aktif', $data) && ! $data['aktif']) {
            $target->tokens()->delete();
        }

        LogAudit::catat(
            aksi: 'ubah_pengguna',
            entitas: 'pengguna',
            entitasId: $target->id,
            perubahan: array_diff_key($data, array_flip(['password', 'hp'])),
            penggunaId: $aktor->id,
            ip: $ip,
        );

        return $target;
    }

    /** @param array<string, mixed> $data */
    private function pastikanLingkupKoordinator(Pengguna $aktor, Pengguna $target, array $data): void
    {
        $zona = $aktor->lingkupZonaId();
        $org = $aktor->lingkupOrganisasiId();

        $dalamLingkup = $zona !== null
            ? $target->zona_koordinasi_id === $zona
            : ($org !== null && $target->organisasi_id === $org);

        if (! $dalamLingkup || ! in_array($target->peran, ['petugas', 'relawan'], true)) {
            throw GalatDomain::diLuarLingkup('akun petugas/relawan dalam lingkup Anda');
        }

        if (isset($data['peran']) && ! in_array($data['peran'], ['petugas', 'relawan'], true)) {
            throw GalatDomain::diLuarLingkup('admin untuk menaikkan peran');
        }

        // Akun tidak boleh dipindah keluar dari lingkup pembuatnya.
        if (array_key_exists('zona_koordinasi_id', $data) && $data['zona_koordinasi_id'] !== $target->zona_koordinasi_id) {
            throw GalatDomain::diLuarLingkup('memindahkan akun ke zona lain');
        }
        if (array_key_exists('organisasi_id', $data) && $data['organisasi_id'] !== $target->organisasi_id) {
            throw GalatDomain::diLuarLingkup('memindahkan akun ke organisasi lain');
        }
    }

    /**
     * Keadaan SETELAH patch wajib tetap memenuhi CHECK basis data (docs/07):
     * koordinator tepat satu lingkup, petugas minimal satu modul. Tanpa ini
     * pelanggaran CHECK keluar sebagai 500, bukan 422 (docs/16).
     *
     * @param  array<string, mixed>  $hasil
     */
    private function pastikanBentukAkun(array $hasil): void
    {
        if ($hasil['peran'] === 'koordinator') {
            $adaOrg = ! empty($hasil['organisasi_id']);
            $adaZona = ! empty($hasil['zona_koordinasi_id']);
            if ($adaOrg === $adaZona) {
                throw ValidationException::withMessages([
                    'zona_koordinasi_id' => 'Koordinator wajib punya tepat satu lingkup: zona koordinasi atau organisasi.',
                ]);
            }
        }

        if ($hasil['peran'] === 'petugas' && ($hasil['modul'] ?? []) === []) {
            throw ValidationException::withMessages([
                'modul' => 'Petugas wajib punya minimal satu modul.',
            ]);
        }
    }
}
