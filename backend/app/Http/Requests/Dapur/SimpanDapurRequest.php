<?php

namespace App\Http\Requests\Dapur;

use Illuminate\Foundation\Http\FormRequest;

/** Schema DapurInput pada ../kontrak/openapi.yaml. */
class SimpanDapurRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $baru = $this->route('dapur') === null;

        return [
            'haul_id' => ['nullable', 'uuid', 'exists:haul,id'],
            'organisasi_id' => ['nullable', 'uuid', 'exists:organisasi,id'],
            'nama' => [$baru ? 'required' : 'sometimes', 'string', 'max:255'],
            'geom' => ['nullable', 'array'],
            'geom.type' => ['required_with:geom', 'in:Point'],
            'geom.coordinates' => ['required_with:geom', 'array', 'size:2'],
            'geom.coordinates.0' => ['required_with:geom', 'numeric', 'between:113,117'],
            'geom.coordinates.1' => ['required_with:geom', 'numeric', 'between:-5,-1'],
            'kapasitas_porsi' => [$baru ? 'required' : 'sometimes', 'integer', 'between:1,200000'],
            'jam_buka' => ['nullable', 'string', 'max:50'],
            'aktif' => ['nullable', 'boolean'],
        ];
    }
}
