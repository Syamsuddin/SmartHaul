<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\Struktur\UbahHaul;
use App\Exceptions\GalatDomain;
use App\Http\Controllers\Controller;
use App\Http\Requests\Struktur\SimpanHaulRequest;
use App\Http\Requests\Struktur\SimpanOrganisasiRequest;
use App\Http\Requests\Struktur\SimpanPoskoRequest;
use App\Http\Requests\Struktur\SimpanSubposkoRequest;
use App\Http\Requests\Struktur\SimpanZonaKoordinasiRequest;
use App\Http\Resources\HaulResource;
use App\Http\Resources\OrganisasiResource;
use App\Http\Resources\PoskoResource;
use App\Http\Resources\SubposkoResource;
use App\Http\Resources\WilayahResource;
use App\Http\Resources\ZonaKoordinasiResource;
use App\Models\Haul;
use App\Models\Organisasi;
use App\Models\Pengguna;
use App\Models\Posko;
use App\Models\RefDesaKelurahan;
use App\Models\RefKecamatan;
use App\Models\Subposko;
use App\Models\ZonaKoordinasi;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/** Struktur haul: haul, zona koordinasi, posko, subposko, organisasi, wilayah (F-16, F-14). */
class StrukturController extends Controller
{
    public function haulIndex(Request $request): JsonResponse
    {
        $this->authorize('viewAny', Haul::class);

        return response()->json(['data' => HaulResource::collection(Haul::orderBy('ke')->get())]);
    }

    public function haulStore(SimpanHaulRequest $request, UbahHaul $ubah): JsonResponse
    {
        $this->authorize('create', Haul::class);

        $haul = $ubah(null, $request->validated(), $request->user(), $request->ip());

        return response()->json(new HaulResource($haul), 201);
    }

    public function haulUpdate(SimpanHaulRequest $request, Haul $haul, UbahHaul $ubah): JsonResponse
    {
        $this->authorize('update', Haul::class);

        return response()->json(new HaulResource($ubah($haul, $request->validated(), $request->user(), $request->ip())));
    }

    public function zonaIndex(Request $request): JsonResponse
    {
        $this->authorize('viewAny', ZonaKoordinasi::class);

        $data = $request->validate(['haul_id' => ['nullable', 'uuid']]);
        $haul = isset($data['haul_id']) ? Haul::find($data['haul_id']) : Haul::aktif();

        $zona = ZonaKoordinasi::query()->withCount('posko')
            ->when($haul, fn ($q) => $q->where('haul_id', $haul->id))
            ->orderBy('nomor')->get();

        return response()->json(['data' => ZonaKoordinasiResource::collection($zona)]);
    }

    public function zonaStore(SimpanZonaKoordinasiRequest $request): JsonResponse
    {
        $this->authorize('create', ZonaKoordinasi::class);

        $zona = ZonaKoordinasi::create($request->validated());

        return response()->json(new ZonaKoordinasiResource($zona->loadCount('posko')), 201);
    }

    public function zonaUpdate(SimpanZonaKoordinasiRequest $request, ZonaKoordinasi $zonaKoordinasi): JsonResponse
    {
        $this->authorize('update', ZonaKoordinasi::class);

        $zonaKoordinasi->update($request->validated());

        return response()->json(new ZonaKoordinasiResource($zonaKoordinasi->loadCount('posko')));
    }

    public function poskoIndex(Request $request): JsonResponse
    {
        $this->authorize('viewAny', Posko::class);

        $data = $request->validate([
            'haul_id' => ['nullable', 'uuid'],
            'zona_koordinasi_id' => ['nullable', 'uuid'],
            'q' => ['nullable', 'string', 'max:100'],
            'per_page' => ['nullable', 'integer', 'between:1,100'],
        ]);

        $posko = Posko::query()->denganGeometri()->dalamLingkup($request->user())
            ->withCount($this->hitunganPosko())
            ->when($data['zona_koordinasi_id'] ?? null, fn ($q, $z) => $q->where('zona_koordinasi_id', $z))
            ->when($data['haul_id'] ?? null, fn ($q, $h) => $q->whereHas('zonaKoordinasi', fn ($s) => $s->where('haul_id', $h)))
            ->when($data['q'] ?? null, fn ($q, $c) => $q->where('nama', 'ilike', '%'.$c.'%'))
            ->orderBy('nama')->paginate($data['per_page'] ?? 25);

        return $this->halaman($posko, PoskoResource::class);
    }

    public function poskoStore(SimpanPoskoRequest $request): JsonResponse
    {
        $this->authorize('create', Posko::class);

        $data = $request->validated();
        $this->pastikanZona($request->user(), $data['zona_koordinasi_id']);

        $posko = Posko::create($this->atributPosko($data));

        return response()->json(new PoskoResource($posko->muatGeometri()->loadCount($this->hitunganPosko())), 201);
    }

    public function poskoUpdate(SimpanPoskoRequest $request, Posko $posko): JsonResponse
    {
        $this->authorize('update', $posko);

        $data = $request->validated();
        if (isset($data['zona_koordinasi_id'])) {
            $this->pastikanZona($request->user(), $data['zona_koordinasi_id']);
        }

        $posko->update($this->atributPosko($data));

        return response()->json(new PoskoResource($posko->muatGeometri()->loadCount($this->hitunganPosko())));
    }

