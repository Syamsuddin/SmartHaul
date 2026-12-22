<?php

namespace App\Http\Requests\Pengguna;

use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

/** Schema PenggunaInput pada ../kontrak/openapi.yaml. */
class SimpanPenggunaRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        $pengguna = $this->route('pengguna');
        $baru = $pengguna === null;

        return [
            'nama' => [$baru ? 'required' : 'sometimes', 'string', 'max:255'],
            'username' => [$baru ? 'required' : 'sometimes', 'string', 'max:50', Rule::unique('pengguna', 'username')->ignore($pengguna)],
            'hp' => ['nullable', 'string', 'max:30'],
            'password' => [$baru ? 'required' : 'sometimes', 'string', 'min:10'],
            'peran' => [$baru ? 'required' : 'sometimes', 'in:admin,koordinator,petugas,relawan'],
            'modul' => ['nullable', 'array'],
            'modul.*' => ['in:parkir,dapur,kesehatan,logistik,persimpangan'],
            'organisasi_id' => ['nullable', 'uuid', 'exists:organisasi,id'],
            'zona_koordinasi_id' => ['nullable', 'uuid', 'exists:zona_koordinasi,id'],
            'relawan_id' => ['nullable', 'uuid', 'exists:relawan,id'],
            'aktif' => ['sometimes', 'boolean'],
        ];
    }
}
