<?php

namespace App\Http\Requests\Layanan;

use Illuminate\Contracts\Validation\Validator;
use Illuminate\Foundation\Http\FormRequest;

/** Schema KunjunganInput pada ../kontrak/openapi.yaml. */
class KunjunganRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'jam' => ['required', 'date'],
            'jumlah' => ['required', 'integer', 'between:0,5000'],
            // Kategori keluhan bersifat umum (mis. "dehidrasi"); bukan diagnosis perorangan (docs/21).
            'kategori_keluhan' => ['nullable', 'string', 'max:100'],
            'dirujuk' => ['nullable', 'integer', 'min:0'],
            'client_uuid' => ['required', 'uuid'],
        ];
    }

    public function withValidator(Validator $validator): void
    {
        $validator->after(function (Validator $v) {
            if ((int) $this->input('dirujuk') > (int) $this->input('jumlah')) {
                $v->errors()->add('dirujuk', 'Jumlah dirujuk tidak boleh melebihi jumlah kunjungan.');
            }
        });
    }
}
