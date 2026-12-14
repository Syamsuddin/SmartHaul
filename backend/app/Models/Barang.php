<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Illuminate\Database\Eloquent\Model;

/** Barang logistik; stok_cache adalah PROYEKSI dari mutasi_logistik (docs/16). */
class Barang extends Model
{
    use BerkunciUuid;

    protected $table = 'barang';

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['aktif' => 'boolean', 'kebutuhan' => 'float', 'ambang_min' => 'float', 'stok_cache' => 'float'];
    }

    public function diBawahAmbang(): bool
    {
        return $this->ambang_min !== null && $this->stok_cache < $this->ambang_min;
    }
}
