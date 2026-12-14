<?php

namespace App\Http\Requests\Relawan;

use App\Models\Relawan;
use App\Support\Nik;
use Illuminate\Contracts\Validation\Validator;
use Illuminate\Foundation\Http\FormRequest;

/** Schema RelawanInput pada ../kontrak/openapi.yaml. */
class SimpanRelawanRequest extends FormRequest
{
    /**
     * Validasi FormRequest berjalan SEBELUM otorisasi controller. Dengan authorize()
     * selalu true, peran tanpa hak bisa membedakan NIK yang sudah terdaftar (422 dengan
     * pesan duplikat) dari yang belum (403) — sebuah orakel status pendaftaran orang lain.
     */
    public function authorize(): bool
    {
        $relawan = $this->route('relawan');

        return $relawan instanceof Relawan
            ? $this->user()?->can('update', $relawan) ?? false
            : $this->user()?->can('create', Relawan::class) ?? false;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $baru = $this->route('relawan') === null;

        return [
            'nama_lengkap' => [$baru ? 'required' : 'sometimes', 'string', 'max:150'],
            'nik' => [$baru ? 'required' : 'sometimes', 'string', 'regex:/^[0-9]{16}$/'],
            'tempat_lahir' => ['nullable', 'string', 'max:100'],
            'tanggal_lahir' => ['nullable', 'date', 'before:today'],
            'jenis_kelamin' => ['nullable', 'in:L,P'],
            'golongan_darah' => ['nullable', 'in:A,B,AB,O,-'],
            'alamat' => ['nullable', 'string'],
            'hp' => [$baru ? 'required' : 'sometimes', 'string', 'max:30'],
            'pekerjaan' => ['nullable', 'string', 'max:100'],
            'kecamatan_id' => ['nullable', 'uuid', 'exists:ref_kecamatan,id'],
            'desa_id' => ['nullable', 'uuid', 'exists:ref_desa_kelurahan,id'],
            'divisi' => ['nullable', 'string', 'max:100'],
            'keahlian' => ['nullable', 'array'],
            'keahlian.*' => ['string', 'max:60'],
            'organisasi_id' => ['nullable', 'uuid', 'exists:organisasi,id'],
            // Batas ukuran dijaga di sini supaya base64 raksasa tidak sampai ke disk.
            'pas_foto_base64' => ['nullable', 'string', 'max:1400000'],
            'foto_ktp_base64' => ['nullable', 'string', 'max:2800000'],
            // 'accepted' hanya saat pendaftaran: pemrosesan data pribadi butuh persetujuan di muka (docs/21).
            'persetujuan' => $baru ? ['required', 'accepted'] : ['sometimes', 'boolean'],
        ];
    }

    /**
     * Duplikat NIK diperiksa lewat nik_hash, bukan kolom nik yang terenkripsi dan
     * karenanya tak bisa dicari. Galat tetap dilekatkan ke field `nik` agar klien
     * menampilkannya di tempat yang benar (docs/23 F-01).
     */
    public function withValidator(Validator $validator): void
    {
        $validator->after(function (Validator $v) {
            $nik = $this->input('nik');
            if (! is_string($nik) || $v->errors()->has('nik')) {
                return;
            }

            $sudah = Relawan::where('nik_hash', Nik::hash($nik))
                ->when($this->route('relawan'), fn ($q, $r) => $q->whereKeyNot(is_string($r) ? $r : $r->id))
                ->exists();

            if ($sudah) {
                $v->errors()->add('nik', 'NIK ini sudah terdaftar sebagai relawan.');
            }
        });
    }
}
