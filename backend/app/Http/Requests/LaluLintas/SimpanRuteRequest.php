<?php

namespace App\Http\Requests\LaluLintas;

use Illuminate\Foundation\Http\FormRequest;

/** Schema RuteInput pada ../kontrak/openapi.yaml. */
class SimpanRuteRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $baru = $this->route('rute') === null;

        return [
            'haul_id' => [$baru ? 'required' : 'sometimes', 'uuid', 'exists:haul,id'],
            'kode' => [$baru ? 'required' : 'sometimes', 'string', 'max:30'],
            'nama' => [$baru ? 'required' : 'sometimes', 'string', 'max:255'],
            'fase' => [$baru ? 'required' : 'sometimes', 'in:kedatangan,kepulangan'],
            'zona_stiker_id' => [$baru ? 'required' : 'sometimes', 'uuid', 'exists:zona_stiker,id'],
            'dasar_resmi' => ['nullable', 'string', 'max:255'],
            'berlaku_mulai' => ['nullable', 'date'],
            'berlaku_selesai' => ['nullable', 'date', 'after:berlaku_mulai'],
            'kp_tujuan' => ['nullable', 'array'],
            'kp_tujuan.*' => ['uuid', 'exists:kantong_parkir,id'],
        ];
    }
}
