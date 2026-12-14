@extends('publik.layout')

@section('judul', 'Haul Abah Guru Sekumpul — Informasi Jemaah')

@section('isi')
    <section class="hero">
        <h1>Haul Abah Guru Sekumpul</h1>
        @if (($haul['ke'] ?? null) !== null)
            <p class="hero__sub">
                Haul ke-{{ $haul['ke'] }}
                @isset($haul['tanggal_puncak']) &middot; puncak {{ $haul['tanggal_puncak'] }} @endisset
                @isset($haul['fase_aktif']) &middot; fase {{ str_replace('_', ' ', $haul['fase_aktif']) }} @endisset
            </p>
        @else
            <p class="hero__sub">Jadwal puncak haul akan diumumkan Tim Induk Sekumpul.</p>
        @endif
        <p class="hero__ajakan"><a class="tombol" href="{{ route('publik.peta') }}">Buka peta jemaah</a></p>
    </section>

    @if ($jalurDitutup !== [])
        <section class="peringatan" role="status">
            <h2>Jalur yang sedang tidak lancar</h2>
            <ul>
                @foreach ($jalurDitutup as $jalur)
                    <li><strong>{{ $jalur['kode'] }}</strong> {{ $jalur['nama'] }} — {{ $jalur['status'] }}</li>
                @endforeach
            </ul>
        </section>
    @endif

    @if ($pengumuman !== [])
        <section class="bagian">
            <h2>Pengumuman</h2>
            @foreach ($pengumuman as $satu)
                <article class="kartu">
                    <h3>{{ $satu['judul'] }}</h3>
                    <p>{{ $satu['isi'] }}</p>
                </article>
            @endforeach
        </section>
    @endif

    <section class="bagian">
        <h2>Kantong parkir</h2>
        @if ($kantongParkir === [])
            <p class="kosong">Data kantong parkir belum tersedia.</p>
        @else
            <div class="kartu-grid">
                @foreach ($kantongParkir as $kp)
                    <article class="kartu kartu--{{ $kp['status'] }}">
                        <h3>{{ $kp['kode'] }} — {{ $kp['nama'] }}</h3>
                        <p class="kartu__status">{{ str_replace('_', ' ', $kp['status']) }}</p>
                        @isset($kp['jarak_km'])
                            <p class="kartu__keterangan">± {{ $kp['jarak_km'] }} km dari kubah</p>
                        @endisset
                        @if ($kp['shuttle'] ?? false)
                            <p class="kartu__keterangan">Tersedia layanan antar-jemput</p>
                        @endif
                    </article>
                @endforeach
            </div>
        @endif
    </section>

    <section class="bagian">
        <h2>Penginapan</h2>
        @if ($penginapan === [])
            <p class="kosong">Data penginapan belum tersedia.</p>
        @else
            <div class="kartu-grid">
                @foreach ($penginapan as $satu)
                    <article class="kartu">
                        <h3>{{ $satu['nama'] }}</h3>
                        <p class="kartu__status">{{ $satu['status'] ?? 'tersedia' }}</p>
                        @isset($satu['kategori'])<p class="kartu__keterangan">{{ $satu['kategori'] }}</p>@endisset
                    </article>
                @endforeach
            </div>
        @endif
    </section>

    <section class="bagian">
        <h2>Fasilitas kebersihan</h2>
        @if ($fasilitas === [])
            <p class="kosong">Data fasilitas belum tersedia.</p>
        @else
            <ul class="daftar-ringkas">
                @foreach ($fasilitas as $satu)
                    <li>{{ str_replace('_', ' ', $satu['jenis']) }} — {{ $satu['nama'] }}
                        <span class="lencana">{{ str_replace('_', ' ', $satu['kondisi'] ?? 'baik') }}</span>
                    </li>
                @endforeach
            </ul>
        @endif
    </section>

    @if ($tautan !== [])
        <section class="bagian">
            <h2>Tautan</h2>
            <ul class="daftar-ringkas">
                @foreach ($tautan as $satu)
                    <li><a href="{{ $satu['url'] }}" rel="noopener noreferrer">{{ $satu['label'] }}</a></li>
                @endforeach
            </ul>
        </section>
    @endif
@endsection
