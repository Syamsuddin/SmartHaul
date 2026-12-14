<?php

namespace App\Http\Requests\LaluLintas;

use Illuminate\Foundation\Http\FormRequest;

/** Body PUT /rute/{id}/jalur pada ../kontrak/openapi.yaml. */
class SusunJalurRuteRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'jalur' => ['required', 'array', 'max:60'],
            'jalur.*.jalur_id' => ['required', 'uuid', 'exists:jalur,id'],
            'jalur.*.arah' => ['required', 'in:searah,berlawanan'],
        ];
    }
}
