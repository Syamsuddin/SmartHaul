/*
 * Peta jemaah: membaca /api/v1/publik/snapshot lalu menggambarnya di Leaflet.
 *
 * Tanpa kerangka kerja dan tanpa skrip pihak ketiga selain tile OSM (docs/23 F-10).
 * Snapshot dibaca sekali saat muat dan disegarkan berkala; angkanya memang hanya
 * berubah tiap 30 detik di sisi server, jadi memintanya lebih sering sia-sia.
 */
(function () {
    'use strict';

    var SELANG_SEGAR_MS = 60000;
    var PUSAT_MARTAPURA = [-3.4186, 114.8407];

    /*
     * Setelah tiga penyegaran gagal berturut-turut (sekitar tiga menit), lapisan
     * DIHAPUS, bukan dibiarkan terpampang. Peta ini menunjukkan rute resmi dan
     * jalur yang ditutup: arahan yang sudah dicabut tetapi masih terlihat lebih
     * berbahaya daripada peta kosong yang jujur mengaku tidak tahu.
     */
    var BATAS_GAGAL = 3;

    var status = document.getElementById('peta-status');
    var wadah = document.getElementById('peta');
    if (!wadah || typeof L === 'undefined') {
        return;
    }

    var peta = L.map(wadah).setView(PUSAT_MARTAPURA, 13);
    L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
        maxZoom: 18,
        attribution: '&copy; Kontributor OpenStreetMap'
    }).addTo(peta);

    var lapisan = L.layerGroup().addTo(peta);
    var sudahDipaskan = false;
    var gagalBeruntun = 0;
    var terakhirSegar = null;

    var WARNA = {
        parkir: '#1f6b43',
        penuh: '#a4262c',
        hampir_penuh: '#8a6d1f',
        penginapan: '#2d5fa8',
        fasilitas: '#8a6d1f',
        rute: '#a4262c'
    };

    function titik(koordinat, warna, isi) {
        // GeoJSON memakai [lng, lat]; Leaflet memakai [lat, lng]. Pembalikan hanya
        // di satu tempat ini supaya jebakan urutan koordinat tidak menyebar (docs/16).
        return L.circleMarker([koordinat[1], koordinat[0]], {
            radius: 7,
            color: warna,
            fillColor: warna,
            fillOpacity: 0.85,
            weight: 1
        }).bindPopup(isi);
    }

    function aman(teks) {
        var kotak = document.createElement('div');
        kotak.textContent = teks === undefined || teks === null ? '' : String(teks);
        return kotak.innerHTML;
    }

    function gambar(data) {
        lapisan.clearLayers();
        var batas = [];

        (data.kantong_parkir || []).forEach(function (kp) {
            if (!kp.titik || !kp.titik.coordinates) { return; }
            var warna = WARNA[kp.status] || WARNA.parkir;
            var isi = '<strong>' + aman(kp.kode) + '</strong><br>' + aman(kp.nama) +
                '<br>Status: ' + aman(String(kp.status).replace('_', ' ')) +
                (kp.jarak_km !== undefined ? '<br>± ' + aman(kp.jarak_km) + ' km' : '');
            var tanda = titik(kp.titik.coordinates, warna, isi);
            tanda.addTo(lapisan);
            batas.push(tanda.getLatLng());
        });

        (data.penginapan || []).forEach(function (satu) {
            if (!satu.titik || !satu.titik.coordinates) { return; }
            titik(satu.titik.coordinates, WARNA.penginapan,
                '<strong>' + aman(satu.nama) + '</strong><br>' + aman(satu.status || 'tersedia')
            ).addTo(lapisan);
        });

        (data.fasilitas_kebersihan || []).forEach(function (satu) {
            if (!satu.titik || !satu.titik.coordinates) { return; }
            titik(satu.titik.coordinates, WARNA.fasilitas,
                '<strong>' + aman(String(satu.jenis).replace('_', ' ')) + '</strong><br>' +
                aman(satu.nama) + '<br>Kondisi: ' + aman(satu.kondisi || 'baik')
            ).addTo(lapisan);
        });

        (data.rute || []).forEach(function (rute) {
            if (!rute.geom || !rute.geom.coordinates) { return; }
            var garis = rute.geom.coordinates.map(function (k) { return [k[1], k[0]]; });
            L.polyline(garis, { color: WARNA.rute, weight: 4, opacity: 0.8 })
                .bindPopup('<strong>' + aman(rute.kode) + '</strong><br>' + aman(rute.nama))
                .addTo(lapisan);
        });

        // Hanya snapshot pertama yang memaskan pandangan. Memaskannya tiap
        // penyegaran akan melempar balik jemaah yang sedang menggeser peta untuk
        // mencari penginapan — tiap menit, tanpa sebab yang terlihat olehnya.
        if (batas.length > 0 && !sudahDipaskan) {
            peta.fitBounds(L.latLngBounds(batas).pad(0.2));
            sudahDipaskan = true;
        }

        if (status) {
            var jumlah = (data.kantong_parkir || []).length;
            status.textContent = jumlah > 0
                ? jumlah + ' kantong parkir ditampilkan, diperbarui ' + jam(terakhirSegar)
                    + '. Ikuti arahan petugas di lapangan.'
                : 'Belum ada data kantong parkir untuk ditampilkan.';
        }
    }

    function jam(waktu) {
        if (!waktu) { return 'baru saja'; }
        var dua = function (n) { return (n < 10 ? '0' : '') + n; };

        return 'pukul ' + dua(waktu.getHours()) + '.' + dua(waktu.getMinutes());
    }

    function muat() {
        fetch('/api/v1/publik/snapshot', { headers: { Accept: 'application/json' } })
            .then(function (r) {
                if (!r.ok) { throw new Error('status ' + r.status); }
                return r.json();
            })
            .then(function (data) {
                gagalBeruntun = 0;
                terakhirSegar = new Date();
                gambar(data);
            })
            .catch(gagal);
    }

    function gagal() {
        gagalBeruntun += 1;

        if (gagalBeruntun < BATAS_GAGAL) {
            if (status) {
                status.textContent = 'Data terakhir ' + jam(terakhirSegar)
                    + ' dan belum dapat disegarkan. Arahan di lapangan yang berlaku.';
            }

            return;
        }

        // Batas terlampaui: arahan yang ditampilkan tidak lagi dapat dipertanggung-
        // jawabkan, jadi dihapus. Lebih baik jemaah bertanya ke posko daripada
        // mengikuti rute yang mungkin sudah dicabut.
        lapisan.clearLayers();
        if (status) {
            status.textContent = 'Data peta sudah usang dan tidak lagi ditampilkan. '
                + 'Silakan ikuti arahan petugas atau bertanya ke posko terdekat.';
        }
    }

    muat();
    setInterval(muat, SELANG_SEGAR_MS);
})();
