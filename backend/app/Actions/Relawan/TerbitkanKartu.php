<?php

namespace App\Actions\Relawan;

use App\Exceptions\GalatDomain;
use App\Models\Relawan;
use App\Support\Nik;
use Barryvdh\DomPDF\Facade\Pdf;
use SimpleSoftwareIO\QrCode\Facades\QrCode;

/**
 * Kartu identitas relawan sebagai PDF (docs/01 F-01).
 *
 * Hanya relawan berstatus `aktif` yang dapat kartu: kartu adalah tanda sah di
 * lapangan, jadi mencetaknya untuk calon sama dengan meloloskan verifikasi.
 * QR berisi `qr_token`, bukan NIK atau id basis data (docs/21).
 */
class TerbitkanKartu
{
    public function __invoke(Relawan $relawan): string
    {
        return Pdf::loadHTML($this->html($relawan))->setPaper([0, 0, 243.78, 153.07])->output();
    }

    /**
     * HTML kartu sebelum dirender ke PDF. Dipisah supaya isi kartu — termasuk QR
     * yang memuat qr_token — bisa diuji langsung; aliran PDF terkompresi tidak
     * bisa dibaca ulang oleh tes tanpa menambah pustaka pembaca PDF.
     */
    public function html(Relawan $relawan): string
    {
        if ($relawan->status_keanggotaan !== 'aktif') {
            throw GalatDomain::statusTidakSesuai(
                'Kartu hanya diterbitkan untuk relawan berstatus aktif.',
                ['status_sekarang' => $relawan->status_keanggotaan],
            );
        }

        $relawan->loadMissing('penugasanAktif.posko', 'organisasi');

        return view('kartu.relawan', [
            'relawan' => $relawan,
            'nik_tersamar' => Nik::samarkan($relawan->nik),
            // dompdf tidak merender <svg> sebaris (README § Limitations, isu 320); jalan
            // keluar yang disebutkan di sana adalah data URI. Tanpa ini kartu tetap
            // terbit, hanya QR-nya tidak tergambar — cacat yang tak terlihat dari 200 OK.
            'qr_uri' => 'data:image/svg+xml;base64,'.base64_encode(
                (string) QrCode::format('svg')->size(220)->margin(0)->generate($relawan->qr_token)
            ),
        ])->render();
    }
}
