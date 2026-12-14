<?php

namespace App\Actions\Logistik;

use App\Exceptions\GalatDomain;
use App\Models\Barang;
use App\Models\LogAudit;
use App\Models\MutasiLogistik;
use App\Models\Pengguna;
use App\Services\Push\KirimPush;
use App\Support\Kejadian;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Carbon;

/**
 * Catat barang masuk/keluar (docs/06 § Logistik). Idempoten per client_uuid.
 *
 * Pengeluaran melebihi stok ditolak: gudang yang menayangkan stok minus membuat
 * koordinator mengira masih ada barang yang sudah habis.
 *
 * Notifikasi ambang dikirim SEKALI per turun-lintas ambang, ditandai dengan
 * `notifikasi_ambang_at`. Tanpa penanda itu, setiap pengeluaran berikutnya akan
 * mengirim pesan lagi, dan peringatan yang terlalu sering sama tak bergunanya
 * dengan yang tidak pernah datang.
 */
class CatatMutasiLogistik
{
    public function __construct(
        private readonly HitungStokBarang $hitungStok,
        private readonly KirimPush $push,
    ) {}

    /**
     * @param  array{barang_id: string, arah: string, jumlah: float|int, sumber_donatur?: string|null, tujuan?: string|null, client_uuid: string, waktu: string}  $data
     * @return array{status: string, model: Model|\stdClass}
     */
    public function __invoke(Barang $barang, array $data, Pengguna $pengguna): array
    {
        $this->tolakBilaMelebihiStok($barang, $data, $pengguna);
        $sebelum = $barang->diBawahAmbang();

        $hasil = Kejadian::catat(
            'mutasi_logistik',
            $data['client_uuid'],
            fn () => MutasiLogistik::create([
                'id' => $data['client_uuid'],
                'barang_id' => $barang->id,
                'arah' => $data['arah'],
                'jumlah' => $data['jumlah'],
                'sumber_donatur' => $data['sumber_donatur'] ?? null,
                'tujuan' => $data['tujuan'] ?? null,
                'client_uuid' => $data['client_uuid'],
                'waktu' => Carbon::parse($data['waktu']),
                'pengguna_id' => $pengguna->id,
            ]),
            fn () => ($this->hitungStok)($barang),
        );

        if ($hasil['status'] === Kejadian::DITERIMA) {
            $this->kabarkanAmbang($barang->refresh(), $sebelum);
        }

        return $hasil;
    }

    /** @param array{arah: string, jumlah: float|int} $data */
    private function tolakBilaMelebihiStok(Barang $barang, array $data, Pengguna $pengguna): void
    {
        if ($data['arah'] !== 'keluar' || (float) $data['jumlah'] <= (float) $barang->stok_cache) {
            return;
        }

        LogAudit::catat(
            aksi: 'mutasi_logistik_ditolak',
            entitas: 'barang',
            entitasId: $barang->id,
            perubahan: ['alasan' => 'kapasitas_terlampaui', 'diminta' => $data['jumlah'], 'stok' => $barang->stok_cache],
            penggunaId: $pengguna->id,
        );

        throw GalatDomain::kapasitasTerlampaui(
            'Jumlah keluar melebihi stok yang tercatat untuk barang ini.',
            ['stok_sekarang' => (float) $barang->stok_cache, 'satuan' => $barang->satuan],
        );
    }

    private function kabarkanAmbang(Barang $barang, bool $sebelumnyaDiBawah): void
    {
        if (! $barang->diBawahAmbang()) {
            // Naik lagi ke atas ambang: penanda dibersihkan supaya penurunan
            // berikutnya memberi kabar lagi.
            if ($barang->notifikasi_ambang_at !== null) {
                $barang->forceFill(['notifikasi_ambang_at' => null])->save();
            }

            return;
        }

        if ($sebelumnyaDiBawah || $barang->notifikasi_ambang_at !== null) {
            return;
        }

        $this->push->keTopik(
            'logistik',
            'Stok di bawah ambang',
            $barang->nama.' tersisa '.(float) $barang->stok_cache.' '.$barang->satuan.'.',
            ['barang_id' => (string) $barang->id],
        );

        $barang->forceFill(['notifikasi_ambang_at' => now()])->save();
    }
}
