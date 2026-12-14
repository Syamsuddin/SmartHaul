<?php

namespace App\Http\Resources;

use App\Models\Laporan;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * Schema Laporan pada ../kontrak/openapi.yaml.
 *
 * `pelapor_hp` dan `data_anak` dihilangkan untuk peran yang tak berhak (docs/21).
 * Pemeriksaan di sini memakai policy karena hak atas data_anak bergantung pada
 * baris (relawan yang ditugaskan), bukan hanya pada peran.
 *
 * @mixin Laporan
 */
class LaporanResource extends JsonResource
{
    /**
     * Hak peran dihitung SEKALI per permintaan; hanya kasus yang benar-benar
     * bergantung pada baris (relawan yang ditugaskan) yang diperiksa per laporan.
     * Memanggil policy per baris menambah satu kueri exists untuk tiap laporan —
     * satu halaman 100 laporan berarti 100 kueri tambahan.
     */
    private function bolehSensitif(Request $request): bool
    {
        $pengguna = $request->user();

        if ($pengguna === null || $pengguna->peran === 'petugas') {
            return false;
        }

        if ($pengguna->peran === 'relawan') {
            return $pengguna->relawan_id !== null && $this->relawan_id === $pengguna->relawan_id;
        }

        if ($pengguna->adalahAdmin()) {
            return true;
        }

        // Daftar sudah disaring scopeDalamLingkup dan endpoint satu baris sudah lewat
        // authorize('view'), jadi baris yang sampai ke sini memang dalam lingkupnya.
        return $pengguna->peran === 'koordinator'
            && ($pengguna->lingkupZonaId() !== null || $pengguna->lingkupOrganisasiId() !== null);
    }

    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        $sensitif = $this->bolehSensitif($request);

        return array_merge([
            'id' => $this->id,
            'haul_id' => $this->haul_id,
            'jenis' => $this->jenis,
            'prioritas' => $this->prioritas,
            'status' => $this->status,
            'lokasi_teks' => $this->lokasi_teks,
            'geom' => $this->geometri('geom'),
            'posko_id' => $this->posko_id,
            'deskripsi' => $this->deskripsi,
            'sumber' => $this->sumber,
            'pelapor_nama' => $this->pelapor_nama,
            'relawan_id' => $this->relawan_id,
            'pesan_wa_id' => $this->pesan_wa_id,
            'dibuat_at' => $this->dibuat_at?->setTimezone(config('app.timezone'))->toIso8601String(),
            'ditugaskan_at' => $this->ditugaskan_at?->setTimezone(config('app.timezone'))->toIso8601String(),
            'selesai_at' => $this->selesai_at?->setTimezone(config('app.timezone'))->toIso8601String(),
            'catatan' => $this->catatan,
        ], $sensitif ? [
            'pelapor_hp' => $this->pelapor_hp,
            'data_anak' => $this->data_anak,
        ] : []);
    }
}
