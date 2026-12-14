<?php

namespace App\Http\Requests\Relawan;

use Illuminate\Foundation\Http\FormRequest;

/** Body /relawan/{id}/verifikasi pada ../kontrak/openapi.yaml. */
class VerifikasiRelawanRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'keputusan' => ['required', 'in:aktif,ditolak'],
            'catatan' => ['nullable', 'string', 'max:500'],
        ];
    }
}
