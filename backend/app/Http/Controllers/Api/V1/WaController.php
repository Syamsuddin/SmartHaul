<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\Wa\JadikanLaporanDariWa;
use App\Actions\Wa\TerimaPesanWa;
use App\Http\Controllers\Controller;
use App\Http\Requests\Wa\JadikanLaporanRequest;
use App\Http\Resources\LaporanResource;
use App\Http\Resources\PesanWaResource;
use App\Models\PesanWa;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Http\Response;

/** Webhook WhatsApp + kotak masuk (F-12). Rute dari ../kontrak/openapi.yaml. */
class WaController extends Controller
{
    /**
     * Verifikasi langganan webhook Meta. Dibandingkan dengan hash_equals supaya
     * token tidak dapat ditebak sedikit demi sedikit lewat selisih waktu.
     */
    public function verifikasi(Request $request): Response
    {
        $token = (string) config('wa.verify_token');
        $dikirim = (string) $request->query('hub_verify_token', '');

        if ($token === '' || ! hash_equals($token, $dikirim)) {
            return response('', 403);
        }

        return response((string) $request->query('hub_challenge', ''), 200)
            ->header('Content-Type', 'text/plain');
    }

    public function webhook(Request $request, TerimaPesanWa $terima): Response
    {
        // Tanda tangan sudah diverifikasi middleware 'wa.tandatangan'.
        // 200 dijawab apa pun isinya: Meta mengirim ulang webhook yang tidak di-ACK,
        // dan satu muatan tak dikenal tidak boleh memicu badai kiriman ulang.
        $terima($request->all());

        // Badan kosong: kontrak hanya menjanjikan status 200 untuk webhook ini.
        return response('', 200);
    }

    public function index(Request $request): JsonResponse
    {
        $this->authorize('viewAny', PesanWa::class);

        $data = $request->validate([
            'status' => ['nullable', 'in:baru,draf_siap,dijadikan_laporan,diarsipkan,tanya_dijawab'],
            'per_page' => ['nullable', 'integer', 'between:1,200'],
        ]);

        $pesan = PesanWa::query()
            ->when($data['status'] ?? null, fn ($q, $s) => $q->where('status', $s))
            ->orderByDesc('diterima_at')
            ->paginate($data['per_page'] ?? 50);

        return $this->halaman($pesan, PesanWaResource::class);
    }

    public function jadikanLaporan(
        JadikanLaporanRequest $request,
        PesanWa $pesan_wa,
        JadikanLaporanDariWa $jadikan,
    ): JsonResponse {
        $this->authorize('jadikanLaporan', $pesan_wa);

        $laporan = $jadikan($pesan_wa, $request->validated(), $request->user());

        return response()->json(new LaporanResource($laporan), 201);
    }
}
