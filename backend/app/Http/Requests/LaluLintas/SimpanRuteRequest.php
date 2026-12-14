<?php

namespace App\Http\Requests\LaluLintas;

use App\Models\Haul;
use App\Models\Rute;
use App\Models\ZonaStiker;
use Carbon\CarbonImmutable;
use Illuminate\Contracts\Validation\Validator;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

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
        $rute = $this->route('rute');
        $baru = $rute === null;

        return [
            'haul_id' => [$baru ? 'required' : 'sometimes', 'uuid', 'exists:haul,id'],
            // UNIQUE(haul_id, kode): diperiksa sebagai PASANGAN, karena kode yang sama
            // sah di haul lain. Tanpa ini, kode kembar muncul sebagai 500.
            'kode' => [$baru ? 'required' : 'sometimes', 'string', 'max:30',
                Rule::unique('rute', 'kode')
                    ->where(fn ($q) => $q->where('haul_id', $this->haulEfektif()))
                    ->ignore($rute instanceof Rute ? $rute->id : null)],
            'nama' => [$baru ? 'required' : 'sometimes', 'string', 'max:255'],
            'fase' => [$baru ? 'required' : 'sometimes', 'in:kedatangan,kepulangan'],
            'zona_stiker_id' => [$baru ? 'required' : 'sometimes', 'uuid', 'exists:zona_stiker,id'],
            'dasar_resmi' => ['nullable', 'string', 'max:255'],
            'berlaku_mulai' => ['nullable', 'date'],
            'berlaku_selesai' => ['nullable', 'date'],
            // 'sometimes', bukan 'nullable': kolom jsonb-nya NOT NULL, dan null yang
            // lolos validasi berakhir sebagai 500 pada penyimpanan.
            'kp_tujuan' => ['sometimes', 'array'],
            'kp_tujuan.*' => ['uuid', 'exists:kantong_parkir,id'],
        ];
    }

    /**
     * Pemeriksaan yang tak bisa dinyatakan sebagai aturan tunggal.
     *
     * 1. Masa berlaku dibandingkan sebagai rentang EFEKTIF: pada PATCH, batas yang tidak
     *    dikirim diambil dari baris tersimpan. Membandingkan hanya field yang dikirim
     *    meloloskan PATCH berlaku_mulai melewati berlaku_selesai tersimpan, dan rutenya
     *    tak akan pernah memenuhi scopeBerlaku().
     * 2. Zona stiker harus milik haul yang sama; rute haul A yang menunjuk zona haul B
     *    membuat snapshot memuat zona_stiker_id yang tak ada di daftar zonanya sendiri.
     *
     * Rute yang masa berlakunya beririsan TIDAK diperiksa di sini: docs/06 memintanya
     * sebagai 409, sementara FormRequest hanya bisa menjawab 422. Itu ditegakkan
     * PastikanRuteTakBeririsan.
     */
    public function withValidator(Validator $validator): void
    {
        $validator->after(function (Validator $v) {
            $rute = $this->route('rute');
            $tersimpan = $rute instanceof Rute ? $rute : null;

            $mulai = $this->tanggal('berlaku_mulai', $tersimpan?->berlaku_mulai);
            $selesai = $this->tanggal('berlaku_selesai', $tersimpan?->berlaku_selesai);

            if ($mulai !== null && $selesai !== null && $selesai <= $mulai) {
                $v->errors()->add('berlaku_selesai', 'Akhir masa berlaku harus sesudah awalnya.');
            }

            $haul = $this->haulEfektif();
            $zona = $this->input('zona_stiker_id', $tersimpan?->zona_stiker_id);

            if (is_string($zona) && is_string($haul)
                && ! ZonaStiker::where('id', $zona)->where('haul_id', $haul)->exists()) {
                $v->errors()->add('zona_stiker_id', 'Zona stiker itu milik haul lain.');
            }

        });
    }

    public function haulEfektif(): ?string
    {
        $rute = $this->route('rute');
        $diminta = $this->input('haul_id');

        if (is_string($diminta)) {
            return $diminta;
        }

        return $rute instanceof Rute ? $rute->haul_id : Haul::aktif()?->id;
    }

    private function tanggal(string $kunci, mixed $bawaan): ?CarbonImmutable
    {
        $nilai = $this->input($kunci);

        if (is_string($nilai) && $nilai !== '') {
            return CarbonImmutable::parse($nilai);
        }

        if ($this->has($kunci)) {
            return null; // dikirim eksplisit sebagai null
        }

        return $bawaan instanceof CarbonImmutable ? $bawaan : null;
    }
}
