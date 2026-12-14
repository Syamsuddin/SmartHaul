<?php

use App\Exceptions\GalatDomain;
use App\Http\Middleware\Lingkup;
use App\Http\Middleware\VerifikasiTandaTanganWa;
use App\Services\Claude\AiTidakTersedia;
use Illuminate\Auth\Access\AuthorizationException;
use Illuminate\Auth\AuthenticationException;
use Illuminate\Database\Eloquent\ModelNotFoundException;
use Illuminate\Foundation\Application;
use Illuminate\Foundation\Configuration\Exceptions;
use Illuminate\Foundation\Configuration\Middleware;
use Illuminate\Http\Exceptions\HttpResponseException;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;
use Symfony\Component\HttpKernel\Exception\AccessDeniedHttpException;
use Symfony\Component\HttpKernel\Exception\NotFoundHttpException;
use Symfony\Component\HttpKernel\Exception\TooManyRequestsHttpException;

return Application::configure(basePath: dirname(__DIR__))
    ->withRouting(
        web: __DIR__.'/../routes/web.php',
        api: __DIR__.'/../routes/api.php',
        commands: __DIR__.'/../routes/console.php',
        health: '/up',
    )
    ->withMiddleware(function (Middleware $middleware) {
        $middleware->alias(['modul' => Lingkup::class, 'wa.tandatangan' => VerifikasiTandaTanganWa::class]);
    })
    ->withExceptions(function (Exceptions $exceptions) {
        // Envelope error tunggal sesuai ../kontrak/KONTRAK.md § Format error (docs/14).
        $exceptions->render(function (Throwable $e, Request $request) {
            if (! $request->is('api/*')) {
                return null;
            }

            // Exception yang sudah membawa responsnya sendiri (mis. respons rate limiter)
            // diteruskan apa adanya agar tidak berubah menjadi 500.
            if ($e instanceof HttpResponseException) {
                return null;
            }

            [$kode, $pesan, $status, $detail] = match (true) {
                $e instanceof GalatDomain => [$e->kode, $e->getMessage(), $e->status, $e->detail],
                // AI mati atau kuota harian habis adalah degradasi yang DIRENCANAKAN,
                // bukan gangguan sistem: modul lain tetap jalan (docs/08, kontrak 503).
                $e instanceof AiTidakTersedia => ['ai_tidak_tersedia', 'Bantuan AI sedang tidak tersedia. Silakan isi secara manual atau coba lagi nanti.', 503, []],
                $e instanceof ValidationException => ['validasi', 'Periksa kembali isian Anda.', $e->status, $e->errors()],
                $e instanceof AuthenticationException => ['tidak_sah', 'Sesi Anda tidak sah atau sudah berakhir.', 401, []],
                // Laravel mengubah AuthorizationException menjadi AccessDeniedHttpException
                // sebelum callback ini dipanggil; keduanya dicocokkan agar 403 tak jatuh ke 500.
                $e instanceof AuthorizationException,
                $e instanceof AccessDeniedHttpException => ['di_luar_lingkup', 'Data ini berada di luar lingkup Anda.', 403, []],
                $e instanceof ModelNotFoundException,
                $e instanceof NotFoundHttpException => ['tidak_ditemukan', 'Data tidak ditemukan.', 404, []],
                $e instanceof TooManyRequestsHttpException => ['terlalu_sering', 'Terlalu banyak percobaan. Coba lagi sebentar.', 429,
                    array_filter(['coba_lagi_detik' => (int) $e->getHeaders()['Retry-After'] ?? null])],
                default => ['internal', 'Terjadi gangguan pada sistem. Tim teknis sudah dicatatkan.', 500, []],
            };

            $error = ['code' => $kode, 'message' => $pesan];
            if ($detail !== []) {
                $error['details'] = $detail;
            }

            return response()->json(['error' => $error], $status);
        });
    })->create();
