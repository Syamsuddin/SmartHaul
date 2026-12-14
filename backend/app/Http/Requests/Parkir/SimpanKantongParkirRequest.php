<?php

namespace App\Http\Requests\Parkir;

use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

/** Schema KantongParkirInput pada ../kontrak/openapi.yaml. */
class SimpanKantongParkirRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $wajib = $this->isMethod('POST') ? 'required' : 'sometimes';

        return [
            'haul_id' => [$wajib, 'uuid', 'exists:haul,id'],
            'kode' => [$wajib, 'string', 'max:20'],
            'nama' => [$wajib, 'string', 'max:255'],
            'zona_stiker_id' => [$wajib, 'uuid', 'exists:zona_stiker,id'],
            'persimpangan_akses_id' => ['nullable', 'uuid', 'exists:persimpangan,id'],
            'titik' => [$wajib, 'array'],
            'titik.type' => [$wajib, Rule::in(['Point'])],
            'titik.coordinates' => [$wajib, 'array', 'size:2'],
            // GeoJSON [lng, lat]; bbox Kalimantan Selatan (docs/21 validasi input).
            'titik.coordinates.0' => [$wajib, 'numeric', 'between:113,117'],
            'titik.coordinates.1' => [$wajib, 'numeric', 'between:-5,-1'],
            'jarak_km' => ['nullable', 'numeric', 'between:0,999'],
            'shuttle' => ['boolean'],
            'id_tim_induk' => ['nullable', 'string', 'max:50'],
            'kapasitas' => [$wajib, 'array'],
            'kapasitas.bus' => ['nullable', 'integer', 'min:0'],
            'kapasitas.r4' => ['nullable', 'integer', 'min:0'],
            'kapasitas.r2' => ['nullable', 'integer', 'min:0'],
            'aktif' => ['boolean'],
        ];
    }
}
