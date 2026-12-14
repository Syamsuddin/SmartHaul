<?php

namespace App\Http\Requests\Penugasan;

use Illuminate\Foundation\Http\FormRequest;

/** Body /checkin pada ../kontrak/openapi.yaml. */
class CheckinRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'qr_token' => ['required', 'string', 'max:64'],
            'penugasan_id' => ['nullable', 'uuid'],
            'client_uuid' => ['required', 'uuid'],
            'waktu' => ['required', 'date'],
            // Kotak kasar Kalimantan Selatan; menahan koordinat tertukar lat/lng (docs/16).
            'lat' => ['nullable', 'numeric', 'between:-5,-1'],
            'lng' => ['nullable', 'numeric', 'between:113,117'],
        ];
    }
}
