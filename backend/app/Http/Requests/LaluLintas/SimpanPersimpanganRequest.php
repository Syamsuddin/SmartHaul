<?php

namespace App\Http\Requests\LaluLintas;

use Illuminate\Foundation\Http\FormRequest;

/** Schema PersimpanganInput pada ../kontrak/openapi.yaml. */
class SimpanPersimpanganRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $baru = $this->route('persimpangan') === null;

        return [
            'kode' => [$baru ? 'required' : 'sometimes', 'string', 'max:20'],
            'nama' => [$baru ? 'required' : 'sometimes', 'string', 'max:255'],
            'geom' => [$baru ? 'required' : 'sometimes', 'array'],
            'geom.type' => ['required_with:geom', 'in:Point'],
            'geom.coordinates' => ['required_with:geom', 'array', 'size:2'],
            // Kotak kasar Kalimantan Selatan; menahan koordinat tertukar lat/lng (docs/16).
            'geom.coordinates.0' => ['required_with:geom', 'numeric', 'between:113,117'],
            'geom.coordinates.1' => ['required_with:geom', 'numeric', 'between:-5,-1'],
            'gerbang_wilayah' => ['nullable', 'boolean'],
            'aktif' => ['nullable', 'boolean'],
        ];
    }
}
