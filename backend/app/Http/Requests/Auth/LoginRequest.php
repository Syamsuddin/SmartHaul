<?php

namespace App\Http\Requests\Auth;

use Illuminate\Foundation\Http\FormRequest;

/** Bentuk permintaan mengikuti schema LoginRequest pada ../kontrak/openapi.yaml. */
class LoginRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'login' => ['required', 'string', 'max:150'],
            'password' => ['required', 'string'],
            'perangkat' => ['required', 'string', 'max:80'],
            // Captcha wajib untuk dasbor web (header X-Client: web) — docs/21.
            'captcha' => ['nullable', 'string', 'required_if:client_web,true'],
        ];
    }

    protected function prepareForValidation(): void
    {
        $this->merge(['client_web' => $this->header('X-Client') === 'web']);
    }
}
