<?php

use App\Http\Controllers\Api\V1\AuthController;
use App\Http\Controllers\Api\V1\KantongParkirController;
use App\Http\Controllers\Api\V1\PetaController;
use App\Http\Controllers\Api\V1\PublikController;
use App\Http\Controllers\Api\V1\SyncController;
use Illuminate\Support\Facades\Route;

/*
 * Rute hanya dari ../kontrak/openapi.yaml (docs/27). Menambah path di sini tanpa
 * lewat gerbang kontrak adalah pelanggaran docs/20 butir 2.
 * Slice B1: auth, me, sync/pull, peta.
 * Slice B2: sync/push, kantong-parkir (+mutasi), rekap-kendaraan, publik/snapshot.
 */
Route::prefix('v1')->group(function () {
    Route::post('auth/login', [AuthController::class, 'login'])
        ->middleware('throttle:masuk')->name('auth.login');

    // Tanpa token; dilayani dari cache (docs/08).
    Route::get('publik/snapshot', [PublikController::class, 'snapshot'])->name('publik.snapshot');

    Route::middleware('auth:sanctum')->group(function () {
        Route::post('auth/logout', [AuthController::class, 'logout'])->name('auth.logout');
        Route::get('me', [AuthController::class, 'me'])->name('me');
        Route::post('sync/push', [SyncController::class, 'push'])->name('sync.push');
        Route::get('sync/pull', [SyncController::class, 'pull'])->name('sync.pull');

        Route::get('kantong-parkir', [KantongParkirController::class, 'index'])->name('kantong-parkir.index');
        Route::post('kantong-parkir', [KantongParkirController::class, 'store'])->name('kantong-parkir.store');
        Route::patch('kantong-parkir/{kantong_parkir}', [KantongParkirController::class, 'update'])->name('kantong-parkir.update');
        Route::post('kantong-parkir/{kantong_parkir}/mutasi', [KantongParkirController::class, 'mutasi'])->name('kantong-parkir.mutasi');
        Route::get('rekap-kendaraan', [KantongParkirController::class, 'rekap'])->name('rekap-kendaraan');
        Route::get('peta', PetaController::class)->name('peta');
    });
});
