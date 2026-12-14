<?php

namespace App\Http\Requests\Penugasan;

use Illuminate\Contracts\Validation\Validator;
use Illuminate\Foundation\Http\FormRequest;

/** Schema PenugasanInput pada ../kontrak/openapi.yaml. */
class SimpanPenugasanRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'relawan_id' => [$this->route('penugasan') === null ? 'required' : 'sometimes', 'uuid', 'exists:relawan,id'],
            'haul_id' => ['nullable', 'uuid', 'exists:haul,id'],
            'posko_id' => ['nullable', 'uuid', 'exists:posko,id'],
            'subposko_id' => ['nullable', 'uuid', 'exists:subposko,id'],
            'peran_lapangan' => ['nullable', 'string', 'max:100'],
            'tugas' => ['nullable', 'string', 'max:255'],
            'shift_mulai' => ['nullable', 'date'],
            'shift_selesai' => ['nullable', 'date', 'after:shift_mulai'],
            'tanggal_mulai' => ['nullable', 'date'],
            'tanggal_selesai' => ['nullable', 'date', 'after_or_equal:tanggal_mulai'],
            'status' => ['nullable', 'in:aktif,selesai,dibatalkan'],
        ];
    }

    /** Constraint basis data mensyaratkan salah satu lokasi terisi (docs/07). */
    public function withValidator(Validator $validator): void
    {
        $validator->after(function (Validator $v) {
            if ($this->route('penugasan') !== null) {
                return;
            }
            if ($this->input('posko_id') === null && $this->input('subposko_id') === null) {
                $v->errors()->add('posko_id', 'Isi posko_id atau subposko_id.');
            }
        });
    }
}
