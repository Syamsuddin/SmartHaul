{{-- Kerangka laman publik. Tanpa skrip pihak ketiga; aset seluruhnya lokal (docs/23 F-10). --}}
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="Informasi resmi penyelenggaraan Haul Abah Guru Sekumpul: kantong parkir, jalur, penginapan, dan fasilitas.">
    <title>@yield('judul', 'Haul Abah Guru Sekumpul')</title>
    <link rel="stylesheet" href="{{ asset('css/publik.css') }}">
    @stack('kepala')
</head>
<body>
<header class="kop">
    <a class="kop__merek" href="{{ route('publik.landing') }}">SmartHaul</a>
    <nav class="kop__menu">
        <a href="{{ route('publik.landing') }}">Beranda</a>
        <a href="{{ route('publik.peta') }}">Peta</a>
    </nav>
</header>

<main>
    @yield('isi')
</main>

<footer class="kaki">
    <p>Tim Induk Sekumpul &middot; Martapura, Kabupaten Banjar, Kalimantan Selatan</p>
    <p class="kaki__catatan">Data diperbarui berkala. Ikuti arahan petugas di lapangan.</p>
</footer>
@stack('kaki')
</body>
</html>
