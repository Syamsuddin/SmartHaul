<?php

use App\Http\Controllers\Api\V1\AuthController;
use App\Http\Controllers\Api\V1\PetaController;
use App\Http\Controllers\Api\V1\SyncController;
use Illuminate\Support\Facades\Route;

/*
 * Rute hanya dari ../kontrak/openapi.yaml (docs/27). Menambah path di sini tanpa
 * lewat gerbang kontrak adalah pelanggaran docs/20 butir 2.
 * Slice B1: auth, me, sync/pull, peta.
 */
Route::prefix('v1')->group(function () {
    Route::post('auth/login', [AuthController::class, 'login'])
        ->middleware('throttle:masuk')->name('auth.login');

    Route::middleware('auth:sanctum')->group(function () {
        Route::post('auth/logout', [AuthController::class, 'logout'])->name('auth.logout');
        Route::get('me', [AuthController::class, 'me'])->name('me');
        Route::get('sync/pull', [SyncController::class, 'pull'])->name('sync.pull');
        Route::get('peta', PetaController::class)->name('peta');
    });
});
