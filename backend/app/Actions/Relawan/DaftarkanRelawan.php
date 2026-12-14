<?php

namespace App\Actions\Relawan;

use App\Models\Pengguna;
use App\Models\Relawan;
use App\Support\Nik;
use Illuminate\Support\Str;

/**
 * Pendaftaran relawan baru; selalu lahir berstatus `calon` (docs/06 § Relawan).
 *
 * NIK tidak pernah disimpan apa adanya: kolom `nik` dienkripsi oleh cast model dan
 * `nik_hash` yang dipakai mencari duplikat adalah HMAC ber-pepper (docs/21).
 */
class DaftarkanRelawan
{
    public function __construct(private readonly SimpanDokumenRelawan $dokumen) {}

    /** @param array<string, mixed> $data */
    public function __invoke(array $data, Pengguna $pengguna): Relawan
    {
        $nik = Nik::normalkan((string) $data['nik']);

        $relawan = Relawan::create($this->atribut($data) + [
            'nik' => $nik,
            'nik_hash' => Nik::hash($nik),
            'qr_token' => Str::random(32),
            'status_keanggotaan' => 'calon',
            'persetujuan_at' => ($data['persetujuan'] ?? false) ? now() : null,
        ]);

        ($this->dokumen)($relawan, $data);

        return $relawan->refresh();
    }

    /**
     * Hanya kolom yang memang ada di tabel; nama field kontrak yang berbeda
     * dari nama kolom dipetakan di sini, bukan di controller (docs/12).
     *
     * @param  array<string, mixed>  $data
     * @return array<string, mixed>
     */
    public function atribut(array $data): array
    {
        $atribut = [
            'nama_lengkap' => $data['nama_lengkap'] ?? null,
            'tempat_lahir' => $data['tempat_lahir'] ?? null,
            'tanggal_lahir' => $data['tanggal_lahir'] ?? null,
            'jenis_kelamin' => $data['jenis_kelamin'] ?? null,
            'golongan_darah' => $data['golongan_darah'] ?? null,
            'alamat' => $data['alamat'] ?? null,
            'hp' => $data['hp'] ?? null,
            'pekerjaan' => $data['pekerjaan'] ?? null,
            'ref_kecamatan_id' => $data['kecamatan_id'] ?? null,
            'ref_desa_kelurahan_id' => $data['desa_id'] ?? null,
            'divisi' => $data['divisi'] ?? null,
            'keahlian' => $data['keahlian'] ?? null,
            'organisasi_id' => $data['organisasi_id'] ?? null,
        ];

        return array_filter($atribut, fn ($nilai) => $nilai !== null);
    }
}
