<?php

namespace App\Actions\Komando;

use App\Models\Barang;
use App\Models\Haul;
use App\Models\KantongParkir;
use App\Models\Laporan;
use App\Models\Pengguna;
use App\Models\Penugasan;
use App\Models\Relawan;
use Illuminate\Support\Facades\DB;

/**
 * Ringkasan semua modul untuk lingkup pengguna (docs/06 § Dasbor, F-11).
 *
 * Setiap angka dihitung ulang dari basis data pada saat diminta, dan setiap kueri
 * dibatasi lingkup pengguna lewat scopeDalamLingkup — dasbor koordinator zona A
 * tidak boleh memuat satu pun laporan zona B, termasuk dalam hitungannya.
 */
class SusunDasbor
{
    /** @return array<string, mixed> */
    public function __invoke(Pengguna $pengguna, ?Haul $haul): array
    {
        // `haul` DIHILANGKAN saat tak ada haul aktif, bukan dikirim sebagai objek kosong:
        // schema Dasbor menunjuk schema Haul yang mewajibkan id, ke, nama, dan status,
        // sehingga objek kosong justru melanggar kontrak. Field ini sendiri tidak wajib.
        return array_filter([
            'haul' => $haul === null ? null : array_filter([
                'id' => $haul->id,
                'ke' => (int) $haul->ke,
                'nama' => $haul->nama,
                'status' => $haul->status,
                'tanggal_puncak' => $haul->tanggal_puncak?->toDateString(),
                'fase_aktif' => $haul->fase_aktif,
            ], fn ($nilai) => $nilai !== null),
            'laporan' => $this->laporan($pengguna, $haul),
            'parkir' => $this->parkir($haul),
            'relawan' => $this->relawan($pengguna, $haul),
            'logistik' => $this->logistik($haul),
            'dapur' => $this->dapur($haul),
            'kesehatan' => $this->kesehatan($haul),
            'jalur' => $this->jalur(),
            'sinkron' => $this->sinkron(),
            'diperbarui_at' => now()->setTimezone(config('app.timezone'))->toIso8601String(),
        ], fn ($nilai) => $nilai !== null);
    }

    /** @return array<string, mixed> */
    private function laporan(Pengguna $pengguna, ?Haul $haul): array
    {
        $dasar = fn () => Laporan::query()->dalamLingkup($pengguna)
            ->when($haul, fn ($q) => $q->where('haul_id', $haul->id));

        return [
            'baru' => (clone $dasar())->where('status', 'baru')->count(),
            'ditugaskan' => (clone $dasar())->where('status', 'ditugaskan')->count(),
            'ditangani' => (clone $dasar())->where('status', 'ditangani')->count(),
            'selesai_hari_ini' => (clone $dasar())->where('status', 'selesai')
                ->whereBetween('selesai_at', [now()->startOfDay(), now()->endOfDay()])->count(),
            'median_menit_ke_tugas' => $this->medianMenitKeTugas($pengguna, $haul),
            'darurat_terbuka' => (clone $dasar())->where('prioritas', 'darurat')
                ->whereNotIn('status', ['selesai', 'diarsipkan'])->count(),
        ];
    }

    /**
     * Median, bukan rata-rata: satu laporan yang tergeletak semalaman akan menarik
     * rata-rata sampai angkanya tak bermakna, sementara median tetap menggambarkan
     * pengalaman kebanyakan laporan.
     */
    private function medianMenitKeTugas(Pengguna $pengguna, ?Haul $haul): ?float
    {
        $id = Laporan::query()->dalamLingkup($pengguna)
            ->when($haul, fn ($q) => $q->where('haul_id', $haul->id))
            ->whereNotNull('ditugaskan_at')
            ->pluck('laporan.id');

        if ($id->isEmpty()) {
            return null;
        }

        $menit = DB::table('laporan')
            ->whereIn('id', $id)
            ->selectRaw('percentile_cont(0.5) WITHIN GROUP (ORDER BY EXTRACT(EPOCH FROM (ditugaskan_at - dibuat_at)) / 60) as nilai')
            ->value('nilai');

        return $menit === null ? null : round((float) $menit, 1);
    }

