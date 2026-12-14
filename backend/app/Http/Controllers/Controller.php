<?php

namespace App\Http\Controllers;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Foundation\Auth\Access\AuthorizesRequests;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Resources\Json\JsonResource;
use Illuminate\Pagination\LengthAwarePaginator;

abstract class Controller
{
    // Policy per peran & lingkup ditegakkan di controller (docs/05, docs/21).
    use AuthorizesRequests;

    /**
     * Amplop halaman persis seperti schema Paginated di ../kontrak/openapi.yaml:
     * meta hanya page, per_page, total. Amplop bawaan Laravel memakai
     * `current_page` dan membawa links yang tidak ada di kontrak.
     *
     * Paginator-nya bertipe kelas konkret, bukan kontrak: getCollection() hanya ada
     * di kelas konkret. TModel dipakai karena template TValue pada paginator tidak
     * kovarian, sehingga <int, Model> menolak <int, Relawan>.
     *
     * @template TModel of Model
     *
     * @param  LengthAwarePaginator<int, TModel>  $halaman
     * @param  class-string<JsonResource>  $resource
     */
    protected function halaman(LengthAwarePaginator $halaman, string $resource): JsonResponse
    {
        return response()->json([
            'data' => $resource::collection($halaman->getCollection()),
            'meta' => [
                'page' => $halaman->currentPage(),
                'per_page' => $halaman->perPage(),
                'total' => $halaman->total(),
            ],
        ]);
    }
}
