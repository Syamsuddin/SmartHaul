<?php

namespace App\Http\Requests\Sync;

use Illuminate\Foundation\Http\FormRequest;

/** Schema SyncPushRequest pada ../kontrak/openapi.yaml. */
class PushRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        // HANYA amplop batch yang divalidasi di sini. Aturan per-item dulu ada di sini
        // juga, dan akibatnya satu item cacat membuat SELURUH batch 422: saudara-saudara
        // yang sah tidak diproses dan penolakannya pun tak tercatat — persis yang dilarang
        // docs/14. Bentuk tiap item kini diperiksa di dalam TerimaKejadian, per item.
        return [
            'perangkat_id' => ['required', 'string', 'max:120'],
            // Batas 500 item per batch dikunci kontrak; lebih dari itu ditolak di gerbang.
            'item' => ['required', 'array', 'max:500'],
            'item.*' => ['array'],
        ];
    }
}
