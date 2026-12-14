<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\Publik\BangunSnapshot;
use App\Http\Controllers\Controller;
use Illuminate\Http\JsonResponse;

/**
 * Endpoint publik tanpa token. Dilayani dari cache: jutaan jemaah tidak boleh
 * menyentuh basis data (docs/08). Isinya kolom tampilan saja (docs/21).
 */
class PublikController extends Controller
{
    public function snapshot(BangunSnapshot $snapshot): JsonResponse
    {
        $data = $snapshot->terakhir();
        $umur = (int) config('smarthaul.snapshot_interval_detik');

        return response()->json($data)
            ->header('Cache-Control', "public, max-age={$umur}, s-maxage=".($umur * 2));
    }
}
