<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Carbon\CarbonImmutable;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;

/**
 * Rute resmi per fase dan zona stiker (docs/04 § Lalu lintas).
 *
 * SmartHaul bukan penentu rute: ia menayangkan hasil rapat pihak berwenang, jadi
 * setiap rute membawa `dasar_resmi` dan masa berlaku.
 *
 * @property-read CarbonImmutable|null $berlaku_mulai
 * @property-read CarbonImmutable|null $berlaku_selesai
 * @property-read array<array-key, string> $kp_tujuan
 */
class Rute extends Model
{
    use BerkunciUuid;

    protected $table = 'rute';

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return [
            'kp_tujuan' => 'array',
            'berlaku_mulai' => 'immutable_datetime',
            'berlaku_selesai' => 'immutable_datetime',
        ];
    }

    /** @return BelongsTo<ZonaStiker, $this> */
    public function zonaStiker(): BelongsTo
    {
        return $this->belongsTo(ZonaStiker::class);
    }

    /**
     * Ruas penyusun rute, terurut. `urutan` dan `arah` ada di tabel pivot karena
     * arah melekat pada pemakaian jalur dalam rute, bukan pada jalurnya (docs/04).
     *
     * @return BelongsToMany<Jalur, $this>
     */
    public function jalur(): BelongsToMany
    {
        return $this->belongsToMany(Jalur::class, 'rute_jalur')
            ->withPivot(['urutan', 'arah'])
            ->orderBy('rute_jalur.urutan');
    }

    /**
     * Rute yang berlaku pada satu saat; batas kosong berarti tak dibatasi.
     *
     * @param  Builder<static>  $q
     * @return Builder<static>
     */
    public function scopeBerlaku(Builder $q, ?CarbonImmutable $pada = null): Builder
    {
        $pada ??= CarbonImmutable::now();

        return $q->where(fn ($w) => $w->whereNull('berlaku_mulai')->orWhere('berlaku_mulai', '<=', $pada))
            ->where(fn ($w) => $w->whereNull('berlaku_selesai')->orWhere('berlaku_selesai', '>=', $pada));
    }
}
