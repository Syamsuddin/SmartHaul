<?php

namespace App\Http\Requests\Parkir;

use Illuminate\Foundation\Http\FormRequest;

/** Schema MutasiParkirInput pada ../kontrak/openapi.yaml. */
class MutasiParkirRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'arah' => ['required', 'in:masuk,keluar'],
            'jenis' => ['required', 'in:bus,r4,r2'],
            // Batas 50 menahan salah ketik petugas menjadi ribuan kendaraan (docs/21).
            'jumlah' => ['required', 'integer', 'between:1,50'],
            'zona_stiker_id' => ['nullable', 'uuid', 'exists:zona_stiker,id'],
            'client_uuid' => ['required', 'uuid'],
            'waktu' => ['required', 'date'],
        ];
    }
}
