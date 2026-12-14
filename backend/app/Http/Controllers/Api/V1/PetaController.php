<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\Peta\SusunLapisan;
use App\Http\Controllers\Controller;
use App\Models\Haul;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class PetaController extends Controller
{
    public function __invoke(Request $request, SusunLapisan $susun): JsonResponse
    {
        $data = $request->validate([
            'haul_id' => ['nullable', 'uuid'],
            'lapisan' => ['nullable', 'string'],
        ]);

        $lapisan = isset($data['lapisan']) ? array_filter(explode(',', $data['lapisan'])) : [];
        $hasil = $susun($request->user(), isset($data['haul_id']) ? Haul::find($data['haul_id']) : null, $lapisan);

        return response()->json($hasil)->header('Content-Type', 'application/geo+json');
    }
}
