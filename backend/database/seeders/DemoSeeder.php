<?php

namespace Database\Seeders;

use App\Models\Haul;
use App\Models\KantongParkir;
use App\Models\Organisasi;
use App\Models\Pengguna;
use App\Models\Posko;
use App\Models\ZonaKoordinasi;
use App\Models\ZonaStiker;
use Illuminate\Database\Seeder;

/**
 * Data demo untuk pengembangan dan tes: akun tiap peran, zona stiker, dan KP contoh
 * (docs/11 § Seed demo). Kata sandi hanya untuk lingkungan lokal.
 */
class DemoSeeder extends Seeder
{
    public const SANDI = 'rahasia-demo-lokal';

    public function run(): void
    {
        $haul = Haul::aktif() ?? Haul::create([
            'ke' => (int) config('smarthaul.haul_aktif_fallback_ke'),
            'nama' => 'Haul ke-23 Abah Guru Sekumpul',
            'status' => 'aktif',
            'fase_aktif' => 'kedatangan',
        ]);
        $haul->update(['fase_aktif' => 'kedatangan']);

        $stiker = $this->zonaStiker($haul);
        $this->kantongParkir($haul, $stiker);
        $this->akun($haul);
    }

    /** Pembagian 2026 menurut edaran resmi; disalin per haul (docs/_MANIFEST assumptions). */
    /** @return array<string, ZonaStiker> */
    private function zonaStiker(Haul $haul): array
    {
        $daftar = [
            ['biru', 'Stiker Biru', ['Hulu Sungai', 'Tapin']],
            ['merah', 'Stiker Merah', ['Banjarmasin', 'Banjarbaru', 'Barito Kuala']],
            ['kuning', 'Stiker Kuning', ['Tanah Laut', 'Tanah Bumbu', 'Kotabaru']],
        ];
        $hasil = [];
        foreach ($daftar as [$warna, $nama, $cakupan]) {
            $hasil[$warna] = ZonaStiker::updateOrCreate(
                ['haul_id' => $haul->id, 'warna' => $warna],
                ['nama' => $nama, 'cakupan_asal' => $cakupan, 'dasar_resmi' => '[VERIFIKASI] salin dari edaran resmi haul berjalan']
            );
        }

        return $hasil;
    }

    /** @param array<string, ZonaStiker> $stiker */
    private function kantongParkir(Haul $haul, array $stiker): void
    {
        $daftar = [
            ['KP-01', 'Kantong Parkir Demo Biru', 'biru', -3.4210, 114.8503, 120, 400, 900, 1.2, true],
            ['KP-02', 'Kantong Parkir Demo Merah', 'merah', -3.4267, 114.8562, 80, 350, 1200, 2.4, true],
            ['KP-03', 'Kantong Parkir Demo Kuning', 'kuning', -3.4310, 114.8516, 40, 200, 700, 3.1, false],
        ];
        foreach ($daftar as [$kode, $nama, $warna, $lat, $lng, $bus, $r4, $r2, $jarak, $shuttle]) {
            KantongParkir::updateOrCreate(
                ['haul_id' => $haul->id, 'kode' => $kode],
                [
                    'nama' => $nama,
                    'zona_stiker_id' => $stiker[$warna]->id,
                    'titik' => KantongParkir::titikDariLatLng($lat, $lng),
                    'kap_bus' => $bus, 'kap_r4' => $r4, 'kap_r2' => $r2,
                    'jarak_km' => $jarak, 'shuttle' => $shuttle,
                ]
            );
        }
    }

    private function akun(Haul $haul): void
    {
        $zona = ZonaKoordinasi::where('haul_id', $haul->id)->orderBy('nomor')->first();
        $zonaLain = ZonaKoordinasi::where('haul_id', $haul->id)->orderByDesc('nomor')->first();
        $mitra = Organisasi::updateOrCreate(['nama' => 'Satlantas Polres Banjar'], ['jenis' => 'mitra']);

        $akun = [
            ['admin', 'admin', 'Admin Tim Induk', [], null, null],
            ['koordinator', 'koord1', 'Koordinator '.$zona?->nama, [], null, $zona?->id],
            ['koordinator', 'koord2', 'Koordinator '.$zonaLain?->nama, [], null, $zonaLain?->id],
            ['koordinator', 'koordmitra', 'Koordinator Satlantas', [], $mitra->id, null],
            ['petugas', 'parkir1', 'Petugas Gerbang KP', ['parkir'], null, null],
            ['petugas', 'dapur1', 'Petugas Dapur', ['dapur'], null, null],
            ['relawan', 'relawan1', 'Relawan Demo', [], null, null],
        ];

        foreach ($akun as [$peran, $username, $nama, $modul, $organisasiId, $zonaId]) {
            Pengguna::updateOrCreate(
                ['username' => $username],
                [
                    'nama' => $nama,
                    'peran' => $peran,
                    'modul' => $modul,
                    'organisasi_id' => $organisasiId,
                    'zona_koordinasi_id' => $zonaId,
                    'password' => self::SANDI,
                    'aktif' => true,
                ]
            );
        }

        $this->command?->info(sprintf(
            'Demo: %d akun, 3 zona stiker, 3 KP, haul ke-%d fase %s. Posko contoh: %s.',
            count($akun), $haul->ke, $haul->fase_aktif, Posko::value('nama') ?? '-'
        ));
    }
}
