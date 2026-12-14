<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\Dapur\CatatProduksiDapur;
use App\Http\Controllers\Controller;
use App\Http\Requests\Dapur\ProduksiDapurRequest;
use App\Http\Requests\Dapur\SimpanDapurRequest;
use App\Http\Resources\DapurResource;
use App\Models\Dapur;
use App\Models\Haul;
use App\Support\Kejadian;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/** Dapur umum dan produksinya (F-04). */
class DapurController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $this->authorize('viewAny', Dapur::class);

        $data = $request->validate(['haul_id' => ['nullable', 'uuid']]);
        $haul = isset($data['haul_id']) ? Haul::find($data['haul_id']) : Haul::aktif();

        $dapur = Dapur::query()->denganGeometri()
            ->when($haul, fn ($q) => $q->where('haul_id', $haul->id))
            ->orderBy('nama')->get();

        return response()->json(['data' => DapurResource::collection($dapur)]);
    }

    public function store(SimpanDapurRequest $request): JsonResponse
    {
        $this->authorize('create', Dapur::class);

        $dapur = Dapur::create($this->atribut($request->validated()));

        return response()->json(new DapurResource($dapur->muatGeometri()), 201);
    }

    public function update(SimpanDapurRequest $request, Dapur $dapur): JsonResponse
    {
        $this->authorize('update', Dapur::class);

        $dapur->update($this->atribut($request->validated()));

        return response()->json(new DapurResource($dapur->muatGeometri()));
    }

    public function produksi(ProduksiDapurRequest $request, Dapur $dapur, CatatProduksiDapur $catat): JsonResponse
    {
        $this->authorize('catatProduksi', Dapur::class);

        $hasil = $catat($dapur, $request->validated(), $request->user());

        return response()->json(
            new DapurResource($dapur->muatGeometri()),
            $hasil['status'] === Kejadian::DITERIMA ? 201 : 200,
        );
    }

    /**
     * @param  array<string, mixed>  $data
     * @return array<string, mixed>
     */
    private function atribut(array $data): array
    {
        if (isset($data['geom'])) {
            $data['geom'] = Dapur::dariGeoJson($data['geom']);
        }

        return $data + ['haul_id' => Haul::aktif()?->id];
    }
}
