<?php

namespace App\Http\Requests\Komando;

use App\Models\Pengumuman;
use Illuminate\Contracts\Validation\Validator;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Support\Facades\DB;

/** Schema PengumumanInput pada ../kontrak/openapi.yaml. */
class SimpanPengumumanRequest extends FormRequest
{
    /** Otorisasi di sini, bukan hanya di controller: validasi FormRequest jalan lebih dulu. */
    public function authorize(): bool
    {
        $pengumuman = $this->route('pengumuman');

        return $pengumuman instanceof Pengumuman
            ? $this->user()?->can('update', $pengumuman) ?? false
            : $this->user()?->can('create', Pengumuman::class) ?? false;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $baru = $this->route('pengumuman') === null;

        return [
            'judul' => [$baru ? 'required' : 'sometimes', 'string', 'max:120'],
            'isi' => [$baru ? 'required' : 'sometimes', 'string', 'max:2000'],
            'sasaran' => [$baru ? 'required' : 'sometimes', 'in:publik,semua_petugas,zona_koordinasi,organisasi'],
            'sasaran_id' => ['nullable', 'uuid'],
            // 'terbit' tidak ada di sini: penerbitan hanya lewat /terbitkan yang
            // meminta konfirmasi ulang (docs/22).
            'status' => ['sometimes', 'in:draf,dicabut'],
        ];
    }

    /**
     * Sasaran berlingkup wajib menyebut lingkupnya; tanpa itu pengumuman "untuk zona"
     * tidak punya zona dan akan terbaca semua orang atau tidak terbaca siapa pun.
     */
    public function withValidator(Validator $validator): void
    {
        $validator->after(function (Validator $v) {
            $pengumuman = $this->route('pengumuman');
            $tersimpan = $pengumuman instanceof Pengumuman ? $pengumuman : null;

            $sasaran = $this->input('sasaran', $tersimpan?->sasaran);
            $sasaranId = $this->input('sasaran_id', $tersimpan?->sasaran_id);
            $berlingkup = in_array($sasaran, ['zona_koordinasi', 'organisasi'], true);

            if ($berlingkup && $sasaranId === null) {
                $v->errors()->add('sasaran_id', 'Sasaran berlingkup harus menyebut zona atau organisasinya.');

                return;
            }

            if (! $berlingkup && $sasaranId !== null) {
                $v->errors()->add('sasaran_id', 'Sasaran ini tidak memakai sasaran_id.');

                return;
            }

            $tabel = $sasaran === 'zona_koordinasi' ? 'zona_koordinasi' : 'organisasi';
            if ($berlingkup && is_string($sasaranId)
                && ! DB::table($tabel)->where('id', $sasaranId)->exists()) {
                $v->errors()->add('sasaran_id', 'Sasaran yang dituju tidak ditemukan.');
            }
        });
    }
}
