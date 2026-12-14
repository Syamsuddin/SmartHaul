<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\Kebersihan\UbahFasilitas;
use App\Actions\Kesehatan\CatatKunjungan;
use App\Exceptions\GalatDomain;
use App\Http\Controllers\Controller;
use App\Http\Requests\Layanan\KunjunganRequest;
use App\Http\Requests\Layanan\SimpanFasilitasRequest;
use App\Http\Requests\Layanan\SimpanPenginapanRequest;
use App\Http\Requests\Layanan\SimpanPoskoKesehatanRequest;
use App\Http\Resources\FasilitasKebersihanResource;
use App\Http\Resources\PenginapanResource;
use App\Http\Resources\PoskoKesehatanResource;
use App\Models\FasilitasKebersihan;
use App\Models\Haul;
use App\Models\Penginapan;
use App\Models\PoskoKesehatan;
use App\Support\Kejadian;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/** Layanan jemaah: posko kesehatan, penginapan, fasilitas kebersihan (F-07, F-08, F-09). */
class LayananController extends Controller
{
    public function kesehatanIndex(Request $request): JsonResponse
    {
        $this->authorize('viewAny', PoskoKesehatan::class);

        $posko = PoskoKesehatan::query()->denganGeometri()
            ->when($this->haul($request), fn ($q, $h) => $q->where('haul_id', $h))
            ->orderBy('nama')->get();

        return response()->json(['data' => PoskoKesehatanResource::collection($posko)]);
    }

    public function kesehatanStore(SimpanPoskoKesehatanRequest $request): JsonResponse
    {
        $this->authorize('create', PoskoKesehatan::class);

        $posko = PoskoKesehatan::create($this->atribut($request->validated(), PoskoKesehatan::dariGeoJson($request->input('geom'))));

        return response()->json(new PoskoKesehatanResource($posko->muatGeometri()), 201);
    }

    public function kesehatanUpdate(SimpanPoskoKesehatanRequest $request, PoskoKesehatan $posko_kesehatan): JsonResponse
    {
        $this->authorize('update', PoskoKesehatan::class);

        $posko_kesehatan->update($this->atribut($request->validated(), PoskoKesehatan::dariGeoJson($request->input('geom'))));

        return response()->json(new PoskoKesehatanResource($posko_kesehatan->muatGeometri()));
    }

    public function kunjungan(KunjunganRequest $request, PoskoKesehatan $posko_kesehatan, CatatKunjungan $catat): JsonResponse
    {
        $this->authorize('catatKunjungan', PoskoKesehatan::class);

        $hasil = $catat($posko_kesehatan, $request->validated(), $request->user());

        return response()->json(
            new PoskoKesehatanResource($posko_kesehatan->muatGeometri()),
            $hasil['status'] === Kejadian::DITERIMA ? 201 : 200,
        );
    }

    public function penginapanIndex(Request $request): JsonResponse
    {
        $this->authorize('viewAny', Penginapan::class);

        $penginapan = Penginapan::query()->denganGeometri()
            ->when($this->haul($request), fn ($q, $h) => $q->where('haul_id', $h))
            ->orderBy('nama')->get();

        return response()->json(['data' => PenginapanResource::collection($penginapan)]);
    }

    public function penginapanStore(SimpanPenginapanRequest $request): JsonResponse
    {
        $this->authorize('create', Penginapan::class);

        $penginapan = Penginapan::create($this->atribut($request->validated(), Penginapan::dariGeoJson($request->input('geom'))));

        return response()->json(new PenginapanResource($penginapan->muatGeometri()), 201);
    }

    public function penginapanUpdate(SimpanPenginapanRequest $request, Penginapan $penginapan): JsonResponse
    {
        $this->authorize('update', $penginapan);

        $penginapan->update($this->atribut($request->validated(), Penginapan::dariGeoJson($request->input('geom'))));

        return response()->json(new PenginapanResource($penginapan->muatGeometri()));
    }

    public function kebersihanIndex(Request $request): JsonResponse
    {
        $this->authorize('viewAny', FasilitasKebersihan::class);

        $data = $request->validate(['jenis' => ['nullable', 'in:toilet,air_wudhu,tps'], 'haul_id' => ['nullable', 'uuid']]);

        $fasilitas = FasilitasKebersihan::query()->denganGeometri()
            ->when($this->haul($request), fn ($q, $h) => $q->where('haul_id', $h))
            ->when($data['jenis'] ?? null, fn ($q, $j) => $q->where('jenis', $j))
            ->orderBy('nama')->get();

        return response()->json(['data' => FasilitasKebersihanResource::collection($fasilitas)]);
    }

    public function kebersihanStore(SimpanFasilitasRequest $request): JsonResponse
    {
        $this->authorize('create', FasilitasKebersihan::class);

        $fasilitas = FasilitasKebersihan::create(
            $this->atribut($request->validated(), FasilitasKebersihan::dariGeoJson($request->input('geom')))
        );

        return response()->json(new FasilitasKebersihanResource($fasilitas->muatGeometri()), 201);
    }

    public function kebersihanUpdate(SimpanFasilitasRequest $request, FasilitasKebersihan $fasilitas_kebersihan, UbahFasilitas $ubah): JsonResponse
    {
        $this->authorize('update', FasilitasKebersihan::class);

        $data = $request->validated();
        $dataInduk = array_intersect_key($data, array_flip(['jenis', 'nama', 'geom', 'aktif']));

        if ($dataInduk !== [] && ! $request->user()->can('ubahDataInduk', FasilitasKebersihan::class)) {
            throw GalatDomain::diLuarLingkup('admin untuk mengubah data induk fasilitas');
        }

        return response()->json(new FasilitasKebersihanResource($ubah($fasilitas_kebersihan, $data, $request->user())));
    }

    private function haul(Request $request): ?string
    {
        $diminta = $request->query('haul_id');

        return is_string($diminta) ? $diminta : Haul::aktif()?->id;
    }

    /**
     * @param  array<string, mixed>  $data
     * @return array<string, mixed>
     */
    private function atribut(array $data, mixed $geom): array
    {
        if (isset($data['geom'])) {
            $data['geom'] = $geom;
        }

        return $data + ['haul_id' => Haul::aktif()?->id];
    }
}
