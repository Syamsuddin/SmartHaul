<?php

namespace App\Http\Requests\Dapur;

use Illuminate\Contracts\Validation\Validator;
use Illuminate\Foundation\Http\FormRequest;

/** Schema ProduksiDapurInput pada ../kontrak/openapi.yaml. */
class ProduksiDapurRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'porsi_masak' => ['nullable', 'integer', 'between:0,200000'],
            'porsi_salur' => ['nullable', 'integer', 'between:0,200000'],
            'client_uuid' => ['required', 'uuid'],
            'waktu' => ['required', 'date'],
        ];
    }

    /** Kejadian kosong tidak membawa informasi apa pun; ditolak agar riwayat tetap bermakna. */
    public function withValidator(Validator $validator): void
    {
        $validator->after(function (Validator $v) {
            if ((int) $this->input('porsi_masak') === 0 && (int) $this->input('porsi_salur') === 0) {
                $v->errors()->add('porsi_masak', 'Isi porsi_masak atau porsi_salur dengan angka lebih dari nol.');
            }
        });
    }
}
