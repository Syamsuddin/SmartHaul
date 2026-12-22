<?php

namespace App\Providers;

use App\Models\LogAudit;
use App\Services\Captcha\CaptchaPalsu;
use App\Services\Captcha\RecaptchaGoogle;
use App\Services\Captcha\VerifikasiCaptcha;
use App\Services\Claude\ClaudePalsu;
use App\Services\Claude\KlienClaude;
use App\Services\Claude\TanyaClaude;
use App\Services\Push\KirimPush;
use App\Services\Push\KirimPushFcm;
use App\Services\Push\KirimPushPalsu;
use App\Services\WhatsApp\KirimWa;
use App\Services\WhatsApp\KirimWaMeta;
use App\Services\WhatsApp\KirimWaPalsu;
use Illuminate\Cache\RateLimiting\Limit;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Support\ServiceProvider;
use Laravel\Sanctum\Sanctum;

class AppServiceProvider extends ServiceProvider
{
    public function register(): void
    {
        // Layanan luar selalu di balik antarmuka; yang palsu adalah bawaan, dan FCM
        // sungguhan hanya dipakai bila dinyalakan eksplisit (docs/12, docs/21).
        $this->app->singleton(KirimPush::class, fn () => config('smarthaul.push.nyata')
            ? new KirimPushFcm
            : new KirimPushPalsu);

        // Claude dan WhatsApp mengikuti pola yang sama: Fake adalah bawaan, dan
        // layanan berbayar hanya dipakai bila dinyalakan eksplisit (docs/20 butir 5).
        $this->app->singleton(TanyaClaude::class, fn () => config('ai.nyata')
            ? new KlienClaude
            : new ClaudePalsu);

        $this->app->singleton(KirimWa::class, fn () => config('wa.nyata')
            ? new KirimWaMeta
            : new KirimWaPalsu);

        $this->app->singleton(VerifikasiCaptcha::class, fn () => config('captcha.nyata')
            ? new RecaptchaGoogle
            : new CaptchaPalsu);
    }

    public function boot(): void
    {
        // Kontrak mengembalikan objek/daftar polos; tanpa pembungkus "data" (../kontrak/openapi.yaml).
        JsonResource::withoutWrapping();

        /*
         * Token akun yang dinonaktifkan berhenti berlaku SEKETIKA (docs/21 butir 6).
         *
         * Tanpa kait ini `aktif` hanya diperiksa saat login, sehingga token yang
         * sudah telanjur terbit tetap dipakai sampai TTL 30 hari habis — temuan
         * review B1 (T3). Pada haul, akun dinonaktifkan justru karena perangkatnya
         * hilang atau orangnya berhenti bertugas, dan 30 hari adalah selamanya.
         */
        Sanctum::authenticateAccessTokensUsing(
            fn ($accessToken, bool $sah) => $sah && (bool) $accessToken->tokenable?->aktif,
        );

        // Chatbot publik: 10 pertanyaan per menit per IP (docs/06, kontrak 429).
        // Endpoint ini tanpa token dan tiap panggilan berbiaya, jadi batas laju
        // adalah satu-satunya yang memisahkan kuota harian dari satu skrip iseng.
        RateLimiter::for('chat-publik', fn (Request $request) => Limit::perMinute(
            (int) config('ai.chat_per_menit'),
        )->by((string) $request->ip()));

        /*
         * Throttle login per IP dan per akun (docs/21 § Auth & otorisasi).
         *
         * Klien TANPA captcha mendapat batas yang lebih ketat (kontrak/KONTRAK.md
         * baris 60). Ini bukan sekadar kerapian: header `X-Client` dikendalikan
         * klien, jadi penyerang selalu bisa menghilangkannya untuk melewati
         * captcha — dan yang menyambutnya di sana adalah batas laju yang lebih
         * sempit. Captcha dan batas laju tidak dapat dihindari sekaligus.
         */
        RateLimiter::for('masuk', function (Request $request) {
            $dariWeb = $request->header('X-Client') === 'web';
            $perMenit = (int) config($dariWeb
                ? 'captcha.batas_dengan_captcha_per_menit'
                : 'captcha.batas_tanpa_captcha_per_menit');

            return [
                Limit::perMinute($perMenit)->by((string) $request->ip())
                    ->response($this->catatTerkunci($request, 'ip')),
                Limit::perHour(10)->by('akun:'.$request->input('login'))
                    ->response($this->catatTerkunci($request, 'akun')),
            ];
        });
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
