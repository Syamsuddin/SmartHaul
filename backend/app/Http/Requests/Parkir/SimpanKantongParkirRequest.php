<?php

namespace App\Http\Requests\Parkir;

use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

/** Schema KantongParkirInput pada ../kontrak/openapi.yaml. */
class SimpanKantongParkirRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $wajib = $this->isMethod('POST') ? 'required' : 'sometimes';
        // Pada PATCH, `sometimes` pada tiap komponen membuat titik: {"type":"Point"}
        // lolos tanpa koordinat dan sampai ke PostGIS sebagai 500. Titik boleh absen
        // sebagai satu kesatuan, tetapi bila dikirim harus utuh.
        $bilaTitik = 'required_with:titik';
        $bilaGeom = 'required_with:geom';

        return [
            'haul_id' => [$wajib, 'uuid', 'exists:haul,id'],
            'kode' => [$wajib, 'string', 'max:20'],
            'nama' => [$wajib, 'string', 'max:255'],
            'zona_stiker_id' => [$wajib, 'uuid', 'exists:zona_stiker,id'],
            'persimpangan_akses_id' => ['nullable', 'uuid', 'exists:persimpangan,id'],
            'titik' => [$wajib, 'array'],
            'titik.type' => [$bilaTitik, Rule::in(['Point'])],
            'titik.coordinates' => [$bilaTitik, 'array', 'size:2'],
            // GeoJSON [lng, lat]; bbox Kalimantan Selatan (docs/21 validasi input).
            'titik.coordinates.0' => [$bilaTitik, 'numeric', 'between:113,117'],
            'titik.coordinates.1' => [$bilaTitik, 'numeric', 'between:-5,-1'],
            // Batas area KP: ada di schema KantongParkirInput, dan sebelumnya dibuang
            // diam-diam oleh validated() sehingga poligon yang dikirim tak pernah tersimpan.
            'geom' => ['nullable', 'array'],
            'geom.type' => [$bilaGeom, Rule::in(['Polygon'])],
            'geom.coordinates' => [$bilaGeom, 'array', 'min:1'],
            'geom.coordinates.*' => ['array', 'min:4'],
            'geom.coordinates.*.*' => ['array', 'size:2'],
            'geom.coordinates.*.*.0' => ['numeric', 'between:113,117'],
            'geom.coordinates.*.*.1' => ['numeric', 'between:-5,-1'],
            'jarak_km' => ['nullable', 'numeric', 'between:0,999'],
            'shuttle' => ['boolean'],
            'id_tim_induk' => ['nullable', 'string', 'max:50'],
            'kapasitas' => [$wajib, 'array'],
            'kapasitas.bus' => ['nullable', 'integer', 'min:0'],
            'kapasitas.r4' => ['nullable', 'integer', 'min:0'],
            'kapasitas.r2' => ['nullable', 'integer', 'min:0'],
            'aktif' => ['boolean'],
        ];
    }
}
