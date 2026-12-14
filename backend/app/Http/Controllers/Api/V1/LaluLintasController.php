<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\LaluLintas\CatatKondisiJalur;
use App\Http\Controllers\Controller;
use App\Http\Requests\LaluLintas\KondisiJalurRequest;
use App\Http\Requests\LaluLintas\SimpanJalurRequest;
use App\Http\Requests\LaluLintas\SimpanPersimpanganRequest;
use App\Http\Requests\LaluLintas\SimpanZonaStikerRequest;
use App\Http\Resources\JalurResource;
use App\Http\Resources\KondisiJalurResource;
use App\Http\Resources\PersimpanganResource;
use App\Http\Resources\ZonaStikerResource;
use App\Models\Haul;
use App\Models\Jalur;
use App\Models\KondisiJalur;
use App\Models\Persimpangan;
use App\Models\ZonaStiker;
use App\Support\Kejadian;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/** Data induk lalu lintas: zona stiker, persimpangan, jalur, kondisi jalur (F-05). */
class LaluLintasController extends Controller
{
    public function zonaStikerIndex(Request $request): JsonResponse
    {
        $this->authorize('viewAny', ZonaStiker::class);

        $data = $request->validate(['haul_id' => ['nullable', 'uuid', 'exists:haul,id']]);
        $haul = isset($data['haul_id']) ? Haul::find($data['haul_id']) : Haul::aktif();

        $zona = ZonaStiker::query()
            ->when($haul, fn ($q) => $q->where('haul_id', $haul->id))
            ->orderBy('warna')->get();

        return response()->json(['data' => ZonaStikerResource::collection($zona)]);
    }

    public function zonaStikerStore(SimpanZonaStikerRequest $request): JsonResponse
    {
        $this->authorize('create', ZonaStiker::class);

        return response()->json(new ZonaStikerResource(ZonaStiker::create($request->validated())), 201);
    }

    public function zonaStikerUpdate(SimpanZonaStikerRequest $request, ZonaStiker $zona_stiker): JsonResponse
    {
        $this->authorize('update', $zona_stiker);

        $zona_stiker->update($request->validated());

        return response()->json(new ZonaStikerResource($zona_stiker->refresh()));
    }

    public function persimpanganIndex(): JsonResponse
    {
        $this->authorize('viewAny', Persimpangan::class);

        $titik = Persimpangan::query()->denganGeometri()->orderBy('kode')->get();

        return response()->json(['data' => PersimpanganResource::collection($titik)]);
    }

    public function persimpanganStore(SimpanPersimpanganRequest $request): JsonResponse
    {
        $this->authorize('create', Persimpangan::class);

        $titik = Persimpangan::create($this->denganGeom($request->validated(), Persimpangan::dariGeoJson($request->input('geom'))));

        return response()->json(new PersimpanganResource($titik->muatGeometri()), 201);
    }

    public function persimpanganUpdate(SimpanPersimpanganRequest $request, Persimpangan $persimpangan): JsonResponse
    {
        $this->authorize('update', $persimpangan);

        $persimpangan->update($this->denganGeom($request->validated(), Persimpangan::dariGeoJson($request->input('geom'))));

        return response()->json(new PersimpanganResource($persimpangan->muatGeometri()));
    }

    public function jalurIndex(): JsonResponse
    {
        $this->authorize('viewAny', Jalur::class);

        $jalur = Jalur::query()->denganGeometri()->with('kondisiTerakhir')->orderBy('kode')->get();

        return response()->json(['data' => JalurResource::collection($jalur)]);
    }

    public function jalurStore(SimpanJalurRequest $request): JsonResponse
    {
        $this->authorize('create', Jalur::class);

        $jalur = Jalur::create($this->denganGeom($request->validated(), Jalur::dariGeoJson($request->input('geom'))));

        return response()->json(new JalurResource($jalur->muatGeometri()), 201);
    }

    public function jalurUpdate(SimpanJalurRequest $request, Jalur $jalur): JsonResponse
    {
        $this->authorize('update', $jalur);

        $jalur->update($this->denganGeom($request->validated(), Jalur::dariGeoJson($request->input('geom'))));

        return response()->json(new JalurResource($jalur->muatGeometri()->load('kondisiTerakhir')));
    }

    public function kondisi(KondisiJalurRequest $request, Jalur $jalur, CatatKondisiJalur $catat): JsonResponse
    {
        $this->authorize('laporKondisi', $jalur);

        $hasil = $catat($jalur, $request->validated(), $request->user());

        // Yang dikembalikan adalah kejadian yang baru saja dicatat, bukan kondisi
        // TERBARU: laporan offline yang datang terlambat akan memulangkan kejadian
        // orang lain, dan kiriman ulang UUID yang sama bisa memulangkan baris berbeda.
        $kondisi = KondisiJalur::findOrFail($hasil['model']->id);

        return response()->json(
            new KondisiJalurResource($kondisi),
            $hasil['status'] === Kejadian::DITERIMA ? 201 : 200,
        );
    }

    /**
     * Ganti GeoJSON pada payload dengan ekspresi PostGIS yang sudah dibentuk model
     * bersangkutan; Action dan Resource tidak pernah menyentuh SQL geometri (docs/12).
     *
     * @param  array<string, mixed>  $data
     * @return array<string, mixed>
     */
    private function denganGeom(array $data, mixed $ekspresi): array
    {
        if (isset($data['geom'])) {
            $data['geom'] = $ekspresi;
        }

        return $data;
    }
}
