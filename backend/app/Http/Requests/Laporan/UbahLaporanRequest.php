<?php

namespace App\Http\Requests\Laporan;

use Illuminate\Foundation\Http\FormRequest;

/** Schema LaporanPatch pada ../kontrak/openapi.yaml. */
class UbahLaporanRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'status' => ['nullable', 'in:baru,ditugaskan,ditangani,selesai,diarsipkan'],
            'prioritas' => ['nullable', 'in:darurat,tinggi,normal,rendah'],
            'catatan' => ['nullable', 'string', 'max:2000'],
            'lokasi_teks' => ['nullable', 'string', 'max:255'],
            'geom' => ['nullable', 'array'],
            'geom.type' => ['required_with:geom', 'in:Point'],
            'geom.coordinates' => ['required_with:geom', 'array', 'size:2'],
            'geom.coordinates.0' => ['required_with:geom', 'numeric', 'between:113,117'],
            'geom.coordinates.1' => ['required_with:geom', 'numeric', 'between:-5,-1'],
        ];
    }
}
