@extends('publik.layout')

@section('judul', 'Peta Jemaah — Haul Abah Guru Sekumpul')

@push('kepala')
    <link rel="stylesheet" href="{{ asset('vendor/leaflet/leaflet.css') }}">
@endpush

@section('isi')
    <section class="bagian bagian--rapat">
        <h1>Peta jemaah</h1>
        <p class="kosong" id="peta-status">Memuat data peta…</p>
        <div id="peta" class="peta" role="application" aria-label="Peta kantong parkir, penginapan, dan fasilitas"></div>
        <ul class="legenda">
            <li><span class="legenda__tanda legenda__tanda--parkir"></span> Kantong parkir</li>
            <li><span class="legenda__tanda legenda__tanda--penginapan"></span> Penginapan</li>
            <li><span class="legenda__tanda legenda__tanda--fasilitas"></span> Fasilitas kebersihan</li>
            <li><span class="legenda__tanda legenda__tanda--rute"></span> Rute resmi</li>
        </ul>
    </section>
@endsection

@push('kaki')
    <script src="{{ asset('vendor/leaflet/leaflet.js') }}"></script>
    <script src="{{ asset('js/peta.js') }}" defer></script>
@endpush
