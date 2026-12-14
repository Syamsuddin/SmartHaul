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
        return [
            'perangkat_id' => ['required', 'string', 'max:120'],
            // Batas 500 item per batch dikunci kontrak; lebih dari itu ditolak di gerbang.
            'item' => ['required', 'array', 'max:500'],
            'item.*.client_uuid' => ['required', 'uuid'],
            'item.*.jenis' => ['required', 'string', 'in:mutasi_parkir,mutasi_logistik,produksi_dapur,kunjungan,kondisi_jalur,kondisi_fasilitas,laporan,checkin'],
            'item.*.target_id' => ['nullable', 'uuid'],
            'item.*.payload' => ['required', 'array'],
            'item.*.waktu' => ['required', 'date'],
        ];
    }
}
