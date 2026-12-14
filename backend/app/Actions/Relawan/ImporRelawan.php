<?php

namespace App\Actions\Relawan;

use App\Models\Pengguna;
use App\Models\Relawan;
use App\Support\Nik;
use Illuminate\Http\UploadedFile;
use InvalidArgumentException;
use Throwable;

/**
 * Impor massal relawan dari CSV (docs/01 F-01).
 *
 * Satu baris gagal tidak menjatuhkan seluruh berkas: setiap kegagalan dikembalikan
 * dengan nomor barisnya agar operator bisa memperbaiki sumbernya, bukan menebak.
 */
class ImporRelawan
{
    public const KOLOM_WAJIB = ['nama_lengkap', 'nik', 'hp'];

    public function __construct(private readonly DaftarkanRelawan $daftar) {}

    /** @return array{diterima: int, ditolak: int, galat: list<array{baris: int, pesan: string}>} */
    public function __invoke(UploadedFile $berkas, Pengguna $pengguna): array
    {
        $baris = $this->baca($berkas);
        $kepala = array_shift($baris) ?? [];
        $kepala = array_map(fn ($k) => strtolower(trim((string) $k)), $kepala);

        $kurang = array_diff(self::KOLOM_WAJIB, $kepala);
        if ($kurang !== []) {
            return ['diterima' => 0, 'ditolak' => count($baris), 'galat' => [
                ['baris' => 1, 'pesan' => 'Kolom wajib tidak ada: '.implode(', ', $kurang)],
            ]];
        }

        $diterima = 0;
        $galat = [];

        foreach ($baris as $i => $kolom) {
            $nomor = $i + 2; // baris 1 adalah kepala
            try {
                $data = array_combine($kepala, array_pad(array_slice($kolom, 0, count($kepala)), count($kepala), null));
                $data['persetujuan'] = true; // berkas impor datang dari formulir kertas bertanda tangan
                $bersih = $this->bersihkan($data);
                $this->periksa($bersih);
                ($this->daftar)($bersih, $pengguna);
                $diterima++;
            } catch (Throwable $e) {
                $galat[] = ['baris' => $nomor, 'pesan' => $this->pesan($e)];
            }
        }

        return ['diterima' => $diterima, 'ditolak' => count($galat), 'galat' => $galat];
    }

    /**
     * Dibaca dengan fgetcsv dari aliran, bukan dipotong per baris lebih dulu: alamat
     * relawan yang sah boleh memuat baris baru di dalam tanda kutip, dan pemotongan
     * naif memecah satu relawan menjadi beberapa baris cacat — satu diterima tanpa
     * alamat, satunya ditolak sebagai baris tolak palsu.
     *
     * @return list<list<string|null>>
     */
    private function baca(UploadedFile $berkas): array
    {
        $aliran = fopen($berkas->getRealPath(), 'rb');
        if ($aliran === false) {
            return [];
        }

        $baris = [];
        while (($kolom = fgetcsv($aliran, 0, ',', '"', '\\')) !== false) {
            if ($kolom === [null] || $kolom === []) {
                continue; // baris kosong
            }
            $baris[] = $kolom;
        }
        fclose($aliran);

        return $baris;
    }

    /**
     * Nilai boolean ikut masuk karena `persetujuan` ditambahkan sebelum pembersihan.
     *
     * @param  array<string, bool|string|null>  $data
     * @return array<string, mixed>
     */
    private function bersihkan(array $data): array
    {
        if (isset($data['keahlian']) && is_string($data['keahlian'])) {
            $data['keahlian'] = array_values(array_filter(array_map('trim', explode(';', $data['keahlian']))));
        }

        return array_filter($data, fn ($nilai) => $nilai !== null && $nilai !== '');
    }

    /**
     * Pemeriksaan per baris, supaya operator membaca sebab yang jelas alih-alih
     * pesan constraint basis data.
     *
     * @param  array<string, mixed>  $data
     */
    private function periksa(array $data): void
    {
        foreach (self::KOLOM_WAJIB as $kolom) {
            if (($data[$kolom] ?? '') === '') {
                throw new InvalidArgumentException("Kolom {$kolom} kosong.");
            }
        }

        $nik = Nik::normalkan((string) $data['nik']);
        if (strlen($nik) !== 16) {
            throw new InvalidArgumentException('NIK harus 16 digit.');
        }

        if (Relawan::where('nik_hash', Nik::hash($nik))->exists()) {
            throw new InvalidArgumentException('NIK sudah terdaftar.');
        }
    }

    /** Pesan untuk operator; tidak pernah memuat NIK (docs/20). */
    private function pesan(Throwable $e): string
    {
        $pesan = $e->getMessage();

        return preg_replace('/\b\d{16}\b/', '[NIK]', $pesan) ?? 'Baris ditolak.';
    }
}
