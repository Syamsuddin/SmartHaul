<?php

namespace App\Http\Requests\Layanan;

use Illuminate\Foundation\Http\FormRequest;

/** Schema PenginapanInput pada ../kontrak/openapi.yaml. */
class SimpanPenginapanRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $baru = $this->route('penginapan') === null;

        return [
            'haul_id' => ['nullable', 'uuid', 'exists:haul,id'],
            'zona_koordinasi_id' => ['nullable', 'uuid', 'exists:zona_koordinasi,id'],
            'nama' => [$baru ? 'required' : 'sometimes', 'string', 'max:255'],
            'geom' => [$baru ? 'required' : 'sometimes', 'array'],
            'geom.type' => ['required_with:geom', 'in:Point'],
            'geom.coordinates' => ['required_with:geom', 'array', 'size:2'],
            'geom.coordinates.0' => ['required_with:geom', 'numeric', 'between:113,117'],
            'geom.coordinates.1' => ['required_with:geom', 'numeric', 'between:-5,-1'],
            'kapasitas' => ['nullable', 'integer', 'between:0,10000'],
            'kategori' => ['nullable', 'string', 'max:100'],
            'kontak' => ['nullable', 'string', 'max:50'],
            'status' => ['nullable', 'in:tersedia,penuh,tutup'],
            'aktif' => ['nullable', 'boolean'],
        ];
    }
}
