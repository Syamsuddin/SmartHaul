<?php

namespace App\Http\Requests\Struktur;

use Illuminate\Foundation\Http\FormRequest;

/** Schema PoskoInput pada ../kontrak/openapi.yaml. */
class SimpanPoskoRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $baru = $this->route('posko') === null;

        return [
            'zona_koordinasi_id' => [$baru ? 'required' : 'sometimes', 'uuid', 'exists:zona_koordinasi,id'],
            'nomor' => ['nullable', 'integer', 'min:1'],
            'nama' => [$baru ? 'required' : 'sometimes', 'string', 'max:255'],
            'geom' => [$baru ? 'required' : 'sometimes', 'array'],
            'geom.type' => ['required_with:geom', 'in:Point'],
            'geom.coordinates' => ['required_with:geom', 'array', 'size:2'],
            'geom.coordinates.0' => ['required_with:geom', 'numeric', 'between:113,117'],
            'geom.coordinates.1' => ['required_with:geom', 'numeric', 'between:-5,-1'],
            'frekuensi_radio' => ['nullable', 'string', 'max:50'],
            'aktif' => ['sometimes', 'boolean'],
        ];
    }
}
