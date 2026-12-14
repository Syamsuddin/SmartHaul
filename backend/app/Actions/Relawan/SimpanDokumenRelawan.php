<?php

namespace App\Actions\Relawan;

use App\Models\Relawan;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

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
                // Dulu dilewati diam-diam: pendaftaran berhasil sementara fotonya hilang.
                throw ValidationException::withMessages([
                    $jenis.'_base64' => 'Isi base64 tidak dapat dibaca.',
                ]);
            }

            $this->pastikanJpeg($isi, $jenis);

            $lama = $relawan->{$kolom};
            $path = 'dokumen_relawan/'.$relawan->id.'/'.$jenis.'-'.Str::random(8).'.jpg';

            // Disk ini dikonfigurasi throw=false, jadi put() mengembalikan false alih-alih
            // melempar. Menyimpan path tanpa memeriksanya akan menghapus dokumen lama dan
            // menunjuk ke berkas yang tidak pernah ada.
            if (Storage::disk($this->disk())->put($path, $isi) === false) {
                throw ValidationException::withMessages([
                    $jenis.'_base64' => 'Dokumen gagal disimpan ke penyimpanan privat; coba unggah ulang.',
                ]);
            }

            $relawan->forceFill([$kolom => $path])->save();

            if (is_string($lama) && $lama !== '') {
                Storage::disk($this->disk())->delete($lama);
            }
        }
    }

    /**
     * Base64 yang sah bukan bukti gambar: byte apa pun bisa didekode dan disimpan
     * ber-ekstensi .jpg, lalu disajikan AmbilDokumen sebagai image/jpeg. docs/21
     * meminta pemeriksaan berbasis isi, bukan sekadar bisa-didekode.
     */
    private function pastikanJpeg(string $isi, string $jenis): void
    {
        $info = @getimagesizefromstring($isi);

        if ($info === false || ($info[2] ?? null) !== IMAGETYPE_JPEG) {
            throw ValidationException::withMessages([
                $jenis.'_base64' => 'Berkas harus berupa gambar JPEG.',
            ]);
        }
    }

    public function disk(): string
    {
        return (string) config('smarthaul.disk_dokumen');
    }
}
