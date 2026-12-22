<?php

use App\Http\Controllers\Api\V1\AiController;
use App\Http\Controllers\Api\V1\AuthController;
use App\Http\Controllers\Api\V1\DapurController;
use App\Http\Controllers\Api\V1\DataHistorisController;
use App\Http\Controllers\Api\V1\KantongParkirController;
use App\Http\Controllers\Api\V1\KomandoController;
use App\Http\Controllers\Api\V1\LaluLintasController;
use App\Http\Controllers\Api\V1\LaporanController;
use App\Http\Controllers\Api\V1\LayananController;
use App\Http\Controllers\Api\V1\LogistikController;
use App\Http\Controllers\Api\V1\PenggunaController;
use App\Http\Controllers\Api\V1\PenugasanController;
use App\Http\Controllers\Api\V1\PetaController;
use App\Http\Controllers\Api\V1\PublikController;
use App\Http\Controllers\Api\V1\RelawanController;
use App\Http\Controllers\Api\V1\RuteController;
use App\Http\Controllers\Api\V1\StrukturController;
use App\Http\Controllers\Api\V1\SyncController;
use App\Http\Controllers\Api\V1\WaController;
use Illuminate\Support\Facades\Route;

/*
 * Rute hanya dari ../kontrak/openapi.yaml (docs/27). Menambah path di sini tanpa
 * lewat gerbang kontrak adalah pelanggaran docs/20 butir 2.
 * Slice B1: auth, me, sync/pull, peta.
 * Slice B2: sync/push, kantong-parkir (+mutasi), rekap-kendaraan, publik/snapshot.
 * Slice B3: relawan (+verifikasi, impor, kartu, dokumen), penugasan, checkin, laporan.
 * Slice B4: zona-stiker, persimpangan, jalur (+kondisi), rute (+urutan jalur).
 * Slice B5a: barang, mutasi-logistik, dapur (+produksi), posko-kesehatan (+kunjungan),
 *   penginapan, fasilitas-kebersihan.
 * Slice B5b: dasbor, laporan/rekap (json & xlsx), pengumuman (+terbitkan).
 * Slice B7: webhook/wa (GET verifikasi + POST bertanda tangan), pesan-wa
 *   (+jadikan-laporan), ai/ringkasan, prediksi, publik/chat.
 * Slice P1: haul, zona-koordinasi, posko, subposko, organisasi, wilayah,
 *   pengguna, data-historis.
 */
