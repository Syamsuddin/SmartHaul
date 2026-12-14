<?php

namespace App\Actions\Relawan;

use App\Models\LogAudit;
use App\Models\Pengguna;
use App\Models\Relawan;
use Illuminate\Support\Facades\Storage;
use Symfony\Component\HttpKernel\Exception\NotFoundHttpException;

/**
 * Sajikan pas foto / foto KTP dari disk privat. Setiap akses dicatat di log_audit
 * (docs/21): dokumen identitas tidak boleh terbaca tanpa jejak siapa yang membukanya.
 */
class AmbilDokumen
{
    public function __construct(private readonly SimpanDokumenRelawan $dokumen) {}

    /** @return array{isi: string, mime: string} */
    public function __invoke(Relawan $relawan, string $jenis, Pengguna $pengguna): array
    {
        $kolom = SimpanDokumenRelawan::JENIS[$jenis] ?? null;
        $path = $kolom === null ? null : $relawan->{$kolom};

        if (! is_string($path) || $path === '' || ! Storage::disk($this->dokumen->disk())->exists($path)) {
            throw new NotFoundHttpException('Dokumen belum diunggah.');
        }

        LogAudit::catat(
            aksi: 'lihat_dokumen',
            entitas: 'relawan',
            entitasId: $relawan->id,
            perubahan: ['jenis' => $jenis],
            penggunaId: $pengguna->id,
        );

        return [
            'isi' => (string) Storage::disk($this->dokumen->disk())->get($path),
            'mime' => 'image/jpeg',
        ];
    }
}