    /** @return array<string, mixed> */
    private function parkir(?Haul $haul): array
    {
        $kp = KantongParkir::query()
            ->when($haul, fn ($q) => $q->where('haul_id', $haul->id))
            ->where('aktif', true)->get();

        return [
            'kp_total' => $kp->count(),
            // persenTerisi() sudah jadi satu rumah perhitungan persen di model (docs/12).
            'kp_penuh' => $kp->filter(fn (KantongParkir $satu) => $satu->persenTerisi() >= 100)->count(),
            'kp_di_atas_90' => $kp->filter(fn (KantongParkir $satu) => $satu->persenTerisi() >= 90)->count(),
            'terisi' => [
                'bus' => (int) $kp->sum('terisi_bus'),
                'r4' => (int) $kp->sum('terisi_r4'),
                'r2' => (int) $kp->sum('terisi_r2'),
            ],
        ];
    }

    /** @return array<string, mixed> */
    private function relawan(Pengguna $pengguna, ?Haul $haul): array
    {
        $penugasan = fn () => Penugasan::query()->dalamLingkup($pengguna)
            ->when($haul, fn ($q) => $q->where('penugasan.haul_id', $haul->id));

        return [
            'aktif' => Relawan::query()->dalamLingkup($pengguna)
                ->where('status_keanggotaan', 'aktif')->count(),
            'checkin_hari_ini' => (clone $penugasan())
                ->whereBetween('checkin_at', [now()->startOfDay(), now()->endOfDay()])->count(),
            'penugasan_aktif' => (clone $penugasan())->where('penugasan.status', 'aktif')->count(),
        ];
    }

    /** @return array<string, mixed> */
    private function logistik(?Haul $haul): array
    {
        $barang = Barang::query()
            ->when($haul, fn ($q) => $q->where('haul_id', $haul->id))
            ->where('aktif', true)->get();

        return ['barang_di_bawah_ambang' => $barang->filter(fn ($satu) => $satu->diBawahAmbang())->count()];
    }

    /** @return array<string, mixed> */
    private function dapur(?Haul $haul): array
    {
        $baris = DB::table('produksi_dapur as p')
            ->join('dapur as d', 'd.id', '=', 'p.dapur_id')
            ->when($haul, fn ($q) => $q->where('d.haul_id', $haul->id))
            ->whereBetween('p.waktu', [now()->startOfDay(), now()->endOfDay()])
            ->selectRaw('COALESCE(SUM(p.porsi_masak), 0) as masak, COALESCE(SUM(p.porsi_salur), 0) as salur')
            ->first();

        return [
            'porsi_masak' => (int) ($baris->masak ?? 0),
            'porsi_salur' => (int) ($baris->salur ?? 0),
        ];
    }

    /** @return array<string, mixed> */
    private function kesehatan(?Haul $haul): array
    {
        $baris = DB::table('kunjungan_kesehatan as k')
            ->join('posko_kesehatan as pk', 'pk.id', '=', 'k.posko_kesehatan_id')
            ->when($haul, fn ($q) => $q->where('pk.haul_id', $haul->id))
            ->whereBetween('k.jam', [now()->startOfDay(), now()->endOfDay()])
            ->selectRaw('COALESCE(SUM(k.jumlah), 0) as kunjungan, COALESCE(SUM(k.dirujuk), 0) as dirujuk')
            ->first();

        return [
            'kunjungan_hari_ini' => (int) ($baris->kunjungan ?? 0),
            'dirujuk_hari_ini' => (int) ($baris->dirujuk ?? 0),
        ];
    }

    /** @return array<string, mixed> */
    private function jalur(): array
    {
        $terakhir = DB::table('kondisi_jalur')
            ->selectRaw('distinct on (jalur_id) jalur_id, status')
            ->orderByRaw('jalur_id, waktu desc');

        $hitung = DB::query()->fromSub($terakhir, 'k')
            ->selectRaw("COUNT(*) FILTER (WHERE status = 'macet') as macet, COUNT(*) FILTER (WHERE status = 'ditutup') as ditutup")
            ->first();

        return [
            'macet' => (int) ($hitung->macet ?? 0),
            'ditutup' => (int) ($hitung->ditutup ?? 0),
        ];
    }

    /** @return array<string, mixed> */
    private function sinkron(): array
    {
        return [
            'perangkat_tertunda' => DB::table('sync_perangkat')->where('item_ditolak', '>', 0)->count(),
            'item_tertunda' => (int) DB::table('sync_penolakan')->count(),
        ];
    }
}
