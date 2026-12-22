<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\Publik\BangunSnapshot;
use App\Actions\Publik\JawabChat;
use App\Http\Controllers\Controller;
use App\Http\Requests\Publik\ChatRequest;
use Illuminate\Http\JsonResponse;

/**
 * Endpoint publik tanpa token. Dilayani dari cache: jutaan jemaah tidak boleh
 * menyentuh basis data (docs/08). Isinya kolom tampilan saja (docs/21).
 */
class PublikController extends Controller
{
    public function snapshot(BangunSnapshot $snapshot): JsonResponse
    {
        $data = $snapshot->terakhir();
        $umur = (int) config('smarthaul.snapshot_interval_detik');

        return response()->json($data)
            ->header('Cache-Control', "public, max-age={$umur}, s-maxage=".($umur * 2));
    }

    /**
     * Chatbot jemaah (F-15). Satu-satunya panggilan AI yang berjalan di dalam
     * request, dibatasi waktu dan laju (docs/09); AI mati dijawab 503 dan FE
     * menampilkan FAQ statis, bukan halaman galat.
     */
    public function chat(ChatRequest $request, JawabChat $jawab): JsonResponse
    {
        return response()->json($jawab($request->validated()['pesan']));
    }
}
