<?php

namespace App\Http\Requests\Relawan;

use Illuminate\Foundation\Http\FormRequest;

/** Body multipart /relawan/impor pada ../kontrak/openapi.yaml. */
class ImporRelawanRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'berkas' => ['required', 'file', 'mimetypes:text/plain,text/csv,application/csv', 'max:4096'],
            'haul_id' => ['nullable', 'uuid', 'exists:haul,id'],
        ];
    }
}
