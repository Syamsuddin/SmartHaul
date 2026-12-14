<?php

namespace App\Actions\Ai;

use App\Exceptions\GalatDomain;
use App\Jobs\SusunRingkasanAi;
use App\Models\Haul;
use App\Models\Pengguna;
use App\Models\RingkasanAi;
use App\Services\Claude\AiTidakTersedia;
use App\Support\BatasBiayaAi;

/**
 * Minta ringkasan AI baru (F-13, kontrak POST /ai/ringkasan → 202).
 *
 * Kuota diperiksa DI SINI, bukan hanya di dalam job: pemohon berhak tahu
 * sekarang bahwa batas biaya harian sudah tercapai, bukan menunggu status
 * `gagal` muncul beberapa menit kemudian tanpa sebab yang terlihat.
 */
class MintaRingkasan
{
    public function __construct(private readonly BatasBiayaAi $ai) {}

    /** @param array<string, mixed> $data */
    public function __invoke(array $data, Pengguna $pengguna, ?Haul $haul): RingkasanAi
    {
        if ($haul === null) {
            throw GalatDomain::faseTidakAktif(null);
        }

        if ($this->ai->biayaHariIni() >= $this->ai->batas()) {
            throw AiTidakTersedia::batasBiaya();
        }

        $lingkup = is_string($data['lingkup'] ?? null) ? $data['lingkup'] : 'semua';
        $lingkupId = $data['lingkup_id'] ?? null;

        $this->pastikanDalamLingkup($pengguna, $lingkup, is_string($lingkupId) ? $lingkupId : null);

        $ringkasan = RingkasanAi::create([
            'haul_id' => $haul->id,
            'lingkup' => $lingkup,
            'lingkup_id' => $lingkup === 'semua' ? null : $lingkupId,
            'status' => 'antre',
            'diminta_oleh' => $pengguna->id,
        ]);

        SusunRingkasanAi::dispatch($ringkasan->id);

        return $ringkasan;
    }

    /**
     * Koordinator tidak boleh memesan ringkasan di luar lingkupnya. Tanpa
     * pemeriksaan ini, `lingkup=semua` menjadi jalan pintas untuk membaca
     * keadaan seluruh zona lewat teks ringkasan (docs/05, docs/21).
     */
    private function pastikanDalamLingkup(Pengguna $pengguna, string $lingkup, ?string $lingkupId): void
    {
        if ($pengguna->adalahAdmin()) {
            return;
        }

        $zona = $pengguna->lingkupZonaId();
        $organisasi = $pengguna->lingkupOrganisasiId();

        $boleh = match ($lingkup) {
            'zona_koordinasi' => $lingkupId !== null && $lingkupId === $zona,
            'organisasi' => $lingkupId !== null && $lingkupId === $organisasi,
            default => false,
        };

        if (! $boleh) {
            throw GalatDomain::diLuarLingkup($lingkup);
        }
    }
}
