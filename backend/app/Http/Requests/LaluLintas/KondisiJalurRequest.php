<?php

namespace App\Http\Requests\LaluLintas;

use Illuminate\Foundation\Http\FormRequest;

/** Schema KondisiJalurInput pada ../kontrak/openapi.yaml. */
class KondisiJalurRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'status' => ['required', 'in:lancar,padat,macet,ditutup'],
            'catatan' => ['nullable', 'string', 'max:500'],
            'client_uuid' => ['required', 'uuid'],
            'waktu' => ['required', 'date'],
        ];
    }
}
