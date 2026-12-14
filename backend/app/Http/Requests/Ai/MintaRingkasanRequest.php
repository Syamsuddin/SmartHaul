<?php

namespace App\Http\Requests\Ai;

use Illuminate\Foundation\Http\FormRequest;

/** Badan POST /ai/ringkasan pada ../kontrak/openapi.yaml. */
class MintaRingkasanRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'lingkup' => ['nullable', 'in:semua,zona_koordinasi,organisasi'],
            'lingkup_id' => ['nullable', 'uuid', 'required_unless:lingkup,semua'],
        ];
    }
}
