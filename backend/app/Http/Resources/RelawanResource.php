<?php

namespace App\Http\Resources;

use App\Models\Relawan;
use App\Support\Nik;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * Schema Relawan pada ../kontrak/openapi.yaml.
 *
 * Field pribadi DIHILANGKAN (bukan null) untuk peran selain admin/koordinator —
 * null masih memberi tahu bahwa fieldnya ada (docs/21, docs/23 F-01).
 *
 * Kelayakan ditentukan dari peran saja, bukan policy per baris: daftar sudah
 * disaring scopeDalamLingkup dan endpoint satu baris sudah lewat authorize('view'),
 * jadi memanggil policy di sini hanya menambah satu kueri per baris.
 *
 * @mixin Relawan
 */
class RelawanResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        $pengguna = $request->user();
        $bolehPribadi = $pengguna !== null && in_array($pengguna->peran, ['admin', 'koordinator'], true);

        return array_merge([
            'id' => $this->id,
            'nama_lengkap' => $this->nama_lengkap,
            'nik_tersamar' => Nik::samarkan($this->nik),
            'hp' => $this->hp,
            'pekerjaan' => $this->pekerjaan,
            'tempat_lahir' => $this->tempat_lahir,
            'kecamatan_id' => $this->ref_kecamatan_id,
            'desa_id' => $this->ref_desa_kelurahan_id,
            'divisi' => $this->divisi,
            'keahlian' => array_values($this->keahlian ?? []),
            'organisasi_id' => $this->organisasi_id,
            'pengguna_id' => $this->pengguna_id,
            'ada_pas_foto' => $this->pas_foto_path !== null,
            'ada_foto_ktp' => $this->foto_ktp_path !== null,
            'status_keanggotaan' => $this->status_keanggotaan,
            'penugasan_aktif' => $this->whenLoaded(
                'penugasanAktif',
                fn () => $this->penugasanAktif ? new PenugasanResource($this->penugasanAktif) : null,
            ),
        ], $this->enumOpsional(), $bolehPribadi ? [
            'nik' => $this->nik,
            'alamat' => $this->alamat,
            'tanggal_lahir' => $this->tanggal_lahir?->toDateString(),
        ] : [], $bolehPribadi ? $this->enumOpsional('golongan_darah') : []);
    }

    /**
     * jenis_kelamin dan golongan_darah DIHILANGKAN saat belum diisi, bukan dikirim
     * null: pada schema Relawan keduanya `enum` + `nullable: true`, dan di OpenAPI
     * 3.0 nullable hanya melonggarkan `type` — null tetap gagal menembus daftar enum.
     * Keduanya tidak wajib, jadi menghilangkannya sah dan tidak kehilangan makna.
     *
     * @return array<string, string>
     */
    private function enumOpsional(string ...$kolom): array
    {
        $kolom = $kolom === [] ? ['jenis_kelamin'] : $kolom;
        $hasil = [];

        foreach ($kolom as $satu) {
            $nilai = $this->{$satu};
            if (is_string($nilai) && $nilai !== '') {
                $hasil[$satu] = $nilai;
            }
        }

        return $hasil;
    }
}
