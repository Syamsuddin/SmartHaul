<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Illuminate\Database\Eloquent\Model;

/** Jejak audit (docs/07, docs/15). Tidak pernah memuat NIK/HP/isi pesan (docs/20). */
class LogAudit extends Model
{
    use BerkunciUuid;

    protected $table = 'log_audit';

    public $timestamps = false;

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['perubahan' => 'array', 'created_at' => 'immutable_datetime'];
    }

    /** @param array<string, mixed> $perubahan */
    public static function catat(string $aksi, string $entitas, ?string $entitasId = null, array $perubahan = [], ?string $penggunaId = null, ?string $ip = null): self
    {
        return static::create([
            'pengguna_id' => $penggunaId,
            'aksi' => $aksi,
            'entitas' => $entitas,
            'entitas_id' => $entitasId,
            'perubahan' => $perubahan ?: null,
            'ip' => $ip,
            'created_at' => now(),
        ]);
    }
}
