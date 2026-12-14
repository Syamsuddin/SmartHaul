<?php

use App\Http\Controllers\Api\V1\AuthController;
use App\Http\Controllers\Api\V1\KantongParkirController;
use App\Http\Controllers\Api\V1\LaluLintasController;
use App\Http\Controllers\Api\V1\LaporanController;
use App\Http\Controllers\Api\V1\PenugasanController;
use App\Http\Controllers\Api\V1\PetaController;
use App\Http\Controllers\Api\V1\PublikController;
use App\Http\Controllers\Api\V1\RelawanController;
use App\Http\Controllers\Api\V1\RuteController;
use App\Http\Controllers\Api\V1\SyncController;
use Illuminate\Support\Facades\Route;

/*
 * Rute hanya dari ../kontrak/openapi.yaml (docs/27). Menambah path di sini tanpa
 * lewat gerbang kontrak adalah pelanggaran docs/20 butir 2.
 * Slice B1: auth, me, sync/pull, peta.
 * Slice B2: sync/push, kantong-parkir (+mutasi), rekap-kendaraan, publik/snapshot.
 * Slice B3: relawan (+verifikasi, impor, kartu, dokumen), penugasan, checkin, laporan.
 * Slice B4: zona-stiker, persimpangan, jalur (+kondisi), rute (+urutan jalur).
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
        Route::get('relawan', [RelawanController::class, 'index'])->name('relawan.index');
        Route::post('relawan', [RelawanController::class, 'store'])->name('relawan.store');
        Route::post('relawan/impor', [RelawanController::class, 'impor'])->name('relawan.impor');
        Route::patch('relawan/{relawan}', [RelawanController::class, 'update'])->name('relawan.update');
        Route::post('relawan/{relawan}/verifikasi', [RelawanController::class, 'verifikasi'])->name('relawan.verifikasi');
        Route::get('relawan/{relawan}/kartu', [RelawanController::class, 'kartu'])->name('relawan.kartu');
        Route::get('relawan/{relawan}/dokumen/{jenis}', [RelawanController::class, 'dokumen'])
            ->whereIn('jenis', ['pas_foto', 'foto_ktp'])->name('relawan.dokumen');

        Route::get('penugasan', [PenugasanController::class, 'index'])->name('penugasan.index');
        Route::post('penugasan', [PenugasanController::class, 'store'])->name('penugasan.store');
        Route::patch('penugasan/{penugasan}', [PenugasanController::class, 'update'])->name('penugasan.update');
        Route::post('checkin', [PenugasanController::class, 'checkin'])->name('checkin');

        Route::get('laporan', [LaporanController::class, 'index'])->name('laporan.index');
        Route::post('laporan', [LaporanController::class, 'store'])->name('laporan.store');
        Route::patch('laporan/{laporan}', [LaporanController::class, 'update'])->name('laporan.update');
        Route::post('laporan/{laporan}/tugaskan', [LaporanController::class, 'tugaskan'])->name('laporan.tugaskan');

        Route::get('zona-stiker', [LaluLintasController::class, 'zonaStikerIndex'])->name('zona-stiker.index');
        Route::post('zona-stiker', [LaluLintasController::class, 'zonaStikerStore'])->name('zona-stiker.store');
        Route::patch('zona-stiker/{zona_stiker}', [LaluLintasController::class, 'zonaStikerUpdate'])->name('zona-stiker.update');

        Route::get('persimpangan', [LaluLintasController::class, 'persimpanganIndex'])->name('persimpangan.index');
        Route::post('persimpangan', [LaluLintasController::class, 'persimpanganStore'])->name('persimpangan.store');
        Route::patch('persimpangan/{persimpangan}', [LaluLintasController::class, 'persimpanganUpdate'])->name('persimpangan.update');

        Route::get('jalur', [LaluLintasController::class, 'jalurIndex'])->name('jalur.index');
        Route::post('jalur', [LaluLintasController::class, 'jalurStore'])->name('jalur.store');
        Route::patch('jalur/{jalur}', [LaluLintasController::class, 'jalurUpdate'])->name('jalur.update');
        Route::post('jalur/{jalur}/kondisi', [LaluLintasController::class, 'kondisi'])->name('jalur.kondisi');

        Route::get('rute', [RuteController::class, 'index'])->name('rute.index');
        Route::post('rute', [RuteController::class, 'store'])->name('rute.store');
        Route::patch('rute/{rute}', [RuteController::class, 'update'])->name('rute.update');
        Route::put('rute/{rute}/jalur', [RuteController::class, 'jalur'])->name('rute.jalur');

        Route::get('peta', PetaController::class)->name('peta');
    });
});
