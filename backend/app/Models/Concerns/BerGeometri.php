<?php

namespace App\Models\Concerns;

/**
 * Model yang menyimpan kolom geometry PostGIS. Dipakai agar kemampuan ini
 * terlihat oleh analisis statis, bukan hanya lewat trait (docs/12).
 */
interface BerGeometri
{
    /** @return list<string> nama kolom geometry pada tabel ini */
    public function kolomGeometri(): array;

    /** @return array<string, mixed>|null GeoJSON geometry */
    public function geometri(string $kolom = 'geom'): ?array;
}
