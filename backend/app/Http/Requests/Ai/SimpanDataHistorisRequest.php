<?php

namespace App\Http\Requests\Ai;

use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

/** Schema DataHistorisInput pada ../kontrak/openapi.yaml. */
class SimpanDataHistorisRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $data = $this->route('data_historis');
        $baru = $data === null;
        $haulId = $this->input('haul_id', $data?->haul_id);
        $objekId = $this->input('objek_id', $data?->objek_id);

        return [
            'haul_id' => [$baru ? 'required' : 'sometimes', 'uuid', 'exists:haul,id'],
            'metrik' => [
                $baru ? 'required' : 'sometimes', 'string', 'max:100',
                // PostgreSQL menganggap NULL berbeda dalam UNIQUE: tanpa aturan ini
                // dua baris berobjek null dengan metrik sama lolos constraint (docs/16).
                Rule::unique('data_historis', 'metrik')
                    ->where(fn ($q) => $q->where('haul_id', $haulId)->where('objek_id', $objekId))
                    ->ignore($data),
            ],
            'objek_id' => ['nullable', 'uuid'],
            'nilai' => [$baru ? 'required' : 'sometimes', 'numeric'],
            'sumber' => ['nullable', 'string', 'max:255'],
        ];
    }
}