    public function subposkoIndex(Request $request): JsonResponse
    {
        $this->authorize('viewAny', Subposko::class);

        $data = $request->validate([
            'posko_id' => ['nullable', 'uuid'],
            'q' => ['nullable', 'string', 'max:100'],
            'per_page' => ['nullable', 'integer', 'between:1,100'],
        ]);

        $subposko = Subposko::query()->denganGeometri()->dalamLingkup($request->user())
            ->when($data['posko_id'] ?? null, fn ($q, $p) => $q->where('posko_id', $p))
            ->when($data['q'] ?? null, fn ($q, $c) => $q->where('nama', 'ilike', '%'.$c.'%'))
            ->orderBy('nama')->paginate($data['per_page'] ?? 25);

        return $this->halaman($subposko, SubposkoResource::class);
    }

    public function subposkoStore(SimpanSubposkoRequest $request): JsonResponse
    {
        $this->authorize('create', Subposko::class);

        $data = $request->validated();
        $posko = Posko::findOrFail($data['posko_id']);
        $this->pastikanZona($request->user(), $posko->zona_koordinasi_id);
        $data['zona_koordinasi_id'] = $posko->zona_koordinasi_id;

        $subposko = Subposko::create($this->atributSubposko($data));

        return response()->json(new SubposkoResource($subposko->muatGeometri()), 201);
    }

    public function subposkoUpdate(SimpanSubposkoRequest $request, Subposko $subposko): JsonResponse
    {
        $this->authorize('update', $subposko);

        $data = $request->validated();
        if (isset($data['posko_id'])) {
            $posko = Posko::findOrFail($data['posko_id']);
            $this->pastikanZona($request->user(), $posko->zona_koordinasi_id);
            $data['zona_koordinasi_id'] = $posko->zona_koordinasi_id;
        }

        $subposko->update($this->atributSubposko($data));

        return response()->json(new SubposkoResource($subposko->muatGeometri()));
    }

    public function organisasiIndex(Request $request): JsonResponse
    {
        $this->authorize('viewAny', Organisasi::class);

        $data = $request->validate([
            'q' => ['nullable', 'string', 'max:100'],
            'per_page' => ['nullable', 'integer', 'between:1,100'],
        ]);

        $organisasi = Organisasi::query()
            ->when($request->user()->lingkupOrganisasiId(), fn ($q, $o) => $q->whereKey($o))
            ->when($data['q'] ?? null, fn ($q, $c) => $q->where('nama', 'ilike', '%'.$c.'%'))
            ->orderBy('nama')->paginate($data['per_page'] ?? 25);

        return $this->halaman($organisasi, OrganisasiResource::class);
    }

    public function organisasiStore(SimpanOrganisasiRequest $request): JsonResponse
    {
        $this->authorize('create', Organisasi::class);

        $organisasi = Organisasi::create($request->validated());

        return response()->json(new OrganisasiResource($organisasi), 201);
    }

    public function organisasiUpdate(SimpanOrganisasiRequest $request, Organisasi $organisasi): JsonResponse
    {
        $this->authorize('update', Organisasi::class);

        $organisasi->update($request->validated());

        return response()->json(new OrganisasiResource($organisasi));
    }

    public function wilayah(Request $request): JsonResponse
    {
        $data = $request->validate(['kecamatan_id' => ['nullable', 'uuid'], 'q' => ['nullable', 'string', 'max:100']]);

        $kecamatan = RefKecamatan::query()
            ->when($data['q'] ?? null, fn ($q, $c) => $q->where('nama', 'ilike', '%'.$c.'%'))
            ->orderBy('nama')->get();

        $desa = RefDesaKelurahan::query()
            ->when($data['kecamatan_id'] ?? null, fn ($q, $k) => $q->where('ref_kecamatan_id', $k))
            ->when($data['q'] ?? null, fn ($q, $c) => $q->where('nama', 'ilike', '%'.$c.'%'))
            ->orderBy('nama')->get();

        return response()->json([
            'kecamatan' => WilayahResource::collection($kecamatan),
            'desa' => WilayahResource::collection($desa),
        ]);
    }

    /** Koordinator hanya boleh menulis di zonanya sendiri; selain itu gagal-tertutup. */
    private function pastikanZona(Pengguna $pengguna, ?string $zonaId): void
    {
        if (! $pengguna->adalahAdmin() && $pengguna->lingkupZonaId() !== $zonaId) {
            throw GalatDomain::diLuarLingkup('posko/subposko di zona koordinasi Anda');
        }
    }

    /** @return array<int|string, mixed> */
    private function hitunganPosko(): array
    {
        return [
            'subposko',
            'penugasan as relawan_aktif_count' => fn ($q) => $q->where('status', 'aktif'),
        ];
    }

    /**
     * @param  array<string, mixed>  $data
     * @return array<string, mixed>
     */
    private function atributPosko(array $data): array
    {
        if (isset($data['geom'])) {
            $data['geom'] = Posko::dariGeoJson($data['geom']);
        }

        return $data;
    }

    /**
     * @param  array<string, mixed>  $data
     * @return array<string, mixed>
     */
    private function atributSubposko(array $data): array
    {
        if (isset($data['geom'])) {
            $data['geom'] = Subposko::dariGeoJson($data['geom']);
        }

        foreach (['kecamatan_id' => 'ref_kecamatan_id', 'desa_id' => 'ref_desa_kelurahan_id'] as $dari => $ke) {
            if (array_key_exists($dari, $data)) {
                $data[$ke] = $data[$dari];
                unset($data[$dari]);
            }
        }

        return $data;
    }
}
