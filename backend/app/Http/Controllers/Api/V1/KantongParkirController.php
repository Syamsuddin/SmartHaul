<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\Parkir\CatatMutasiParkir;
use App\Actions\Parkir\RekapKendaraan;
use App\Http\Controllers\Controller;
use App\Http\Requests\Parkir\MutasiParkirRequest;
use App\Http\Requests\Parkir\SimpanKantongParkirRequest;
use App\Http\Resources\KantongParkirResource;
use App\Models\Haul;
use App\Models\KantongParkir;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class KantongParkirController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $this->authorize('viewAny', KantongParkir::class);

        $data = $request->validate([
            'haul_id' => ['nullable', 'uuid'],
            'zona_stiker_id' => ['nullable', 'uuid'],
        ]);
        $haul = isset($data['haul_id']) ? Haul::find($data['haul_id']) : Haul::aktif();

        $kp = KantongParkir::query()->denganGeometri()
            ->when($haul, fn ($q) => $q->where('haul_id', $haul->id))
            ->when($data['zona_stiker_id'] ?? null, fn ($q, $z) => $q->where('zona_stiker_id', $z))
            ->orderBy('kode')->get();

        return response()->json(['data' => KantongParkirResource::collection($kp)]);
    }

    public function store(SimpanKantongParkirRequest $request): JsonResponse
    {
        $this->authorize('create', KantongParkir::class);

        $kp = KantongParkir::create($this->atribut($request->validated()));

        return response()->json(new KantongParkirResource($kp->muatGeometri()), 201);
    }

    public function update(SimpanKantongParkirRequest $request, KantongParkir $kantong_parkir): JsonResponse
    {
        $this->authorize('update', $kantong_parkir);

        $kantong_parkir->update($this->atribut($request->validated()));

        return response()->json(new KantongParkirResource($kantong_parkir->muatGeometri()));
    }

    public function mutasi(MutasiParkirRequest $request, KantongParkir $kantong_parkir, CatatMutasiParkir $catat): JsonResponse
    {
        $this->authorize('catatMutasi', $kantong_parkir);

        $hasil = $catat($kantong_parkir, $request->validated(), $request->user());

        return response()->json(
            new KantongParkirResource($kantong_parkir->muatGeometri()),
            $hasil['status'] === 'diterima' ? 201 : 200,
        );
    }

    public function rekap(Request $request, RekapKendaraan $rekap): JsonResponse
    {
        $this->authorize('rekap', KantongParkir::class);

        $data = $request->validate([
            'haul_id' => ['nullable', 'uuid'],
            'fase' => ['nullable', 'in:kedatangan,kepulangan'],
            'kelompok' => ['nullable', 'in:zona_stiker,kantong_parkir,jam'],
        ]);

        return response()->json(['data' => $rekap(
            isset($data['haul_id']) ? Haul::find($data['haul_id']) : null,
            $data['fase'] ?? null,
            $data['kelompok'] ?? 'zona_stiker',
        )]);
    }

    /**
     * @param  array<string, mixed>  $data
     * @return array<string, mixed>
     */
    private function atribut(array $data): array
    {
        $kapasitas = $data['kapasitas'] ?? [];
        unset($data['kapasitas']);

        if (isset($data['titik'])) {
            $data['titik'] = KantongParkir::dariGeoJson($data['titik']);
        }

        return $data + array_filter([
            'kap_bus' => $kapasitas['bus'] ?? null,
            'kap_r4' => $kapasitas['r4'] ?? null,
            'kap_r2' => $kapasitas['r2'] ?? null,
        ], fn ($v) => $v !== null);
    }
}
