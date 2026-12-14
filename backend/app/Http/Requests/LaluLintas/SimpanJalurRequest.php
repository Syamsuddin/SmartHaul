<?php

namespace App\Http\Requests\LaluLintas;

use Illuminate\Contracts\Validation\Validator;
use Illuminate\Foundation\Http\FormRequest;

/** Schema JalurInput pada ../kontrak/openapi.yaml. */
class SimpanJalurRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $baru = $this->route('jalur') === null;

        return [
            'kode' => [$baru ? 'required' : 'sometimes', 'string', 'max:20'],
            'nama' => [$baru ? 'required' : 'sometimes', 'string', 'max:255'],
            'p_awal_id' => [$baru ? 'required' : 'sometimes', 'uuid', 'exists:persimpangan,id'],
            'p_akhir_id' => [$baru ? 'required' : 'sometimes', 'uuid', 'exists:persimpangan,id'],
            'geom' => [$baru ? 'required' : 'sometimes', 'array'],
            'geom.type' => ['required_with:geom', 'in:LineString'],
            'geom.coordinates' => ['required_with:geom', 'array', 'min:2'],
            'geom.coordinates.*' => ['array', 'size:2'],
            'geom.coordinates.*.0' => ['numeric', 'between:113,117'],
            'geom.coordinates.*.1' => ['numeric', 'between:-5,-1'],
            'panjang_m' => ['nullable', 'integer', 'min:1'],
            'lajur' => ['nullable', 'integer', 'between:1,8'],
            'aktif' => ['nullable', 'boolean'],
        ];
    }

    /** Constraint basis data menolak ruas yang kedua ujungnya sama (docs/07). */
    public function withValidator(Validator $validator): void
    {
        $validator->after(function (Validator $v) {
            $awal = $this->input('p_awal_id');
            if ($awal !== null && $awal === $this->input('p_akhir_id')) {
                $v->errors()->add('p_akhir_id', 'Ujung jalur tidak boleh sama dengan pangkalnya.');
            }
        });
    }
}
