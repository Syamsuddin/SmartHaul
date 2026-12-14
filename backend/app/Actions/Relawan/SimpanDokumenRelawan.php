<?php

namespace App\Actions\Relawan;

use App\Models\Relawan;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;

/**
 * Tulis pas foto / foto KTP ke disk privat (docs/21): tidak pernah ke disk publik,
 * tidak pernah dengan nama berisi NIK, dan path lama dihapus saat diganti.
 */
class SimpanDokumenRelawan
{
    public const JENIS = ['pas_foto' => 'pas_foto_path', 'foto_ktp' => 'foto_ktp_path'];

    /** @param array<string, mixed> $data */
    public function __invoke(Relawan $relawan, array $data): void
    {
        foreach (self::JENIS as $jenis => $kolom) {
            $base64 = $data[$jenis.'_base64'] ?? null;
            if (! is_string($base64) || $base64 === '') {
                continue;
            }

            $isi = base64_decode($base64, true);
            if ($isi === false) {
                continue;
            }

            $lama = $relawan->{$kolom};
            $path = 'dokumen_relawan/'.$relawan->id.'/'.$jenis.'-'.Str::random(8).'.jpg';
            Storage::disk($this->disk())->put($path, $isi);
            $relawan->forceFill([$kolom => $path])->save();

            if (is_string($lama) && $lama !== '') {
                Storage::disk($this->disk())->delete($lama);
            }
        }
    }

    public function disk(): string
    {
        return (string) config('smarthaul.disk_dokumen');
    }
}
