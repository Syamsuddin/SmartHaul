<?php

namespace App\Actions\Publik;

use App\Actions\LaluLintas\GabungGeometriRute;
use App\Models\FasilitasKebersihan;
use App\Models\Haul;
use App\Models\KantongParkir;
use App\Models\Penginapan;
use App\Models\Pengumuman;
use App\Models\Posko;
use App\Models\PoskoKesehatan;
use App\Models\Rute;
use App\Models\Subposko;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\DB;

/**
 * Bangun dokumen publik untuk jemaah (kontrak GET /publik/snapshot).
 *
 * Dibangun oleh job berkala, bukan per permintaan: jutaan jemaah tidak boleh
 * menyentuh basis data (docs/08 keputusan kunci). Isinya KOLOM TAMPILAN SAJA —
 * cacat sistem lama yang membocorkan kolom akun tidak boleh terulang (docs/16).
 */
class BangunSnapshot
{
    public const KUNCI_CACHE = 'publik:snapshot';

    public function __construct(private readonly GabungGeometriRute $gabungGeometri) {}

    /** @return array<string, mixed> */
    public function __invoke(): array
    {
        $haul = Haul::aktif();

        $snapshot = [
            'dibuat_at' => now()->toIso8601String(),
            // Tanggal puncak dan fase yang belum ditetapkan DIHILANGKAN, bukan dikirim
            // null: kontrak menyatakan keduanya bertipe string dan tidak mewajibkannya.
            'haul' => $haul === null ? null : array_filter([
                'ke' => (int) $haul->ke,
                'nama' => $haul->nama,
                'tanggal_puncak' => $haul->tanggal_puncak?->toDateString(),
                'fase_aktif' => $haul->fase_aktif,
            ], fn ($nilai) => $nilai !== null),
            'zona_stiker' => $haul === null ? [] : $haul->zonaStiker()->orderBy('warna')->get()
                ->map(fn ($z) => [
                    'id' => $z->id,
                    'warna' => $z->warna,
                    'nama' => $z->nama,
                    'cakupan_asal' => array_values((array) $z->cakupan_asal),
                ])->all(),
            'kantong_parkir' => $this->kantongParkir($haul),
            'rute' => $this->rute($haul),
            'jalur_ditutup' => $this->jalurDitutup(),
            'penginapan' => $this->penginapan($haul),
            'fasilitas_kebersihan' => $this->fasilitas($haul),
            'titik' => $this->titik($haul),
            'pengumuman' => $this->pengumuman($haul),
            'tautan' => [
                ['label' => 'Pantauan CCTV', 'url' => 'https://cctv.banjarkab.go.id'],
            ],
        ];

        Cache::put(self::KUNCI_CACHE, $snapshot, now()->addMinutes(10));

        return $snapshot;
    }

    /** Snapshot terakhir; dibangun sinkron sekali bila cache kosong (docs/06). */
    /** @return array<string, mixed> */
    public function terakhir(): array
    {
        $tersimpan = Cache::get(self::KUNCI_CACHE);

        return is_array($tersimpan) ? $tersimpan : $this();
    }

    /** @return list<array<string, mixed>> */
    private function kantongParkir(?Haul $haul): array
    {
        if ($haul === null) {
            return [];
        }

        return KantongParkir::query()->denganGeometri()
            ->where('haul_id', $haul->id)->where('aktif', true)->orderBy('kode')->get()
            ->map(fn (KantongParkir $kp) => [
                'kode' => $kp->kode,
                'nama' => $kp->nama,
                'zona_stiker_id' => $kp->zona_stiker_id,
                'titik' => $kp->geometri('titik'),
                'jarak_km' => $kp->jarak_km,
                'shuttle' => (bool) $kp->shuttle,
                'status' => $kp->status(),
            ])->all();
    }

    /**
     * Jalur yang macet atau ditutup menurut laporan kondisi terbaru.
     * Tabel kondisi_jalur baru diisi pada slice B4; sampai itu hasilnya kosong,
     * tetapi kueri ini sudah benar sehingga tak perlu diubah lagi nanti.
     *
     * @return list<array<string, mixed>>
     */
    /**
     * Rute resmi yang sedang berlaku, satu LineString per rute (B4).
     *
     * Hanya rute yang berlaku pada saat snapshot dibangun yang ditayangkan: rute
     * kedaluwarsa yang masih terpampang adalah penyesatan, bukan arsip.
     *
     * @return list<array<string, mixed>>
     */
    private function rute(?Haul $haul): array
    {
        if ($haul === null) {
            return [];
        }

        return Rute::query()
            ->with(['jalur' => fn ($q) => $q->denganGeometri()])
            ->where('haul_id', $haul->id)
            ->berlaku()
            ->orderBy('kode')
            ->get()
            ->map(fn (Rute $r) => array_filter([
                'id' => $r->id,
                'kode' => $r->kode,
                'nama' => $r->nama,
                'fase' => $r->fase,
                'zona_stiker_id' => $r->zona_stiker_id,
                'dasar_resmi' => $r->dasar_resmi,
                'kp_tujuan' => array_values($r->kp_tujuan ?? []),
                'geom' => ($this->gabungGeometri)($r),
            ], fn ($nilai) => $nilai !== null))
            ->all();
    }

