<?php

namespace Database\Seeders;

use App\Models\Haul;
use App\Models\Penginapan;
use App\Models\Posko;
use App\Models\Subposko;
use App\Models\ZonaKoordinasi;
use Illuminate\Database\Seeder;
use RuntimeException;

/**
 * Impor struktur lapangan Tim Induk dari ../data (docs/02, docs/23 § F-16).
 * Jebakan yang ditangani (docs/16): frekuensi campur koma/titik, koordinat
 * placeholder ZONA AIR, subposko tanpa zona_id, urutan [lng, lat] GeoJSON.
 */
class TimIndukSeeder extends Seeder
{
    private const PLACEHOLDER_LAT = '-3.31075280';

    private const PLACEHOLDER_LNG = '114.77847070';

    public function run(): void
    {
        $haul = $this->haulAktif();
        $zona = $this->seedZona($haul);
        $posko = $this->seedPosko($zona);
        $this->seedSubposko($posko);
        $this->seedPenginapan($haul);

        $this->command?->info(sprintf(
            'Impor Tim Induk: %d zona koordinasi, %d posko, %d subposko, %d penginapan.',
            count($zona), Posko::count(), Subposko::count(), Penginapan::count()
        ));
    }

    /** Satu haul aktif; nomor dari HAUL_AKTIF_FALLBACK_KE (docs/10). */
    private function haulAktif(): Haul
    {
        $ke = self::nomorHaul();

        return Haul::firstOrCreate(
            ['ke' => $ke],
            ['nama' => "Haul ke-{$ke} Abah Guru Sekumpul", 'status' => 'aktif']
        );
    }

    /** @return array<string, string> id_lama => uuid */
    private function seedZona(Haul $haul): array
    {
        $peta = [];
        foreach ($this->baca('zona.csv') as $baris) {
            $zona = ZonaKoordinasi::updateOrCreate(
                ['haul_id' => $haul->id, 'nomor' => (int) $baris['nomor']],
                [
                    'nama' => $baris['nama'],
                    'frekuensi_radio' => $this->frekuensi($baris['frekuensi']),
                    'area' => $this->kosongJadiNull($baris['area']),
                    'keterangan' => $this->keteranganZona($baris),
                    'id_lama' => (int) $baris['id'],
                ]
            );
            $peta[$baris['id']] = $zona->id;
        }

        return $peta;
    }

    /**
     * @param  array<string, string>  $zona
     * @return array<string, string> id_lama => uuid
     */
    private function seedPosko(array $zona): array
    {
        $peta = [];
        foreach ($this->baca('posko.csv') as $baris) {
            $placeholder = $baris['latitude'] === self::PLACEHOLDER_LAT
                && $baris['longitude'] === self::PLACEHOLDER_LNG;

            // Identitas impor = id_lama; (zona, nomor) tidak unik pada data Tim Induk.
            $posko = Posko::updateOrCreate(
                ['id_lama' => (int) $baris['id']],
                [
                    'zona_koordinasi_id' => $zona[$baris['zona_id']],
                    'nomor' => (int) $baris['nomor'],
                    'nama' => $baris['nama'],
                    'lat' => (float) $baris['latitude'],
                    'lng' => (float) $baris['longitude'],
                    'geom' => Posko::titikDariLatLng((float) $baris['latitude'], (float) $baris['longitude']),
                ]
            );
            if ($placeholder) {
                // docs/16: koordinat dermaga ZONA AIR berulang (8 baris) — ditandai, bukan ditebak.
                $posko->forceFill(['keterangan' => '[VERIFIKASI] koordinat placeholder, sama untuk 8 dermaga ZONA AIR'])->save();
            }
            $peta[$baris['id']] = $posko->id;
        }

        return $peta;
    }

