<?php

namespace App\Http\Controllers;

use Illuminate\Contracts\Pagination\LengthAwarePaginator;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Foundation\Auth\Access\AuthorizesRequests;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Resources\Json\JsonResource;

abstract class Controller
{
    // Policy per peran & lingkup ditegakkan di controller (docs/05, docs/21).
    use AuthorizesRequests;

    /**
     * Amplop halaman persis seperti schema Paginated di ../kontrak/openapi.yaml:
     * meta hanya page, per_page, total. Amplop bawaan Laravel memakai
     * `current_page` dan membawa links yang tidak ada di kontrak.
     *
     * @param  LengthAwarePaginator<int, Model>  $halaman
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
