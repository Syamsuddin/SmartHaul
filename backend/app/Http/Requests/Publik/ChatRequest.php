<?php

namespace App\Http\Requests\Publik;

use Illuminate\Foundation\Http\FormRequest;

/**
 * Badan POST /publik/chat pada ../kontrak/openapi.yaml.
 *
 * Batas 500 karakter bukan sekadar kerapian: endpoint ini tanpa token, dan
 * panjang pesan adalah biaya token yang dibayar penyelenggara.
 */
class ChatRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'pesan' => ['required', 'string', 'max:500'],
            'sesi' => ['nullable', 'string', 'max:64'],
        ];
    }
}
