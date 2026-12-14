<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/** Master desa/kelurahan (docs/07 § ref_desa_kelurahan). */
class RefDesaKelurahan extends Model
{
    use BerkunciUuid;

    protected $table = 'ref_desa_kelurahan';

    protected $guarded = ['id'];

    /** @return BelongsTo<RefKecamatan, $this> */
    public function kecamatan(): BelongsTo
    {
        return $this->belongsTo(RefKecamatan::class, 'ref_kecamatan_id');
    }
}
