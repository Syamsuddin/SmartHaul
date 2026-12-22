<?php

namespace App\Http\Requests\Struktur;

use Illuminate\Foundation\Http\FormRequest;

/** Schema OrganisasiInput pada ../kontrak/openapi.yaml. */
class SimpanOrganisasiRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $baru = $this->route('organisasi') === null;

        return [
            'nama' => [$baru ? 'required' : 'sometimes', 'string', 'max:255'],
            'jenis' => [$baru ? 'required' : 'sometimes', 'in:mitra,kontingen'],
            'kontak_hp' => ['nullable', 'string', 'max:30'],
            'aktif' => ['sometimes', 'boolean'],
        ];
    }
}
