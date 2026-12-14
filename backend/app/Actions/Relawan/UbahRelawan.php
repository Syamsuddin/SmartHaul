<?php

namespace App\Actions\Relawan;

use App\Models\Relawan;
use App\Support\Nik;

/** Ubah data relawan; NIK boleh diperbaiki, hash ikut diperbarui (docs/06). */
class UbahRelawan
{
    public function __construct(
        private readonly DaftarkanRelawan $daftar,
        private readonly SimpanDokumenRelawan $dokumen,
    ) {}

    /** @param array<string, mixed> $data */
    public function __invoke(Relawan $relawan, array $data): Relawan
    {
        $atribut = $this->daftar->atribut($data);

        if (isset($data['nik'])) {
            $nik = Nik::normalkan((string) $data['nik']);
            $atribut['nik'] = $nik;
            $atribut['nik_hash'] = Nik::hash($nik);
        }

        if (array_key_exists('persetujuan', $data) && $data['persetujuan'] && $relawan->persetujuan_at === null) {
            $atribut['persetujuan_at'] = now();
        }

        $relawan->update($atribut);
        ($this->dokumen)($relawan, $data);

        return $relawan->refresh();
    }
}
