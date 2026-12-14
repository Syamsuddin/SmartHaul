<?php

namespace App\Http\Requests\Layanan;

use Illuminate\Foundation\Http\FormRequest;

/** Schema FasilitasKebersihanInput pada ../kontrak/openapi.yaml. */
class SimpanFasilitasRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $baru = $this->route('fasilitas_kebersihan') === null;

        return [
            'haul_id' => ['nullable', 'uuid', 'exists:haul,id'],
            'jenis' => [$baru ? 'required' : 'sometimes', 'in:toilet,air_wudhu,tps'],
            'nama' => [$baru ? 'required' : 'sometimes', 'string', 'max:255'],
            'geom' => [$baru ? 'required' : 'sometimes', 'array'],
            'geom.type' => ['required_with:geom', 'in:Point'],
            'geom.coordinates' => ['required_with:geom', 'array', 'size:2'],
            'geom.coordinates.0' => ['required_with:geom', 'numeric', 'between:113,117'],
            'geom.coordinates.1' => ['required_with:geom', 'numeric', 'between:-5,-1'],
            'kondisi' => ['nullable', 'in:baik,perlu_perhatian,rusak,penuh'],
            'catatan' => ['nullable', 'string', 'max:500'],
            'client_uuid' => ['nullable', 'uuid'],
            'waktu' => ['nullable', 'date'],
            'aktif' => ['nullable', 'boolean'],
        ];
    }
}
