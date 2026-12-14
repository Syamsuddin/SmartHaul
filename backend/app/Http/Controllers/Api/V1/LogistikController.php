<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\Logistik\CatatMutasiLogistik;
use App\Http\Controllers\Controller;
use App\Http\Requests\Logistik\MutasiLogistikRequest;
use App\Http\Requests\Logistik\SimpanBarangRequest;
use App\Http\Resources\BarangResource;
use App\Http\Resources\MutasiLogistikResource;
use App\Models\Barang;
use App\Models\Haul;
use App\Models\MutasiLogistik;
use App\Support\Kejadian;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/** Logistik: barang, ambang, dan mutasi gudang (F-02). */
class LogistikController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $this->authorize('viewAny', Barang::class);

        $data = $request->validate([
            'haul_id' => ['nullable', 'uuid'],
            'organisasi_id' => ['nullable', 'uuid'],
            'q' => ['nullable', 'string', 'max:100'],
            'per_page' => ['nullable', 'integer', 'between:1,100'],
        ]);
        $haul = isset($data['haul_id']) ? Haul::find($data['haul_id']) : Haul::aktif();

        $barang = Barang::query()
            ->when($haul, fn ($q) => $q->where('haul_id', $haul->id))
            ->when($data['organisasi_id'] ?? null, fn ($q, $o) => $q->where('organisasi_id', $o))
            ->when($data['q'] ?? null, fn ($q, $cari) => $q->where('nama', 'ilike', '%'.$cari.'%'))
            ->orderBy('nama')
            ->paginate($data['per_page'] ?? 25);

        return $this->halaman($barang, BarangResource::class);
    }

    public function store(SimpanBarangRequest $request): JsonResponse
    {
        $this->authorize('create', Barang::class);

        $atribut = $request->validated() + ['haul_id' => Haul::aktif()?->id];

        return response()->json(new BarangResource(Barang::create($atribut)), 201);
    }

    public function update(SimpanBarangRequest $request, Barang $barang): JsonResponse
    {
        $this->authorize('update', $barang);

        $barang->update($request->validated());

        return response()->json(new BarangResource($barang->refresh()));
    }

    public function mutasiIndex(Request $request): JsonResponse
    {
        $this->authorize('viewAny', Barang::class);

        $data = $request->validate([
            'barang_id' => ['nullable', 'uuid'],
            'per_page' => ['nullable', 'integer', 'between:1,100'],
        ]);

        $mutasi = MutasiLogistik::query()
            ->when($data['barang_id'] ?? null, fn ($q, $b) => $q->where('barang_id', $b))
            ->orderByDesc('waktu')
            ->paginate($data['per_page'] ?? 25);

        return $this->halaman($mutasi, MutasiLogistikResource::class);
    }

    public function mutasiStore(MutasiLogistikRequest $request, CatatMutasiLogistik $catat): JsonResponse
    {
        $this->authorize('catatMutasi', Barang::class);

        $data = $request->validated();
        $barang = Barang::where('aktif', true)->findOrFail($data['barang_id']);

        $hasil = $catat($barang, $data, $request->user());
        $mutasi = MutasiLogistik::findOrFail($hasil['model']->id);

        return response()->json(
            new MutasiLogistikResource($mutasi),
            $hasil['status'] === Kejadian::DITERIMA ? 201 : 200,
        );
    }
}
