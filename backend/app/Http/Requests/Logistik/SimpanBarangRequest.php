<?php

namespace App\Http\Requests\Logistik;

use Illuminate\Foundation\Http\FormRequest;

/** Schema BarangInput pada ../kontrak/openapi.yaml. */
class SimpanBarangRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $baru = $this->route('barang') === null;

        return [
            'haul_id' => ['nullable', 'uuid', 'exists:haul,id'],
            'organisasi_id' => ['nullable', 'uuid', 'exists:organisasi,id'],
            'nama' => [$baru ? 'required' : 'sometimes', 'string', 'max:255'],
            'kategori' => ['nullable', 'string', 'max:100'],
            'satuan' => [$baru ? 'required' : 'sometimes', 'string', 'max:30'],
            'kebutuhan' => ['nullable', 'numeric', 'min:0'],
            'ambang_min' => ['nullable', 'numeric', 'min:0'],
            'aktif' => ['nullable', 'boolean'],
        ];
    }
}
