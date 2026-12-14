<?php

namespace App\Models\Concerns;

use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\DB;

/**
 * Baca/tulis kolom geometry PostGIS sebagai GeoJSON [lng, lat] (docs/07, docs/16 jebakan urutan koordinat).
 * Konversi hanya di sini agar tidak tersebar ke Action/Resource.
 *
 * @mixin Model
 */
trait PunyaGeometri
{
    /** @return list<string> nama kolom geometry pada tabel ini */
    abstract public function kolomGeometri(): array;

    /**
     * Pilih kolom biasa + geometry sebagai GeoJSON.
     *
     * @param  Builder<static>  $q
     * @return Builder<static>
     */
    public function scopeDenganGeometri(Builder $q): Builder
    {
        $pilih = [$this->getTable().'.*'];
        foreach ($this->kolomGeometri() as $kolom) {
            $pilih[] = DB::raw("ST_AsGeoJSON({$this->getTable()}.{$kolom}) as {$kolom}_geojson");
        }

        return $q->select($pilih);
    }

    /** Muat ulang model ini beserta kolom geometry sebagai GeoJSON. */
    public function muatGeometri(): static
    {
        return static::query()->denganGeometri()->whereKey($this->getKey())->firstOrFail();
    }

    /**
     * GeoJSON geometry dari kolom yang sudah dipilih scopeDenganGeometri.
     *
     * @return array<string, mixed>|null
     */
    public function geometri(string $kolom = 'geom'): ?array
    {
        $mentah = $this->getAttribute($kolom.'_geojson');

        return $mentah ? json_decode($mentah, true) : null;
    }

    /**
     * Ekspresi SQL untuk menyimpan GeoJSON point/line/polygon ke kolom geometry.
     *
     * @param  array<string, mixed>|null  $geojson
     */
    public static function dariGeoJson(?array $geojson): mixed
    {
        if ($geojson === null) {
            return null;
        }

        return DB::raw("ST_SetSRID(ST_GeomFromGeoJSON('".str_replace("'", "''", json_encode($geojson))."'), 4326)");
    }

    /** Titik dari lat/lng terpisah (sumber impor CSV Tim Induk memakai latitude,longitude). */
    public static function titikDariLatLng(float $lat, float $lng): mixed
    {
        return DB::raw(sprintf('ST_SetSRID(ST_MakePoint(%.8F, %.8F), 4326)', $lng, $lat));
    }
}
