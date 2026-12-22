<?php

namespace App\Http\Requests\Struktur;

use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

/** Schema HaulInput pada ../kontrak/openapi.yaml. */
class SimpanHaulRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $haul = $this->route('haul');
        $baru = $haul === null;

        return [
            'ke' => [$baru ? 'required' : 'sometimes', 'integer', 'min:1', Rule::unique('haul', 'ke')->ignore($haul)],
            'nama' => [$baru ? 'required' : 'sometimes', 'string', 'max:255'],
            'tanggal_puncak' => ['nullable', 'date'],
            'status' => ['sometimes', 'in:persiapan,aktif,selesai'],
            'fase_aktif' => ['sometimes', 'in:kedatangan,kepulangan'],
        ];
    }
}
