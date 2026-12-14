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
