<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\Sync\AmbilPerubahan;
use App\Actions\Sync\TerimaKejadian;
use App\Http\Controllers\Controller;
use App\Http\Requests\Sync\PushRequest;
use App\Http\Resources\HaulResource;
use App\Http\Resources\KantongParkirResource;
use App\Http\Resources\PenugasanResource;
use App\Http\Resources\PoskoResource;
use App\Http\Resources\SubposkoResource;
use App\Http\Resources\ZonaStikerResource;
use App\Models\Haul;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;

class SyncController extends Controller
{
    public function push(PushRequest $request, TerimaKejadian $terima): JsonResponse
    {
        $hasil = $terima($request->user(), $request->string('perangkat_id'), $request->array('item'));

        return response()->json(['hasil' => $hasil, 'server_time' => now()->toIso8601String()]);
    }

    public function pull(Request $request, AmbilPerubahan $ambil): JsonResponse
    {
        $data = $request->validate([
            'sejak' => ['required', 'date'],
            'haul_id' => ['nullable', 'uuid'],
        ]);

        $haul = isset($data['haul_id']) ? Haul::find($data['haul_id']) : null;
        $hasil = $ambil($request->user(), Carbon::parse($data['sejak']), $haul);

        return response()->json([
            'server_time' => $hasil['server_time'],
            'haul' => $hasil['haul'] ? new HaulResource($hasil['haul']) : null,
            'penugasan' => PenugasanResource::collection($hasil['penugasan']),
            'kantong_parkir' => KantongParkirResource::collection($hasil['kantong_parkir']),
            'zona_stiker' => ZonaStikerResource::collection($hasil['zona_stiker']),
            'posko' => PoskoResource::collection($hasil['posko']),
            'subposko' => SubposkoResource::collection($hasil['subposko']),
            'dihapus' => [],
        ]);
    }
}
