<?php

namespace App\Actions\Wa;

use App\Jobs\SusunDrafAi;
use App\Models\PesanWa;
use Illuminate\Database\UniqueConstraintViolationException;
use Illuminate\Support\Carbon;

/**
 * Simpan pesan WA masuk lalu antrekan penyusunan draf AI (docs/06 § Laporan dari WhatsApp).
 *
 * Meta mengirim ulang webhook yang belum di-ACK, jadi idempotensi di sini bukan
 * kehati-hatian berlebih: tanpa UNIQUE `wa_msg_id` satu laporan anak hilang bisa
 * muncul tiga kali di kotak masuk petugas pada saat paling genting.
 */
class TerimaPesanWa
{
    /**
     * @param  array<string, mixed>  $muatan  badan webhook Meta apa adanya
     * @return array{disimpan: int, duplikat: int}
     */
    public function __invoke(array $muatan): array
    {
        $disimpan = 0;
        $duplikat = 0;

        foreach ($this->pesan($muatan) as $satu) {
            $pesan = $this->simpan($satu);
            if ($pesan === null) {
                $duplikat++;

                continue;
            }

            $disimpan++;
            SusunDrafAi::dispatch($pesan->id);
        }

        return ['disimpan' => $disimpan, 'duplikat' => $duplikat];
    }

    /**
     * Ambil pesan teks dari bentuk bersarang Meta. Status pengiriman (`statuses`)
     * dan tipe non-teks diabaikan: keduanya bukan laporan dan tidak perlu AI.
     *
     * @param  array<string, mixed>  $muatan
     * @return list<array<string, mixed>>
     */
    private function pesan(array $muatan): array
    {
        $hasil = [];

        foreach ((array) data_get($muatan, 'entry', []) as $entri) {
            foreach ((array) data_get($entri, 'changes', []) as $perubahan) {
                $nilai = (array) data_get($perubahan, 'value', []);
                $kontak = $this->namaProfil($nilai);

                foreach ((array) data_get($nilai, 'messages', []) as $pesan) {
                    if (! is_array($pesan) || ($pesan['type'] ?? null) !== 'text') {
                        continue;
                    }
                    $pesan['_nama_profil'] = $kontak[(string) ($pesan['from'] ?? '')] ?? null;
                    $hasil[] = $pesan;
                }
            }
        }

        return $hasil;
    }

    /**
     * @param  array<string, mixed>  $nilai
     * @return array<string, string>
     */
    private function namaProfil(array $nilai): array
    {
        $peta = [];
        foreach ((array) data_get($nilai, 'contacts', []) as $kontak) {
            $waId = (string) data_get($kontak, 'wa_id', '');
            $nama = data_get($kontak, 'profile.name');
            if ($waId !== '' && is_string($nama)) {
                $peta[$waId] = $nama;
            }
        }

        return $peta;
    }

    /** @param array<string, mixed> $pesan */
    private function simpan(array $pesan): ?PesanWa
    {
        $waMsgId = (string) ($pesan['id'] ?? '');
        $isi = (string) data_get($pesan, 'text.body', '');
        if ($waMsgId === '' || $isi === '') {
            return null;
        }

        if (PesanWa::where('wa_msg_id', $waMsgId)->exists()) {
            return null;
        }

        try {
            return PesanWa::create([
                'wa_msg_id' => $waMsgId,
                'dari_hp' => (string) ($pesan['from'] ?? ''),
                'nama_profil' => $pesan['_nama_profil'] ?? null,
                'isi' => $isi,
                'diterima_at' => $this->waktu($pesan),
                'jenis' => 'lainnya',
                'status' => 'baru',
            ]);
        } catch (UniqueConstraintViolationException) {
            // Dua webhook kembar tiba bersamaan: yang kalah tetap duplikat, bukan galat.
            return null;
        }
    }

    /** @param array<string, mixed> $pesan */
    private function waktu(array $pesan): Carbon
    {
        $stempel = $pesan['timestamp'] ?? null;

        return is_numeric($stempel) ? Carbon::createFromTimestamp((int) $stempel) : Carbon::now();
    }
}
