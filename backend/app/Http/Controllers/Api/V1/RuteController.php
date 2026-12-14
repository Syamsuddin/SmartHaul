<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\LaluLintas\SusunJalurRute;
use App\Http\Controllers\Controller;
use App\Http\Requests\LaluLintas\SimpanRuteRequest;
use App\Http\Requests\LaluLintas\SusunJalurRuteRequest;
use App\Http\Resources\RuteResource;
use App\Models\Haul;
use App\Models\Rute;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/** Rute resmi per fase & zona stiker (F-05). */
class RuteController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $this->authorize('viewAny', Rute::class);

        $data = $request->validate([
            'haul_id' => ['nullable', 'uuid'],
            'fase' => ['nullable', 'in:kedatangan,kepulangan'],
            'zona_stiker_id' => ['nullable', 'uuid'],
        ]);
        $haul = isset($data['haul_id']) ? Haul::find($data['haul_id']) : Haul::aktif();

        $rute = Rute::query()->with('jalur')
            ->when($haul, fn ($q) => $q->where('haul_id', $haul->id))
            ->when($data['fase'] ?? null, fn ($q, $f) => $q->where('fase', $f))
            ->when($data['zona_stiker_id'] ?? null, fn ($q, $z) => $q->where('zona_stiker_id', $z))
            ->orderBy('kode')->get();

        return response()->json(['data' => RuteResource::collection($rute)]);
    }

    public function store(SimpanRuteRequest $request): JsonResponse
    {
        $this->authorize('create', Rute::class);

        $rute = Rute::create($request->validated());

        return response()->json(new RuteResource($rute->load('jalur')), 201);
    }

    public function update(SimpanRuteRequest $request, Rute $rute): JsonResponse
    {
        $this->authorize('update', $rute);

        $rute->update($request->validated());

        return response()->json(new RuteResource($rute->refresh()->load('jalur')));
    }

    public function jalur(SusunJalurRuteRequest $request, Rute $rute, SusunJalurRute $susun): JsonResponse
    {
        $this->authorize('susunJalur', $rute);

        $tersusun = $susun($rute, $request->validated()['jalur']);

        return response()->json(new RuteResource($tersusun->load('jalur')));
    }
}
