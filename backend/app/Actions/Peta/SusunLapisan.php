<?php

namespace App\Actions\Peta;

use App\Models\Concerns\BerGeometri;
use App\Models\Dapur;
use App\Models\FasilitasKebersihan;
use App\Models\Haul;
use App\Models\Jalur;
use App\Models\KantongParkir;
use App\Models\Laporan;
use App\Models\Pengguna;
use App\Models\Penginapan;
use App\Models\Persimpangan;
use App\Models\Posko;
use App\Models\PoskoKesehatan;
use App\Models\Subposko;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Collection;

/**
 * Lapisan GeoJSON internal untuk peta operasi (docs/08, kontrak GET /peta).
 * Properti dibatasi kolom tampilan; tidak ada data akun/pribadi (docs/21).
 */
class SusunLapisan
{
    private const SEMUA = ['posko', 'subposko', 'kantong_parkir', 'jalur', 'persimpangan',
        'posko_kesehatan', 'dapur', 'penginapan', 'fasilitas_kebersihan', 'laporan'];

    /**
     * @param  list<string>  $lapisan  kosong berarti seluruh lapisan
     * @return array{type: string, features: list<array<string, mixed>>}
     */
    public function __invoke(Pengguna $pengguna, ?Haul $haul, array $lapisan = []): array
    {
        $haul ??= Haul::aktif();
        $diminta = count($lapisan) === 0 ? self::SEMUA : array_values(array_intersect($lapisan, self::SEMUA));
        $fitur = [];

        foreach ($diminta as $nama) {
            $fitur = array_merge($fitur, match ($nama) {
                'posko' => $this->fitur(Posko::query()->denganGeometri()->dalamLingkup($pengguna)->where('aktif', true)->get(),
                    'posko', fn ($m) => ['nama' => $m->nama, 'nomor' => $m->nomor, 'zona_koordinasi_id' => $m->zona_koordinasi_id]),
                'subposko' => $this->fitur(Subposko::query()->denganGeometri()->dalamLingkup($pengguna)->where('aktif', true)->whereNotNull('lat')->get(),
                    'subposko', fn ($m) => ['nama' => $m->nama, 'nomor' => $m->nomor, 'posko_id' => $m->posko_id]),
                'kantong_parkir' => $this->fitur(KantongParkir::query()->denganGeometri()->when($haul, fn ($q) => $q->where('haul_id', $haul->id))->where('aktif', true)->get(),
                    'kantong_parkir', fn ($m) => ['kode' => $m->kode, 'nama' => $m->nama, 'status' => $m->status(), 'persen_terisi' => $m->persenTerisi()], 'titik'),
                'persimpangan' => $this->fitur(Persimpangan::query()->denganGeometri()->where('aktif', true)->get(),
                    'persimpangan', fn ($m) => ['kode' => $m->kode, 'nama' => $m->nama, 'gerbang_wilayah' => (bool) $m->gerbang_wilayah]),
                'jalur' => $this->fitur(Jalur::query()->denganGeometri()->where('aktif', true)->get(),
                    'jalur', fn ($m) => ['kode' => $m->kode, 'nama' => $m->nama]),
                'posko_kesehatan' => $this->fitur(PoskoKesehatan::query()->denganGeometri()->when($haul, fn ($q) => $q->where('haul_id', $haul->id))->where('aktif', true)->get(),
                    'posko_kesehatan', fn ($m) => ['nama' => $m->nama, 'nakes' => (int) $m->nakes, 'ambulans' => (int) $m->ambulans]),
                'dapur' => $this->fitur(Dapur::query()->denganGeometri()
                    ->when($haul, fn ($q) => $q->where('haul_id', $haul->id))
                    ->when($pengguna->lingkupOrganisasiId(), fn ($q, $org) => $q->where('organisasi_id', $org))
                    ->where('aktif', true)->get(),
                    'dapur', fn ($m) => ['nama' => $m->nama, 'kapasitas_porsi' => (int) $m->kapasitas_porsi]),
                // Kolom tampilan saja: pelapor_hp, data_anak, dan foto tidak pernah
                // ikut ke lapisan peta (docs/21). Lingkup mengikuti daftar laporan.
                'laporan' => $this->fitur(Laporan::query()->denganGeometri()->dalamLingkup($pengguna)
                    ->when($haul, fn ($q) => $q->where('haul_id', $haul->id))
                    ->whereNotIn('status', ['selesai', 'diarsipkan'])->get(),
                    'laporan', fn ($m) => ['jenis' => $m->jenis, 'prioritas' => $m->prioritas, 'status' => $m->status, 'lokasi_teks' => $m->lokasi_teks]),
                'penginapan' => $this->fitur(Penginapan::query()->denganGeometri()->when($haul, fn ($q) => $q->where('haul_id', $haul->id))->where('aktif', true)->get(),
                    'penginapan', fn ($m) => ['nama' => $m->nama, 'status' => $m->status]),
                'fasilitas_kebersihan' => $this->fitur(FasilitasKebersihan::query()->denganGeometri()->when($haul, fn ($q) => $q->where('haul_id', $haul->id))->where('aktif', true)->get(),
                    'fasilitas_kebersihan', fn ($m) => ['nama' => $m->nama, 'jenis' => $m->jenis, 'kondisi' => $m->kondisi]),
                default => [],
            });
        }

        return ['type' => 'FeatureCollection', 'features' => $fitur];
    }

    /**
     * @template TModel of Model&BerGeometri
     *
     * @param  Collection<int, TModel>  $koleksi
     * @param  callable(TModel): array<string, mixed>  $properti
     * @return list<array<string, mixed>>
     */
    private function fitur($koleksi, string $lapisan, callable $properti, string $kolom = 'geom'): array
    {
        return $koleksi->map(fn ($m) => [
            'type' => 'Feature',
            'geometry' => $m->geometri($kolom),
            'properties' => ['lapisan' => $lapisan, 'id' => (string) $m->getKey()] + $properti($m),
        ])->filter(fn ($f) => $f['geometry'] !== null)->values()->all();
    }
}
