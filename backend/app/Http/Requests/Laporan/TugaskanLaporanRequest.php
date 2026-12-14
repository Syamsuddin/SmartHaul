<?php

namespace App\Http\Requests\Laporan;

use Illuminate\Foundation\Http\FormRequest;

/** Body /laporan/{id}/tugaskan pada ../kontrak/openapi.yaml. */
class TugaskanLaporanRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'relawan_id' => ['required', 'uuid', 'exists:relawan,id'],
            'catatan' => ['nullable', 'string', 'max:2000'],
        ];
    }
}
