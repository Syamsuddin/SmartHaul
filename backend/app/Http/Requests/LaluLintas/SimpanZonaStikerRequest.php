<?php

namespace App\Http\Requests\LaluLintas;

use Illuminate\Foundation\Http\FormRequest;

/** Schema ZonaStikerInput pada ../kontrak/openapi.yaml. */
class SimpanZonaStikerRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $baru = $this->route('zona_stiker') === null;

        return [
            'haul_id' => [$baru ? 'required' : 'sometimes', 'uuid', 'exists:haul,id'],
            'warna' => [$baru ? 'required' : 'sometimes', 'in:biru,merah,kuning,hijau,putih,lainnya'],
            'nama' => [$baru ? 'required' : 'sometimes', 'string', 'max:255'],
            'cakupan_asal' => ['nullable', 'array'],
            'cakupan_asal.*' => ['string', 'max:120'],
            // Warna stiker berubah antar haul dan antar sumber; dasar resminya wajib dicatat (docs/04).
            'dasar_resmi' => ['nullable', 'string', 'max:255'],
        ];
    }
}
