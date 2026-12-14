<?php

namespace App\Http\Requests\LaluLintas;

use App\Models\Jalur;
use Illuminate\Contracts\Validation\Validator;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;

/** Schema JalurInput pada ../kontrak/openapi.yaml. */
class SimpanJalurRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $jalur = $this->route('jalur');
        $baru = $jalur === null;
        $bilaGeom = 'required_with:geom';

        return [
            // jalur.kode UNIQUE: tanpa aturan ini, kode kembar muncul sebagai 500.
            'kode' => [$baru ? 'required' : 'sometimes', 'string', 'max:20',
                Rule::unique('jalur', 'kode')->ignore($jalur instanceof Jalur ? $jalur->id : null)],
            'nama' => [$baru ? 'required' : 'sometimes', 'string', 'max:255'],
            'p_awal_id' => [$baru ? 'required' : 'sometimes', 'uuid', 'exists:persimpangan,id'],
            'p_akhir_id' => [$baru ? 'required' : 'sometimes', 'uuid', 'exists:persimpangan,id'],
            'geom' => [$baru ? 'required' : 'sometimes', 'array'],
            'geom.type' => [$bilaGeom, 'in:LineString'],
            'geom.coordinates' => [$bilaGeom, 'array', 'min:2'],
            'geom.coordinates.*' => ['array', 'size:2'],
            // required, bukan sekadar numeric: pasangan koordinat berbentuk objek
            // {"x":…,"y":…} lolos array+size:2 lalu gagal di PostGIS sebagai 500.
            'geom.coordinates.*.0' => [$bilaGeom, 'numeric', 'between:113,117'],
            'geom.coordinates.*.1' => [$bilaGeom, 'numeric', 'between:-5,-1'],
            'panjang_m' => ['nullable', 'integer', 'min:1'],
            'lajur' => ['nullable', 'integer', 'between:1,8'],
            // 'nullable' akan meloloskan null ke kolom NOT NULL dan berakhir 500.
            'aktif' => ['sometimes', 'boolean'],
        ];
    }

    /**
     * Constraint basis data menolak ruas yang kedua ujungnya sama (docs/07).
     *
     * Yang dibandingkan adalah ujung EFEKTIF: pada PATCH, field yang tidak dikirim
     * diambil dari baris tersimpan. Membandingkan hanya field yang dikirim membuat
     * PATCH p_awal_id ke nilai p_akhir_id yang tersimpan lolos lalu gagal 500.
     *
     * Ruas yang sudah dipakai rute juga tidak boleh berpindah ujung: rute yang sudah
     * tersimpan akan menjadi terputus tanpa pernah divalidasi ulang, dan tetap tayang.
     */
    public function withValidator(Validator $validator): void
    {
        $validator->after(function (Validator $v) {
            $jalur = $this->route('jalur');
            $tersimpan = $jalur instanceof Jalur ? $jalur : null;

            $awal = $this->input('p_awal_id', $tersimpan?->p_awal_id);
            $akhir = $this->input('p_akhir_id', $tersimpan?->p_akhir_id);

            if ($awal !== null && $awal === $akhir) {
                $v->errors()->add('p_akhir_id', 'Ujung jalur tidak boleh sama dengan pangkalnya.');
            }

            if ($tersimpan === null) {
                return;
            }

            $ujungBerubah = ($this->has('p_awal_id') && $this->input('p_awal_id') !== $tersimpan->p_awal_id)
                || ($this->has('p_akhir_id') && $this->input('p_akhir_id') !== $tersimpan->p_akhir_id);

            if ($ujungBerubah && DB::table('rute_jalur')->where('jalur_id', $tersimpan->id)->exists()) {
                $v->errors()->add('p_awal_id',
                    'Ruas ini sudah dipakai rute resmi; ujungnya tidak bisa dipindah. Lepaskan dari rutenya lebih dulu.');
            }
        });
    }
}
