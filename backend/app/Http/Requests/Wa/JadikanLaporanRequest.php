<?php

namespace App\Http\Requests\Wa;

use App\Http\Requests\Laporan\BuatLaporanRequest;

/**
 * Schema LaporanInput pada ../kontrak/openapi.yaml, dipakai ulang apa adanya.
 *
 * Aturannya memang harus sama persis dengan /laporan: yang disimpan adalah isi
 * yang dikirim petugas, jadi draf AI tidak boleh melonggarkan satu pun validasi
 * yang berlaku bagi laporan yang diketik manual.
 */
class JadikanLaporanRequest extends BuatLaporanRequest {}
