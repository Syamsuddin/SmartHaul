<?php

namespace App\Http\Requests\Struktur;

use Illuminate\Foundation\Http\FormRequest;

/** Schema SubposkoInput pada ../kontrak/openapi.yaml. */
class SimpanSubposkoRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $baru = $this->route('subposko') === null;

        return [
            'posko_id' => [$baru ? 'required' : 'sometimes', 'uuid', 'exists:posko,id'],
            'nomor' => ['nullable', 'integer', 'min:1'],
            'nama' => [$baru ? 'required' : 'sometimes', 'string', 'max:255'],
            'lokasi' => ['nullable', 'string', 'max:255'],
            'geom' => ['nullable', 'array'],
            'geom.type' => ['required_with:geom', 'in:Point'],
            'geom.coordinates' => ['required_with:geom', 'array', 'size:2'],
            'geom.coordinates.0' => ['required_with:geom', 'numeric', 'between:113,117'],
            'geom.coordinates.1' => ['required_with:geom', 'numeric', 'between:-5,-1'],
            'frekuensi_radio' => ['nullable', 'string', 'max:50'],
            'lingkup' => ['nullable', 'string', 'max:100'],
            'luar_daerah' => ['sometimes', 'boolean'],
            'is_posko_terluar' => ['sometimes', 'boolean'],
            'boleh_perempuan' => ['sometimes', 'boolean'],
            'kecamatan_id' => ['nullable', 'uuid', 'exists:ref_kecamatan,id'],
            'desa_id' => ['nullable', 'uuid', 'exists:ref_desa_kelurahan,id'],
            'keterangan' => ['nullable', 'string'],
            'aktif' => ['sometimes', 'boolean'],
        ];
    }
}