    /**
     * Penginapan untuk laman publik: nama, titik, kategori, status. Nomor kontak
     * pemiliknya TIDAK ikut — snapshot dibaca tanpa token oleh siapa pun (docs/21).
     *
     * @return list<array<string, mixed>>
     */
    private function penginapan(?Haul $haul): array
    {
        if ($haul === null) {
            return [];
        }

        return Penginapan::query()->denganGeometri()
            ->where('haul_id', $haul->id)->where('aktif', true)
            ->orderBy('nama')->get()
            ->map(fn (Penginapan $p) => array_filter([
                'nama' => $p->nama,
                'kategori' => $p->kategori,
                'kapasitas' => $p->kapasitas,
                'status' => $p->status,
                'titik' => $p->geometri('geom'),
            ], fn ($nilai) => $nilai !== null))
            ->all();
    }

    /**
     * Fasilitas kebersihan beserta kondisinya; yang dicari jemaah di lapangan
     * justru toilet yang masih layak, jadi kondisinya ikut ditayangkan.
     *
     * @return list<array<string, mixed>>
     */
    private function fasilitas(?Haul $haul): array
    {
        if ($haul === null) {
            return [];
        }

        return FasilitasKebersihan::query()->denganGeometri()
            ->where('haul_id', $haul->id)->where('aktif', true)
            ->orderBy('jenis')->orderBy('nama')->get()
            ->map(fn (FasilitasKebersihan $f) => array_filter([
                'jenis' => $f->jenis,
                'nama' => $f->nama,
                'kondisi' => $f->kondisi,
                'titik' => $f->geometri('geom'),
            ], fn ($nilai) => $nilai !== null))
            ->all();
    }

    /** @return list<array<string, mixed>> */
    private function jalurDitutup(): array
    {
        return DB::table('jalur as j')
            ->joinSub(
                DB::table('kondisi_jalur')->selectRaw('distinct on (jalur_id) jalur_id, status')->orderByRaw('jalur_id, waktu desc'),
                'k',
                'k.jalur_id',
                '=',
                'j.id',
            )
            ->where('j.aktif', true)
            ->whereIn('k.status', ['macet', 'ditutup'])
            ->orderBy('j.kode')
            ->get(['j.kode', 'j.nama', 'k.status'])
            ->map(fn ($b) => ['kode' => $b->kode, 'nama' => $b->nama, 'status' => $b->status])
            ->values()
            ->all();
    }

    /** @return array{type: string, features: list<array<string, mixed>>} */
    private function titik(?Haul $haul): array
    {
        $fitur = [];

        foreach ([
            ['posko', Posko::query()->denganGeometri()->where('aktif', true)->get(), fn ($m) => ['nama' => $m->nama, 'nomor' => $m->nomor]],
            ['subposko', Subposko::query()->denganGeometri()->where('aktif', true)->whereNotNull('lat')->get(), fn ($m) => ['nama' => $m->nama, 'nomor' => $m->nomor]],
            ['penginapan', $haul === null ? collect() : Penginapan::query()->denganGeometri()->where('haul_id', $haul->id)->where('aktif', true)->get(), fn ($m) => ['nama' => $m->nama, 'status' => $m->status]],
            ['posko_kesehatan', $haul === null ? collect() : PoskoKesehatan::query()->denganGeometri()->where('haul_id', $haul->id)->where('aktif', true)->get(), fn ($m) => ['nama' => $m->nama]],
            ['fasilitas_kebersihan', $haul === null ? collect() : FasilitasKebersihan::query()->denganGeometri()->where('haul_id', $haul->id)->where('aktif', true)->get(), fn ($m) => ['nama' => $m->nama, 'jenis' => $m->jenis, 'kondisi' => $m->kondisi]],
        ] as [$lapisan, $koleksi, $properti]) {
            foreach ($koleksi as $m) {
                $geom = $m->geometri();
                if ($geom === null) {
                    continue;
                }
                $fitur[] = [
                    'type' => 'Feature',
                    'geometry' => $geom,
                    'properties' => ['lapisan' => $lapisan] + $properti($m),
                ];
            }
        }

        return ['type' => 'FeatureCollection', 'features' => $fitur];
    }

    /** @return list<array<string, mixed>> */
    private function pengumuman(?Haul $haul): array
    {
        if ($haul === null) {
            return [];
        }

        return Pengumuman::query()
            ->where('haul_id', $haul->id)->where('status', 'terbit')->where('sasaran', 'publik')
            ->orderByDesc('terbit_at')->limit(20)->get()
            ->map(fn (Pengumuman $p) => [
                'judul' => $p->judul,
                'isi' => $p->isi,
                'terbit_at' => $p->terbit_at?->setTimezone(config('app.timezone'))->toIso8601String(),
            ])->all();
    }
}
