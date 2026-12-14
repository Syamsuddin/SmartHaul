<?php

namespace App\Providers;

use App\Models\LogAudit;
use App\Services\Push\KirimPush;
use App\Services\Push\KirimPushFcm;
use App\Services\Push\KirimPushPalsu;
use Illuminate\Cache\RateLimiting\Limit;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    public function register(): void
    {
        // Layanan luar selalu di balik antarmuka; yang palsu adalah bawaan, dan FCM
        // sungguhan hanya dipakai bila dinyalakan eksplisit (docs/12, docs/21).
        $this->app->singleton(KirimPush::class, fn () => config('smarthaul.push.nyata')
            ? new KirimPushFcm
            : new KirimPushPalsu);
    }

    public function boot(): void
    {
        // Kontrak mengembalikan objek/daftar polos; tanpa pembungkus "data" (../kontrak/openapi.yaml).
        JsonResource::withoutWrapping();

        // Throttle login per IP dan per akun (docs/21 § Auth & otorisasi).
        RateLimiter::for('masuk', fn (Request $request) => [
            Limit::perMinute(5)->by($request->ip())->response($this->catatTerkunci($request, 'ip')),
            Limit::perHour(10)->by('akun:'.$request->input('login'))->response($this->catatTerkunci($request, 'akun')),
        ]);
    }

    /** Lockout dicatat ke log_audit tanpa menuliskan kata sandi (docs/21). */
    private function catatTerkunci(Request $request, string $jenis): callable
    {
        return function (Request $permintaan, array $header) use ($jenis) {
            LogAudit::catat(
                aksi: 'login_terkunci',
                entitas: 'pengguna',
                perubahan: ['jenis_batas' => $jenis, 'login' => $permintaan->input('login')],
                ip: $permintaan->ip(),
            );

            return response()->json([
                'error' => [
                    'code' => 'terlalu_sering',
                    'message' => 'Terlalu banyak percobaan. Coba lagi sebentar.',
                    'details' => ['coba_lagi_detik' => (int) ($header['Retry-After'] ?? 60)],
                ],
            ], 429, $header);
        };
    }
}
