<?php

namespace App\Http\Requests\Laporan;

use Illuminate\Foundation\Http\FormRequest;

/** Schema LaporanInput pada ../kontrak/openapi.yaml. */
class BuatLaporanRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'haul_id' => ['nullable', 'uuid', 'exists:haul,id'],
            'jenis' => ['required', 'in:anak_hilang,barang_hilang,medis,insiden,kemacetan,lainnya'],
            'prioritas' => ['nullable', 'in:darurat,tinggi,normal,rendah'],
            'lokasi_teks' => ['nullable', 'string', 'max:255'],
            'geom' => ['nullable', 'array'],
            'geom.type' => ['required_with:geom', 'in:Point'],
            'geom.coordinates' => ['required_with:geom', 'array', 'size:2'],
            'geom.coordinates.0' => ['required_with:geom', 'numeric', 'between:113,117'],
            'geom.coordinates.1' => ['required_with:geom', 'numeric', 'between:-5,-1'],
            'posko_id' => ['nullable', 'uuid', 'exists:posko,id'],
            'deskripsi' => ['required', 'string', 'max:2000'],
            'sumber' => ['nullable', 'in:aplikasi,wa,telepon,langsung'],
            'pelapor_nama' => ['nullable', 'string', 'max:150'],
            'pelapor_hp' => ['nullable', 'string', 'max:30'],
            'data_anak' => ['nullable', 'array'],
            'data_anak.nama' => ['nullable', 'string', 'max:150'],
            'data_anak.usia' => ['nullable', 'integer', 'between:0,17'],
            'data_anak.ciri' => ['nullable', 'string', 'max:500'],
            'data_anak.foto_base64' => ['nullable', 'string', 'max:2800000'],
            'client_uuid' => ['required', 'uuid'],
            'waktu' => ['required', 'date'],
        ];
    }
}
