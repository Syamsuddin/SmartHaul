<?php

namespace App\Exceptions;

use Illuminate\Http\JsonResponse;
use RuntimeException;

/**
 * Galat domain yang dipetakan ke envelope kontrak (docs/14, ../kontrak/KONTRAK.md § Format error).
 * Pesan berbahasa Indonesia dan aman ditampilkan apa adanya ke pengguna.
 */
class GalatDomain extends RuntimeException
{
    public function __construct(
        public readonly string $kode,
        string $pesan,
        /** @var array<string, mixed> */
        public readonly array $detail = [],
        public readonly int $status = 422,
    ) {
        parent::__construct($pesan);
    }

    /** @param array<string, mixed> $detail */
    public static function statusTidakSesuai(string $pesan, array $detail = []): self
    {
        return new self('status_tidak_sesuai', $pesan, $detail, 409);
    }

    public static function faseTidakAktif(?string $faseAktif): self
    {
        $pesan = $faseAktif === null
            ? 'Belum ada fase haul yang aktif, sehingga kejadian lapangan belum dapat dicatat.'
            : 'Fase haul yang aktif saat ini adalah '.$faseAktif.'.';

        return new self('fase_tidak_aktif', $pesan, ['fase_aktif' => $faseAktif], 409);
    }

    /** @param array<string, mixed> $detail */
    public static function kapasitasTerlampaui(string $pesan, array $detail = []): self
    {
        return new self('kapasitas_terlampaui', $pesan, $detail);
    }

    /**
     * Rute yang ruasnya tidak bersambung. `putus_setelah_urutan` menunjuk ruas
     * terakhir yang masih tersambung, sehingga operator tahu persis di mana
     * rantainya terputus tanpa menebak (kontrak PUT /rute/{id}/jalur).
     */
    public static function ruteTidakBersambung(int $putusSetelahUrutan): self
    {
        return new self(
            'rute_tidak_bersambung',
            'Ruas rute tidak bersambung: ujung ruas ke-'.$putusSetelahUrutan.' bukan pangkal ruas berikutnya.',
            ['putus_setelah_urutan' => $putusSetelahUrutan],
        );
    }

    /**
     * Prediksi diminta padahal belum ada satu pun haul terdahulu yang terekam.
     * Dijawab 409, bukan 200 dengan daftar kosong: "tidak ada prediksi" dan
     * "prediksinya nol" adalah dua kalimat yang sangat berbeda bagi komando.
     */
    public static function dataHistorisKurang(int $haulTerekam): self
    {
        return new self(
            'data_historis_kurang',
            'Prediksi memerlukan data minimal satu haul terdahulu; belum ada data historis yang terekam.',
            ['haul_terekam' => $haulTerekam, 'minimal' => 1],
            409,
        );
    }

    /**
     * Captcha dasbor web tidak lolos verifikasi penyedia, atau tidak dapat
     * diverifikasi sama sekali. Keduanya dijawab sama: ditolak. Captcha yang
     * "lolos karena tidak dapat diperiksa" bukan captcha (docs/21 butir 7).
     */
    public static function captchaTidakSah(): self
    {
        return new self(
            'captcha_tidak_sah',
            'Verifikasi captcha tidak berhasil. Muat ulang halaman lalu coba lagi.',
            [],
            422,
        );
    }

    public static function diLuarLingkup(string $butuh): self
    {
        return new self('di_luar_lingkup', 'Data ini berada di luar lingkup Anda.', ['butuh' => $butuh], 403);
    }

    public function render(): JsonResponse
    {
        $error = ['code' => $this->kode, 'message' => $this->getMessage()];
        if ($this->detail !== []) {
            $error['details'] = $this->detail;
        }

        return response()->json(['error' => $error], $this->status);
    }
}
