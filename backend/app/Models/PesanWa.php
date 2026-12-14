<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Carbon\CarbonImmutable;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/**
 * Pesan WhatsApp masuk + draf AI (docs/07 § Laporan & AI).
 *
 * `dari_hp` dan `isi` adalah data pribadi: nomor disamarkan di API dan tidak
 * pernah ikut ke log maupun ke Claude (docs/21 § Data pribadi).
 *
 * @property-read array<string, mixed>|null $draf_ai
 * @property-read CarbonImmutable|null $diterima_at
 * @property-read CarbonImmutable|null $dibalas_at
 */
class PesanWa extends Model
{
    use BerkunciUuid;

    protected $table = 'pesan_wa';

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return [
            'draf_ai' => 'array',
            'keyakinan_ai' => 'float',
            'diterima_at' => 'immutable_datetime',
            'dibalas_at' => 'immutable_datetime',
        ];
    }

    /** @return BelongsTo<Laporan, $this> */
    public function laporan(): BelongsTo
    {
        return $this->belongsTo(Laporan::class);
    }
}
