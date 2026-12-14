<?php

namespace App\Http\Requests\Logistik;

use Illuminate\Foundation\Http\FormRequest;

/** Schema MutasiLogistikInput pada ../kontrak/openapi.yaml. */
class MutasiLogistikRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'barang_id' => ['required', 'uuid', 'exists:barang,id'],
            'arah' => ['required', 'in:masuk,keluar'],
            // Batas atas menahan salah ketik gudang menjadi puluhan ribu satuan.
            'jumlah' => ['required', 'numeric', 'gt:0', 'max:100000'],
            'sumber_donatur' => ['nullable', 'string', 'max:255'],
            'tujuan' => ['nullable', 'string', 'max:255'],
            'client_uuid' => ['required', 'uuid'],
            'waktu' => ['required', 'date'],
        ];
    }
}
