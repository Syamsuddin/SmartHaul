<?php

namespace App\Actions\Struktur;

use App\Exceptions\GalatDomain;
use App\Models\LogAudit;
use App\Models\Pengguna;
use Illuminate\Validation\ValidationException;

/**
 * Buat akun & peran (docs/05 § matriks pengguna). Admin membuat semua peran;
 * koordinator hanya petugas & relawan, dan akun itu wajib membawa lingkup
 * pembuatnya supaya tetap terlihat dan terkelola olehnya (keputusan 2026-12-22).
 */
class BuatPengguna
{
    /** @param array<string, mixed> $data */
    public function __invoke(array $data, Pengguna $aktor, ?string $ip = null): Pengguna
    {
        $peran = $data['peran'];

        if (! $aktor->adalahAdmin()) {
            $this->pastikanLingkupKoordinator($aktor, $peran, $data);
        }

        $this->pastikanBentukAkun($peran, $data);

        $pengguna = Pengguna::create([...$data, 'aktif' => (bool) ($data['aktif'] ?? true)]);

        LogAudit::catat(
            aksi: 'buat_pengguna',
            entitas: 'pengguna',
            entitasId: $pengguna->id,
            perubahan: $this->untukAudit($data),
            penggunaId: $aktor->id,
            ip: $ip,
        );

        return $pengguna;
    }

    /** @param array<string, mixed> $data */
    private function pastikanLingkupKoordinator(Pengguna $aktor, string $peran, array $data): void
    {
        if (! in_array($peran, ['petugas', 'relawan'], true)) {
            throw GalatDomain::diLuarLingkup('admin untuk membuat akun '.$peran);
        }

        $zona = $aktor->lingkupZonaId();
        $org = $aktor->lingkupOrganisasiId();

        $sesuai = $zona !== null
            ? ($data['zona_koordinasi_id'] ?? null) === $zona && empty($data['organisasi_id'])
            : ($org !== null && ($data['organisasi_id'] ?? null) === $org && empty($data['zona_koordinasi_id']));

        if (! $sesuai) {
            throw GalatDomain::diLuarLingkup('akun baru dalam lingkup Anda');
        }
    }

    /** @param array<string, mixed> $data */
    private function pastikanBentukAkun(string $peran, array $data): void
    {
        if ($peran === 'koordinator') {
            $adaOrg = ! empty($data['organisasi_id']);
            $adaZona = ! empty($data['zona_koordinasi_id']);
            if ($adaOrg === $adaZona) {
                throw ValidationException::withMessages([
                    'zona_koordinasi_id' => 'Koordinator wajib punya tepat satu lingkup: zona koordinasi atau organisasi.',
                ]);
            }
        }

        if ($peran === 'petugas' && ($data['modul'] ?? []) === []) {
            throw ValidationException::withMessages([
                'modul' => 'Petugas wajib punya minimal satu modul.',
            ]);
        }
    }

    /**
     * HP dan kata sandi tidak pernah masuk jejak audit (docs/20 butir 10).
     *
     * @param  array<string, mixed>  $data
     * @return array<string, mixed>
     */
    private function untukAudit(array $data): array
    {
        return array_diff_key($data, array_flip(['password', 'hp']));
    }
}
