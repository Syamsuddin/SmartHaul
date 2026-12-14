<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\Komando\SusunDasbor;
use App\Actions\Komando\SusunRekap;
use App\Actions\Komando\TerbitkanPengumuman;
use App\Exports\RekapExport;
use App\Http\Controllers\Controller;
use App\Http\Requests\Komando\SimpanPengumumanRequest;
use App\Http\Requests\Komando\TerbitkanPengumumanRequest;
use App\Http\Resources\PengumumanResource;
use App\Models\Haul;
use App\Models\Pengumuman;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Maatwebsite\Excel\Facades\Excel;
use Symfony\Component\HttpFoundation\BinaryFileResponse;

/** Dasbor, rekap, dan pengumuman (F-11, F-18). */
class KomandoController extends Controller
{
    public function dasbor(Request $request, SusunDasbor $susun): JsonResponse
    {
        $this->authorize('lihatDasbor', Pengumuman::class);

        $data = $request->validate(['haul_id' => ['nullable', 'uuid', 'exists:haul,id']]);
        $haul = isset($data['haul_id']) ? Haul::find($data['haul_id']) : Haul::aktif();

        return response()->json($susun($request->user(), $haul));
    }

    public function rekap(Request $request, SusunRekap $susun): JsonResponse|BinaryFileResponse
    {
        $this->authorize('lihatDasbor', Pengumuman::class);

        $data = $request->validate([
            'haul_id' => ['nullable', 'uuid', 'exists:haul,id'],
            'kelompok' => ['nullable', 'in:'.implode(',', SusunRekap::KELOMPOK)],
            'format' => ['nullable', 'in:json,xlsx'],
        ]);

        $haul = isset($data['haul_id']) ? Haul::find($data['haul_id']) : Haul::aktif();
        $kelompok = $data['kelompok'] ?? 'zona_koordinasi';
        $rekap = $susun($request->user(), $haul, $kelompok);

        if (($data['format'] ?? 'json') === 'xlsx') {
            return Excel::download(
                new RekapExport($rekap['baris'], $kelompok),
                'rekap-'.$kelompok.'-'.now()->format('Ymd-Hi').'.xlsx',
            );
        }

        return response()->json($rekap);
    }

    public function pengumumanIndex(Request $request): JsonResponse
    {
        $this->authorize('viewAny', Pengumuman::class);

        $data = $request->validate([
            'status' => ['nullable', 'in:draf,terbit,dicabut'],
            'per_page' => ['nullable', 'integer', 'between:1,100'],
        ]);

        $pengumuman = Pengumuman::query()->dalamLingkup($request->user())
            ->when($data['status'] ?? null, fn ($q, $s) => $q->where('status', $s))
            ->orderByDesc('created_at')
            ->paginate($data['per_page'] ?? 25);

        return $this->halaman($pengumuman, PengumumanResource::class);
    }

    public function pengumumanStore(SimpanPengumumanRequest $request): JsonResponse
    {
        $pengumuman = Pengumuman::create($request->validated() + [
            'haul_id' => Haul::aktif()?->id,
            'pengguna_id' => $request->user()->id,
            'status' => 'draf',
        ]);

        return response()->json(new PengumumanResource($pengumuman), 201);
    }

    public function pengumumanUpdate(SimpanPengumumanRequest $request, Pengumuman $pengumuman): JsonResponse
    {
        $pengumuman->update($request->validated());

        return response()->json(new PengumumanResource($pengumuman->refresh()));
    }

    public function terbitkan(
        TerbitkanPengumumanRequest $request,
        Pengumuman $pengumuman,
        TerbitkanPengumuman $terbitkan,
    ): JsonResponse {
        $this->authorize('terbitkan', $pengumuman);

        $terbit = $terbitkan($pengumuman, (bool) $request->validated()['konfirmasi'], $request->user());

        return response()->json(new PengumumanResource($terbit));
    }
}
