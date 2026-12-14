<?php

namespace App\Exports;

use Maatwebsite\Excel\Concerns\FromArray;
use Maatwebsite\Excel\Concerns\ShouldAutoSize;
use Maatwebsite\Excel\Concerns\WithHeadings;
use Maatwebsite\Excel\Concerns\WithTitle;

/**
 * Satu sheet rekap untuk satu kelompok (docs/06 § Rekap, F-11).
 *
 * Judul kolom berbahasa Indonesia dan apa adanya: berkas ini dibuka orang, bukan
 * mesin, dan kolom bernama `relawan_aktif` memaksa pembacanya menebak.
 */
class RekapExport implements FromArray, ShouldAutoSize, WithHeadings, WithTitle
{
    private const KOLOM = [
        'kunci' => 'ID',
        'label' => 'Nama',
        'relawan_aktif' => 'Relawan aktif',
        'relawan_calon' => 'Relawan calon',
        'posko' => 'Posko',
        'subposko' => 'Subposko',
        'penugasan_aktif' => 'Penugasan aktif',
        'checkin' => 'Check-in',
        'laporan_selesai' => 'Laporan selesai',
        'barang_di_bawah_ambang' => 'Barang di bawah ambang',
        'porsi_salur' => 'Porsi disalurkan',
    ];

    /** @param list<array<string, mixed>> $baris */
    public function __construct(
        private readonly array $baris,
        private readonly string $kelompok,
    ) {}

    /** @return list<list<mixed>> */
    public function array(): array
    {
        return array_map(
            fn (array $satu) => array_map(fn (string $kunci) => $satu[$kunci] ?? null, array_keys(self::KOLOM)),
            $this->baris,
        );
    }

    /** @return list<string> */
    public function headings(): array
    {
        return array_values(self::KOLOM);
    }

    public function title(): string
    {
        return match ($this->kelompok) {
            'posko' => 'Per posko',
            'organisasi' => 'Per organisasi',
            default => 'Per zona koordinasi',
        };
    }
}
