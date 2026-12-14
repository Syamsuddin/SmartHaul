<?php

namespace App\Http\Middleware;

use App\Exceptions\GalatDomain;
use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

/**
 * Membatasi petugas pada modul yang ditetapkan di akunnya (docs/05, docs/21).
 * Pemakaian: ->middleware('modul:parkir').
 */
class Lingkup
{
    public function handle(Request $request, Closure $next, string $modul): Response
    {
        $pengguna = $request->user();

        if (! $pengguna?->punyaModul($modul)) {
            throw GalatDomain::diLuarLingkup('modul '.$modul);
        }

        return $next($request);
    }
}
