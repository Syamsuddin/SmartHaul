<?php

namespace App\Http\Requests\Layanan;

use Illuminate\Foundation\Http\FormRequest;

/** Schema PoskoKesehatanInput pada ../kontrak/openapi.yaml. */
class SimpanPoskoKesehatanRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $baru = $this->route('posko_kesehatan') === null;

        return [
            'haul_id' => ['nullable', 'uuid', 'exists:haul,id'],
            'organisasi_id' => ['nullable', 'uuid', 'exists:organisasi,id'],
            'nama' => [$baru ? 'required' : 'sometimes', 'string', 'max:255'],
            'geom' => [$baru ? 'required' : 'sometimes', 'array'],
            'geom.type' => ['required_with:geom', 'in:Point'],
            'geom.coordinates' => ['required_with:geom', 'array', 'size:2'],
            'geom.coordinates.0' => ['required_with:geom', 'numeric', 'between:113,117'],
            'geom.coordinates.1' => ['required_with:geom', 'numeric', 'between:-5,-1'],
            'nakes' => ['nullable', 'integer', 'between:0,500'],
            'ambulans' => ['nullable', 'integer', 'between:0,100'],
            'id_tim_induk' => ['nullable', 'string', 'max:50'],
            'aktif' => ['nullable', 'boolean'],
        ];
    }
}
