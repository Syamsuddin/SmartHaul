<?php

namespace App\Http\Requests\LaluLintas;

use Illuminate\Contracts\Validation\Validator;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

/** Body PUT /rute/{id}/jalur pada ../kontrak/openapi.yaml. */
class SusunJalurRuteRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            // 'list': urutan rute diturunkan dari indeks array, jadi objek berkunci
            // seperti {"first": …} akan menjadi TypeError, bukan galat validasi.
            'jalur' => ['required', 'array', 'list', 'max:60'],
            // exists DENGAN syarat aktif: docs/06 meminta ruas nonaktif ditolak sebagai
            // 422 validasi, bukan sebagai rantai putus.
            'jalur.*.jalur_id' => ['required', 'uuid', Rule::exists('jalur', 'id')->where('aktif', true)],
            'jalur.*.arah' => ['required', 'in:searah,berlawanan'],
        ];
    }

    /**
     * UNIQUE(rute_id, jalur_id) menolak ruas yang sama dua kali. Ruas yang dipakai
     * searah lalu berlawanan lolos uji bersambung, tetapi penyisipannya gagal 500.
     */
    public function withValidator(Validator $validator): void
    {
        $validator->after(function (Validator $v) {
            $jalur = $this->input('jalur');
            if (! is_array($jalur)) {
                return;
            }

            $id = array_filter(array_column($jalur, 'jalur_id'), 'is_string');
            if (count($id) !== count(array_unique($id))) {
                $v->errors()->add('jalur', 'Satu ruas hanya boleh muncul sekali dalam satu rute.');
            }
        });
    }
}
