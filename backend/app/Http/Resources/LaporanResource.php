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
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        $pengguna = $request->user();
        $sensitif = $pengguna !== null && $pengguna->can('lihatDataSensitif', $this->resource);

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