Route::prefix('v1')->group(function () {
    Route::post('auth/login', [AuthController::class, 'login'])
        ->middleware('throttle:masuk')->name('auth.login');

    // Tanpa token; dilayani dari cache (docs/08).
    Route::get('publik/snapshot', [PublikController::class, 'snapshot'])->name('publik.snapshot');

    // Tanpa token, dibatasi laju per IP: tiap pertanyaan berbiaya AI (docs/06).
    Route::post('publik/chat', [PublikController::class, 'chat'])
        ->middleware('throttle:chat-publik')->name('publik.chat');

    /*
     * Webhook Meta tidak membawa token Sanctum — keasliannya dibuktikan tanda
     * tangan HMAC pada badan permintaan, bukan oleh pemanggilnya (docs/21).
     */
    Route::get('webhook/wa', [WaController::class, 'verifikasi'])->name('webhook.wa.verifikasi');
    Route::post('webhook/wa', [WaController::class, 'webhook'])
        ->middleware(['wa.tandatangan', 'throttle:600,1'])->name('webhook.wa');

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

        Route::get('haul', [StrukturController::class, 'haulIndex'])->name('haul.index');
        Route::post('haul', [StrukturController::class, 'haulStore'])->name('haul.store');
        Route::patch('haul/{haul}', [StrukturController::class, 'haulUpdate'])->name('haul.update');

        Route::get('zona-koordinasi', [StrukturController::class, 'zonaIndex'])->name('zona-koordinasi.index');
        Route::post('zona-koordinasi', [StrukturController::class, 'zonaStore'])->name('zona-koordinasi.store');
        Route::patch('zona-koordinasi/{zona_koordinasi}', [StrukturController::class, 'zonaUpdate'])->name('zona-koordinasi.update');

        Route::get('posko', [StrukturController::class, 'poskoIndex'])->name('posko.index');
        Route::post('posko', [StrukturController::class, 'poskoStore'])->name('posko.store');
        Route::patch('posko/{posko}', [StrukturController::class, 'poskoUpdate'])->name('posko.update');

        Route::get('subposko', [StrukturController::class, 'subposkoIndex'])->name('subposko.index');
        Route::post('subposko', [StrukturController::class, 'subposkoStore'])->name('subposko.store');
        Route::patch('subposko/{subposko}', [StrukturController::class, 'subposkoUpdate'])->name('subposko.update');

        Route::get('organisasi', [StrukturController::class, 'organisasiIndex'])->name('organisasi.index');
        Route::post('organisasi', [StrukturController::class, 'organisasiStore'])->name('organisasi.store');
        Route::patch('organisasi/{organisasi}', [StrukturController::class, 'organisasiUpdate'])->name('organisasi.update');

        Route::get('wilayah', [StrukturController::class, 'wilayah'])->name('wilayah');

        Route::get('pengguna', [PenggunaController::class, 'index'])->name('pengguna.index');
        Route::post('pengguna', [PenggunaController::class, 'store'])->name('pengguna.store');
        Route::patch('pengguna/{pengguna}', [PenggunaController::class, 'update'])->name('pengguna.update');

        Route::get('data-historis', [DataHistorisController::class, 'index'])->name('data-historis.index');
        Route::post('data-historis', [DataHistorisController::class, 'store'])->name('data-historis.store');
        Route::patch('data-historis/{data_historis}', [DataHistorisController::class, 'update'])->name('data-historis.update');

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

        Route::get('barang', [LogistikController::class, 'index'])->name('barang.index');
        Route::post('barang', [LogistikController::class, 'store'])->name('barang.store');
        Route::patch('barang/{barang}', [LogistikController::class, 'update'])->name('barang.update');
        Route::get('mutasi-logistik', [LogistikController::class, 'mutasiIndex'])->name('mutasi-logistik.index');
        Route::post('mutasi-logistik', [LogistikController::class, 'mutasiStore'])->name('mutasi-logistik.store');

        Route::get('dapur', [DapurController::class, 'index'])->name('dapur.index');
        Route::post('dapur', [DapurController::class, 'store'])->name('dapur.store');
        Route::patch('dapur/{dapur}', [DapurController::class, 'update'])->name('dapur.update');
        Route::post('dapur/{dapur}/produksi', [DapurController::class, 'produksi'])->name('dapur.produksi');

        Route::get('posko-kesehatan', [LayananController::class, 'kesehatanIndex'])->name('posko-kesehatan.index');
        Route::post('posko-kesehatan', [LayananController::class, 'kesehatanStore'])->name('posko-kesehatan.store');
        Route::patch('posko-kesehatan/{posko_kesehatan}', [LayananController::class, 'kesehatanUpdate'])->name('posko-kesehatan.update');
        Route::post('posko-kesehatan/{posko_kesehatan}/kunjungan', [LayananController::class, 'kunjungan'])->name('posko-kesehatan.kunjungan');

        Route::get('penginapan', [LayananController::class, 'penginapanIndex'])->name('penginapan.index');
        Route::post('penginapan', [LayananController::class, 'penginapanStore'])->name('penginapan.store');
        Route::patch('penginapan/{penginapan}', [LayananController::class, 'penginapanUpdate'])->name('penginapan.update');

        Route::get('fasilitas-kebersihan', [LayananController::class, 'kebersihanIndex'])->name('fasilitas-kebersihan.index');
        Route::post('fasilitas-kebersihan', [LayananController::class, 'kebersihanStore'])->name('fasilitas-kebersihan.store');
        Route::patch('fasilitas-kebersihan/{fasilitas_kebersihan}', [LayananController::class, 'kebersihanUpdate'])->name('fasilitas-kebersihan.update');

        Route::get('dasbor', [KomandoController::class, 'dasbor'])->name('dasbor');
        Route::get('laporan/rekap', [KomandoController::class, 'rekap'])->name('laporan.rekap');

        Route::get('pengumuman', [KomandoController::class, 'pengumumanIndex'])->name('pengumuman.index');
        Route::post('pengumuman', [KomandoController::class, 'pengumumanStore'])->name('pengumuman.store');
        Route::patch('pengumuman/{pengumuman}', [KomandoController::class, 'pengumumanUpdate'])->name('pengumuman.update');
        Route::post('pengumuman/{pengumuman}/terbitkan', [KomandoController::class, 'terbitkan'])->name('pengumuman.terbitkan');

        Route::get('pesan-wa', [WaController::class, 'index'])->name('pesan-wa.index');
        Route::post('pesan-wa/{pesan_wa}/jadikan-laporan', [WaController::class, 'jadikanLaporan'])
            ->name('pesan-wa.jadikan-laporan');

        Route::get('ai/ringkasan', [AiController::class, 'ringkasanIndex'])->name('ai.ringkasan.index');
        Route::post('ai/ringkasan', [AiController::class, 'ringkasanStore'])->name('ai.ringkasan.store');
        Route::get('prediksi', [AiController::class, 'prediksiIndex'])->name('prediksi.index');
        Route::post('prediksi', [AiController::class, 'prediksiStore'])->name('prediksi.store');

        Route::get('peta', PetaController::class)->name('peta');
    });
});
