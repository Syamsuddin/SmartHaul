<?php

namespace App\Actions\Laporan;

use App\Models\Haul;
use App\Models\Laporan;
use App\Models\Pengguna;
use App\Support\Kejadian;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

/**
 * Buat laporan kejadian (docs/06 § Laporan). Idempoten per client_uuid: laporan
 * dibuat perangkat lapangan yang kerap offline, jadi kiriman ulang tidak boleh
 * melahirkan laporan kembar yang lalu ditugaskan dua kali.
 */
class BuatLaporan
{
    /**
     * @param  array<string, mixed>  $data
     * @return array{status: string, model: Model|\stdClass}
     */
    public function __invoke(array $data, Pengguna $pengguna): array
    {
        $haulId = $data['haul_id'] ?? Haul::aktif()?->id;

        return Kejadian::catat(
            'laporan',
            $data['client_uuid'],
            function () use ($data, $pengguna, $haulId) {
                // Foto ditulis DI DALAM cabang kejadian baru: menuliskannya lebih dulu
                // membuat setiap kiriman ulang meninggalkan berkas bernama acak yang
                // path-nya tak pernah tercatat, sehingga retensi tidak bisa menghapusnya.
                $dataAnak = $this->dataAnak($data);
                $laporan = Laporan::create(array_filter([
                    'id' => $data['client_uuid'],
                    'haul_id' => $haulId,
                    'jenis' => $data['jenis'],
                    'prioritas' => $data['prioritas'] ?? 'normal',
                    'status' => 'baru',
                    'lokasi_teks' => $data['lokasi_teks'] ?? null,
                    'posko_id' => $data['posko_id'] ?? null,
                    'deskripsi' => $data['deskripsi'],
                    'sumber' => $data['sumber'] ?? 'aplikasi',
                    'pelapor_nama' => $data['pelapor_nama'] ?? null,
                    'pelapor_hp' => $data['pelapor_hp'] ?? null,
                    'data_anak' => $dataAnak,
                    'dibuat_oleh' => $pengguna->id,
                    'client_uuid' => $data['client_uuid'],
                    'dibuat_at' => Carbon::parse($data['waktu']),
                    'geom' => Laporan::dariGeoJson($data['geom'] ?? null),
                ], fn ($nilai) => $nilai !== null));

                return $laporan->muatGeometri();
            },
        );
    }

    /**
     * Foto anak hilang ditulis ke disk privat dan yang disimpan di kolom hanyalah
     * path-nya; base64 tidak pernah ikut masuk jsonb (docs/21).
     *
     * @param  array<string, mixed>  $data
     * @return array<string, mixed>|null
     */
    private function dataAnak(array $data): ?array
    {
        $anak = $data['data_anak'] ?? null;
        if (! is_array($anak) || $anak === []) {
            return null;
        }

        $base64 = $anak['foto_base64'] ?? null;
        unset($anak['foto_base64']);

        if (! is_string($base64) || $base64 === '') {
            return $anak;
        }

        $isi = base64_decode($base64, true);
        if ($isi === false) {
            throw ValidationException::withMessages([
                'data_anak.foto_base64' => 'Isi base64 tidak dapat dibaca.',
            ]);
        }

        $info = @getimagesizefromstring($isi);
        if ($info === false || ($info[2] ?? null) !== IMAGETYPE_JPEG) {
            throw ValidationException::withMessages([
                'data_anak.foto_base64' => 'Foto anak harus berupa gambar JPEG.',
            ]);
        }

        $path = 'laporan_anak/'.$data['client_uuid'].'/'.Str::random(8).'.jpg';
        if (Storage::disk((string) config('smarthaul.disk_dokumen'))->put($path, $isi) === false) {
            throw ValidationException::withMessages([
                'data_anak.foto_base64' => 'Foto gagal disimpan ke penyimpanan privat; coba kirim ulang.',
            ]);
        }

        $anak['foto_path'] = $path;

        return $anak;
    }
}
