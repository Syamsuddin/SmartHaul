<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use App\Http\Requests\Ai\SimpanDataHistorisRequest;
use App\Http\Resources\DataHistorisResource;
use App\Models\DataHistoris;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Http\Response;

/** Angka haul terdahulu, bahan prediksi (F-14). POST/PATCH tanpa badan respons (kontrak). */
class DataHistorisController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $this->authorize('viewAny', DataHistoris::class);

        $data = $request->validate(['haul_id' => ['nullable', 'uuid']]);

        $historis = DataHistoris::query()
            ->when($data['haul_id'] ?? null, fn ($q, $h) => $q->where('haul_id', $h))
            ->orderBy('metrik')->get();

        return response()->json(['data' => DataHistorisResource::collection($historis)]);
    }

    public function store(SimpanDataHistorisRequest $request): Response
    {
        $this->authorize('create', DataHistoris::class);

        DataHistoris::create($request->validated());

        return response('', 201);
    }

    public function update(SimpanDataHistorisRequest $request, DataHistoris $dataHistoris): Response
    {
        $this->authorize('update', DataHistoris::class);

        $dataHistoris->update($request->validated());

        return response('', 200);
    }
}
