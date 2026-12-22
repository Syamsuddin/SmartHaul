<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\Struktur\BuatPengguna;
use App\Actions\Struktur\UbahPengguna;
use App\Http\Controllers\Controller;
use App\Http\Requests\Pengguna\SimpanPenggunaRequest;
use App\Http\Resources\PenggunaResource;
use App\Models\Pengguna;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/** Akun & peran (F-16). Admin semua; koordinator hanya petugas/relawan lingkupnya. */
class PenggunaController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $this->authorize('viewAny', Pengguna::class);

        $data = $request->validate([
            'q' => ['nullable', 'string', 'max:100'],
            'per_page' => ['nullable', 'integer', 'between:1,100'],
        ]);

        $pengguna = Pengguna::query()->dalamLingkup($request->user())
            ->when($data['q'] ?? null, fn ($q, $c) => $q->where(
                fn ($s) => $s->where('nama', 'ilike', '%'.$c.'%')->orWhere('username', 'ilike', '%'.$c.'%'),
            ))
            ->orderBy('nama')->paginate($data['per_page'] ?? 25);

        return $this->halaman($pengguna, PenggunaResource::class);
    }

    public function store(SimpanPenggunaRequest $request, BuatPengguna $buat): JsonResponse
    {
        $this->authorize('create', Pengguna::class);

        $pengguna = $buat($request->validated(), $request->user(), $request->ip());

        return response()->json(new PenggunaResource($pengguna), 201);
    }

    public function update(SimpanPenggunaRequest $request, Pengguna $pengguna, UbahPengguna $ubah): JsonResponse
    {
        $this->authorize('update', $pengguna);

        return response()->json(new PenggunaResource($ubah($pengguna, $request->validated(), $request->user(), $request->ip())));
    }
}
