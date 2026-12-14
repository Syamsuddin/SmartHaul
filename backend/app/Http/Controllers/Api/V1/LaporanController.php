<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\Laporan\BuatLaporan;
use App\Actions\Laporan\TugaskanLaporan;
use App\Actions\Laporan\UbahLaporan;
use App\Http\Controllers\Controller;
use App\Http\Requests\Laporan\BuatLaporanRequest;
use App\Http\Requests\Laporan\TugaskanLaporanRequest;
use App\Http\Requests\Laporan\UbahLaporanRequest;
use App\Http\Resources\LaporanResource;
use App\Models\Laporan;
use App\Support\Kejadian;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class LaporanController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $this->authorize('viewAny', Laporan::class);

        $data = $request->validate([
            'haul_id' => ['nullable', 'uuid'],
            'jenis' => ['nullable', 'in:anak_hilang,barang_hilang,medis,insiden,kemacetan,lainnya'],
            'status' => ['nullable', 'in:baru,ditugaskan,ditangani,selesai,diarsipkan'],
            'per_page' => ['nullable', 'integer', 'between:1,100'],
        ]);

        $laporan = Laporan::query()->denganGeometri()->dalamLingkup($request->user())
            ->when($data['haul_id'] ?? null, fn ($q, $h) => $q->where('haul_id', $h))
            ->when($data['jenis'] ?? null, fn ($q, $j) => $q->where('jenis', $j))
            ->when($data['status'] ?? null, fn ($q, $s) => $q->where('status', $s))
            ->orderByDesc('dibuat_at')
            ->paginate($data['per_page'] ?? 25);

        return $this->halaman($laporan, LaporanResource::class);
    }

    public function store(BuatLaporanRequest $request, BuatLaporan $buat): JsonResponse
    {
        $this->authorize('create', Laporan::class);

        $hasil = $buat($request->validated(), $request->user());
        $laporan = $hasil['status'] === Kejadian::DITERIMA
            ? $hasil['model']
            : Laporan::query()->denganGeometri()->whereKey($hasil['model']->id)->firstOrFail();

        return response()->json(
            new LaporanResource($laporan),
            $hasil['status'] === Kejadian::DITERIMA ? 201 : 200,
        );
    }

    public function update(UbahLaporanRequest $request, Laporan $laporan, UbahLaporan $ubah): JsonResponse
    {
        $this->authorize('update', $laporan);

        return response()->json(new LaporanResource($ubah($laporan, $request->validated())));
    }

    public function tugaskan(TugaskanLaporanRequest $request, Laporan $laporan, TugaskanLaporan $tugaskan): JsonResponse
    {
        $this->authorize('tugaskan', $laporan);

        $data = $request->validated();

        return response()->json(new LaporanResource(
            $tugaskan($laporan, $data['relawan_id'], $data['catatan'] ?? null),
        ));
    }
}
