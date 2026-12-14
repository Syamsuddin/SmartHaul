<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\Relawan\AmbilDokumen;
use App\Actions\Relawan\DaftarkanRelawan;
use App\Actions\Relawan\ImporRelawan;
use App\Actions\Relawan\TerbitkanKartu;
use App\Actions\Relawan\UbahRelawan;
use App\Actions\Relawan\VerifikasiRelawan;
use App\Http\Controllers\Controller;
use App\Http\Requests\Relawan\ImporRelawanRequest;
use App\Http\Requests\Relawan\SimpanRelawanRequest;
use App\Http\Requests\Relawan\VerifikasiRelawanRequest;
use App\Http\Resources\RelawanResource;
use App\Models\Relawan;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Http\Response;

class RelawanController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $this->authorize('viewAny', Relawan::class);

        $data = $request->validate([
            'status_keanggotaan' => ['nullable', 'in:calon,aktif,nonaktif,ditolak'],
            'posko_id' => ['nullable', 'uuid'],
            'q' => ['nullable', 'string', 'max:100'],
            'per_page' => ['nullable', 'integer', 'between:1,100'],
        ]);

        $relawan = Relawan::query()->dalamLingkup($request->user())
            ->with('penugasanAktif')
            ->when($data['status_keanggotaan'] ?? null, fn ($q, $s) => $q->where('status_keanggotaan', $s))
            ->when($data['posko_id'] ?? null, fn ($q, $p) => $q->whereHas('penugasan', fn ($s) => $s->where('posko_id', $p)))
            ->when($data['q'] ?? null, fn ($q, $cari) => $q->where('nama_lengkap', 'ilike', '%'.$cari.'%'))
            ->orderBy('nama_lengkap')
            ->paginate($data['per_page'] ?? 25);

        return $this->halaman($relawan, RelawanResource::class);
    }

    public function store(SimpanRelawanRequest $request, DaftarkanRelawan $daftar): JsonResponse
    {
        $this->authorize('create', Relawan::class);

        $relawan = $daftar($request->validated(), $request->user());

        return response()->json(new RelawanResource($relawan), 201);
    }

    public function update(SimpanRelawanRequest $request, Relawan $relawan, UbahRelawan $ubah): JsonResponse
    {
        $this->authorize('update', $relawan);

        return response()->json(new RelawanResource($ubah($relawan, $request->validated())));
    }

    public function verifikasi(VerifikasiRelawanRequest $request, Relawan $relawan, VerifikasiRelawan $verifikasi): JsonResponse
    {
        $this->authorize('verifikasi', $relawan);

        $data = $request->validated();

        return response()->json(new RelawanResource(
            $verifikasi($relawan, $data['keputusan'], $data['catatan'] ?? null, $request->user()),
        ));
    }

    public function impor(ImporRelawanRequest $request, ImporRelawan $impor): JsonResponse
    {
        $this->authorize('impor', Relawan::class);

        return response()->json($impor($request->file('berkas'), $request->user()), 202);
    }

    public function kartu(Request $request, Relawan $relawan, TerbitkanKartu $terbitkan): Response
    {
        $this->authorize('kartu', $relawan);

        return response($terbitkan($relawan), 200, [
            'Content-Type' => 'application/pdf',
            'Content-Disposition' => 'inline; filename="kartu-relawan-'.$relawan->id.'.pdf"',
        ]);
    }

    public function dokumen(Request $request, Relawan $relawan, string $jenis, AmbilDokumen $ambil): Response
    {
        $this->authorize('dokumen', $relawan);

        $berkas = $ambil($relawan, $jenis, $request->user());

        return response($berkas['isi'], 200, [
            'Content-Type' => $berkas['mime'],
            'Cache-Control' => 'private, no-store',
        ]);
    }
}
