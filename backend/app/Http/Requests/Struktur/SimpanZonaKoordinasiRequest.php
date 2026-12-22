<?php

namespace App\Http\Requests\Struktur;

use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

/** Schema ZonaKoordinasiInput pada ../kontrak/openapi.yaml. */
class SimpanZonaKoordinasiRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $zona = $this->route('zona_koordinasi');
        $baru = $zona === null;
        $haulId = $this->input('haul_id', $zona?->haul_id);

        return [
            'haul_id' => [$baru ? 'required' : 'sometimes', 'uuid', 'exists:haul,id'],
            'nomor' => [
                $baru ? 'required' : 'sometimes', 'integer', 'min:1',
                Rule::unique('zona_koordinasi', 'nomor')->where(fn ($q) => $q->where('haul_id', $haulId))->ignore($zona),
            ],
            'nama' => [$baru ? 'required' : 'sometimes', 'string', 'max:255'],
            'frekuensi_radio' => ['nullable', 'string', 'max:50'],
            'area' => ['nullable', 'string'],
            'keterangan' => ['nullable', 'string'],
        ];
    }
}
