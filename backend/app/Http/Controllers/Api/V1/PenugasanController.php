<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\Penugasan\CatatCheckin;
use App\Actions\Penugasan\SimpanPenugasan;
use App\Http\Controllers\Controller;
use App\Http\Requests\Penugasan\CheckinRequest;
use App\Http\Requests\Penugasan\SimpanPenugasanRequest;
use App\Http\Resources\PenugasanResource;
use App\Models\Haul;
use App\Models\Penugasan;
use App\Support\Kejadian;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class PenugasanController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $this->authorize('viewAny', Penugasan::class);

        $data = $request->validate([
            'haul_id' => ['nullable', 'uuid', 'exists:haul,id'],
            'relawan_id' => ['nullable', 'uuid'],
            'posko_id' => ['nullable', 'uuid'],
            'per_page' => ['nullable', 'integer', 'between:1,100'],
        ]);

        $penugasan = Penugasan::query()->dalamLingkup($request->user())
            ->with(['relawan', 'posko', 'subposko'])
            ->where('haul_id', $data['haul_id'] ?? Haul::aktif()?->id)
            ->when($data['relawan_id'] ?? null, fn ($q, $r) => $q->where('relawan_id', $r))
            ->when($data['posko_id'] ?? null, fn ($q, $p) => $q->where('posko_id', $p))
            ->orderByDesc('created_at')
            ->paginate($data['per_page'] ?? 25);

        return $this->halaman($penugasan, PenugasanResource::class);
    }

    public function store(SimpanPenugasanRequest $request, SimpanPenugasan $simpan): JsonResponse
    {
        $this->authorize('create', Penugasan::class);

        $penugasan = $simpan($request->validated(), null, $request->user());

        return response()->json(new PenugasanResource($penugasan->load(['relawan', 'posko', 'subposko'])), 201);
    }

    public function update(SimpanPenugasanRequest $request, Penugasan $penugasan, SimpanPenugasan $simpan): JsonResponse
    {
        $this->authorize('update', $penugasan);

        $diperbarui = $simpan($request->validated(), $penugasan, $request->user());

        return response()->json(new PenugasanResource($diperbarui->load(['relawan', 'posko', 'subposko'])));
    }

    public function checkin(CheckinRequest $request, CatatCheckin $catat): JsonResponse
    {
        $this->authorize('checkin', Penugasan::class);

        $hasil = $catat($request->validated());

        return response()->json(
            new PenugasanResource($hasil['model']->load(['relawan', 'posko', 'subposko'])),
            $hasil['status'] === Kejadian::DITERIMA ? 201 : 200,
        );
    }
}
