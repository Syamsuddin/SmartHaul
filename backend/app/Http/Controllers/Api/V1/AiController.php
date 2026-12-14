<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\Ai\MintaRingkasan;
use App\Exceptions\GalatDomain;
use App\Http\Controllers\Controller;
use App\Http\Requests\Ai\MintaRingkasanRequest;
use App\Http\Resources\PrediksiResource;
use App\Http\Resources\RingkasanAiResource;
use App\Jobs\HitungPrediksiHaul;
use App\Models\Haul;
use App\Models\Prediksi;
use App\Models\RingkasanAi;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Http\Response;
use Illuminate\Support\Facades\DB;

/** Ringkasan (F-13) dan prediksi (F-14). Rute dari ../kontrak/openapi.yaml. */
class AiController extends Controller
{
    public function ringkasanIndex(Request $request): JsonResponse
    {
        $this->authorize('viewAny', RingkasanAi::class);

        $data = $request->validate(['haul_id' => ['nullable', 'uuid']]);
        $haulId = $data['haul_id'] ?? Haul::aktif()?->id;

        $ringkasan = RingkasanAi::query()
            ->dalamLingkup($request->user())
            ->when($haulId, fn ($q, $h) => $q->where('haul_id', $h))
            ->orderByDesc('dibuat_at')
            ->limit(50)
            ->get();

        return response()->json(['data' => RingkasanAiResource::collection($ringkasan)]);
    }

    public function ringkasanStore(MintaRingkasanRequest $request, MintaRingkasan $minta): JsonResponse
    {
        $this->authorize('create', RingkasanAi::class);

        $ringkasan = $minta($request->validated(), $request->user(), Haul::aktif());

        return response()->json(['id' => $ringkasan->id], 202);
    }

    public function prediksiIndex(Request $request): JsonResponse
    {
        $this->authorize('viewAny', Prediksi::class);

        $data = $request->validate(['haul_id' => ['nullable', 'uuid']]);
        $haulId = $data['haul_id'] ?? Haul::aktif()?->id;

        $prediksi = Prediksi::query()
            ->when($haulId, fn ($q, $h) => $q->where('haul_id', $h))
            ->orderBy('objek')
            ->get();

        return response()->json(['data' => PrediksiResource::collection($prediksi)]);
    }

    public function prediksiStore(Request $request): Response
    {
        $this->authorize('hitung', Prediksi::class);

        $haul = Haul::aktif();
        if ($haul === null) {
            throw GalatDomain::faseTidakAktif(null);
        }

        // Kecukupan data diperiksa SEBELUM antrean: 409 yang hanya muncul di log job
        // tidak pernah sampai ke orang yang menekan tombolnya.
        $haulTerekam = DB::table('data_historis')->where('haul_id', '!=', $haul->id)
            ->distinct()->count('haul_id');
        if ($haulTerekam < 1) {
            throw GalatDomain::dataHistorisKurang($haulTerekam);
        }

        HitungPrediksiHaul::dispatch($haul->id);

        // Badan kosong: kontrak menjanjikan 202 tanpa isi; hasilnya dibaca lewat GET.
        return response('', 202);
    }
}
