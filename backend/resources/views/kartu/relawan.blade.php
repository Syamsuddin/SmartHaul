{{-- Kartu identitas relawan (docs/01 F-01). QR memuat qr_token, bukan NIK (docs/21). --}}
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <title>Kartu Relawan</title>
    <style>
        @page { margin: 0; }
        body { margin: 0; font-family: DejaVu Sans, sans-serif; font-size: 7pt; color: #14281d; }
        .kartu { width: 243.78pt; height: 153.07pt; padding: 8pt 10pt; box-sizing: border-box; }
        .kop { border-bottom: 1pt solid #1f6b43; padding-bottom: 3pt; margin-bottom: 5pt; }
        .kop .nama-acara { font-size: 9pt; font-weight: bold; color: #1f6b43; }
        .kop .sub { font-size: 6pt; color: #4b6358; }
        .isi { width: 100%; }
        .isi td { vertical-align: top; }
        .nama { font-size: 10pt; font-weight: bold; margin-bottom: 2pt; }
        .baris { margin-bottom: 1.5pt; }
        .label { color: #4b6358; }
        .qr { width: 62pt; text-align: center; }
        .qr img { width: 58pt; height: 58pt; }
        .token { font-size: 4.5pt; color: #7b8c84; word-break: break-all; }
        .kaki { position: absolute; bottom: 7pt; left: 10pt; right: 10pt; font-size: 5.5pt; color: #7b8c84; border-top: 0.5pt solid #d6e0da; padding-top: 2pt; }
    </style>
</head>
<body>
<div class="kartu">
    <div class="kop">
        <div class="nama-acara">RELAWAN HAUL ABAH GURU SEKUMPUL</div>
        <div class="sub">Tim Induk Sekumpul &middot; Martapura, Kalimantan Selatan</div>
    </div>

    <table class="isi">
        <tr>
            <td>
                <div class="nama">{{ $relawan->nama_lengkap }}</div>
                <div class="baris"><span class="label">NIK</span> {{ $nik_tersamar ?? '-' }}</div>
                <div class="baris"><span class="label">Divisi</span> {{ $relawan->divisi ?? '-' }}</div>
                <div class="baris"><span class="label">Gol. darah</span> {{ $relawan->golongan_darah ?? '-' }}</div>
                <div class="baris"><span class="label">Organisasi</span> {{ $relawan->organisasi->nama ?? 'Tim Induk' }}</div>
                <div class="baris"><span class="label">Penempatan</span>
                    {{ $relawan->penugasanAktif?->posko?->nama ?? $relawan->penugasanAktif?->peran_lapangan ?? 'Belum ditugaskan' }}
                </div>
            </td>
            <td class="qr">
                <img src="{{ $qr_uri }}" alt="QR relawan">
                <div class="token">{{ $relawan->qr_token }}</div>
            </td>
        </tr>
    </table>

    <div class="kaki">
        Kartu ini sah bila status keanggotaan aktif. Kehilangan kartu dilaporkan ke posko terpadu.
    </div>
</div>
</body>
</html>
