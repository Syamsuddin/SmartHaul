<?php

use App\Http\Controllers\Web\LamanPublikController;
use Illuminate\Support\Facades\Route;

/*
 * HANYA landing publik (docs/08 § Arsitektur). Dasbor dan seluruh modul operasional
 * ada di paket frontend; menambah rute lain di sini melanggar docs/20 butir 2.
 */
Route::get('/', [LamanPublikController::class, 'landing'])->name('publik.landing');
Route::get('/peta', [LamanPublikController::class, 'peta'])->name('publik.peta');
