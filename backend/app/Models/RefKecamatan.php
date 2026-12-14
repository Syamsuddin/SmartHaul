<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Illuminate\Database\Eloquent\Model;

/** Master kecamatan (docs/07 § ref_kecamatan). */
class RefKecamatan extends Model
{
    use BerkunciUuid;

    protected $table = 'ref_kecamatan';

    protected $guarded = ['id'];
}
