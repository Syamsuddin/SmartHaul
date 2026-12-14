<?php

namespace App\Http\Requests\Komando;

use Illuminate\Foundation\Http\FormRequest;

/** Body /pengumuman/{id}/terbitkan pada ../kontrak/openapi.yaml. */
class TerbitkanPengumumanRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true; // otorisasi per baris dilakukan controller lewat policy
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            // Bukan 'accepted': konfirmasi=false harus sampai ke aksi dan dijawab dengan
            // kode domain yang menjelaskan gerbangnya, bukan ditolak sebagai galat bentuk.
            'konfirmasi' => ['required', 'boolean'],
        ];
    }
}