    /** @param array<string, string> $posko */
    private function seedSubposko(array $posko): void
    {
        // CSV subposko tidak memuat zona_id sama sekali (164 baris kosong);
        // zona diturunkan dari posko induk agar lingkup koordinator tetap bekerja (docs/05).
        $zonaPosko = Posko::pluck('zona_koordinasi_id', 'id')->all();

        foreach ($this->baca('subposko.csv') as $baris) {
            $poskoId = $posko[$baris['posko_id']];
            Subposko::updateOrCreate(
                ['id_lama' => (int) $baris['id']],
                [
                    'posko_id' => $poskoId,
                    'nomor' => (int) $baris['nomor'],
                    'zona_koordinasi_id' => $zonaPosko[$poskoId],
                    'nama' => $baris['nama'],
                    'lokasi' => $this->kosongJadiNull($baris['lokasi']),
                    'lat' => $baris['latitude'] === '' ? null : (float) $baris['latitude'],
                    'lng' => $baris['longitude'] === '' ? null : (float) $baris['longitude'],
                    'geom' => $baris['latitude'] === '' ? null
                        : Subposko::titikDariLatLng((float) $baris['latitude'], (float) $baris['longitude']),
                    'frekuensi_radio' => $this->frekuensi($baris['frekuensi_radio']),
                    'lingkup' => $this->kosongJadiNull($baris['lingkup']),
                    'luar_daerah' => $this->bool($baris['luar_daerah']),
                    'is_posko_terluar' => $this->bool($baris['is_posko_terluar']),
                    'boleh_perempuan' => $this->bool($baris['boleh_perempuan']),
                    'kecamatan_manual' => $this->kosongJadiNull($baris['kecamatan_manual']),
                    'kelurahan_manual' => $this->kosongJadiNull($baris['kelurahan_manual']),
                    'ref_wilayah_kode' => $this->kosongJadiNull($baris['ref_wilayah_kode']),
                    'keterangan' => $this->kosongJadiNull($baris['keterangan']),
                ]
            );
        }
    }

    private function seedPenginapan(Haul $haul): void
    {
        foreach ($this->baca('penginapan.csv') as $baris) {
            Penginapan::updateOrCreate(
                ['haul_id' => $haul->id, 'id_lama' => (int) $baris['id']],
                [
                    'nama' => $baris['nama'],
                    'lat' => (float) $baris['latitude'],
                    'lng' => (float) $baris['longitude'],
                    'geom' => Penginapan::titikDariLatLng((float) $baris['latitude'], (float) $baris['longitude']),
                    // Kapasitas, kategori, kontak, dan zona tidak ada di data publik Tim Induk (docs/16).
                ]
            );
        }
    }

    /**
     * Nomor haul dari konfigurasi. Config cache yang dibuat sebelum
     * config/smarthaul.php ada akan mengembalikan null; itu ditolak agar
     * seeder tidak diam-diam membuat haul ke-0.
     */
    public static function nomorHaul(): int
    {
        $ke = (int) config('smarthaul.haul_aktif_fallback_ke');

        if ($ke < 1) {
            throw new RuntimeException(
                'Konfigurasi smarthaul.haul_aktif_fallback_ke tidak terbaca. '
                .'Bila memakai config cache, jalankan `php artisan config:clear` lalu ulangi.'
            );
        }

        return $ke;
    }

    /** @return iterable<array<string, string>> */
    private function baca(string $berkas): iterable
    {
        $path = base_path('../data/'.$berkas);
        abort_unless(is_readable($path), 500, "Berkas data tidak terbaca: {$path}");

        $h = fopen($path, 'r');
        $kepala = fgetcsv($h);
        $kepala[0] = preg_replace('/^\x{FEFF}/u', '', $kepala[0]); // BOM pada ekspor Tim Induk

        while (($baris = fgetcsv($h)) !== false) {
            if ($baris === [null]) {
                continue;
            }
            yield array_combine($kepala, array_pad($baris, count($kepala), ''));
        }
        fclose($h);
    }

    /** "146,570" dan "164.505" sama-sama MHz; koma dinormalkan ke titik (docs/16). */
    private function frekuensi(string $nilai): ?string
    {
        $nilai = trim($nilai);

        return $nilai === '' ? null : str_replace(',', '.', $nilai);
    }

    /** @param array<string, string> $baris */
    private function keteranganZona(array $baris): string
    {
        $catatan = trim($baris['keterangan']);
        // pelaksanaan_id lama (2/3/4) belum dipetakan ke haul; disimpan agar dapat ditelusuri (docs/02 [ISI:]).
        $asal = 'pelaksanaan lama #'.$baris['pelaksanaan_id'];

        return $catatan === '' || $catatan === '-' ? $asal : $catatan.' · '.$asal;
    }

    private function kosongJadiNull(?string $nilai): ?string
    {
        $nilai = trim((string) $nilai);

        return $nilai === '' ? null : $nilai;
    }

    private function bool(?string $nilai): bool
    {
        return in_array(trim((string) $nilai), ['1', 'true', 't', 'ya'], true);
    }
}
