/*
 * Uji beban snapshot publik (docs/23 F-10).
 *
 * Yang dibuktikan: p95 < 100 ms dan origin hits ≤ 4 dalam 2 menit. Angka kedua
 * itulah inti rancangannya — snapshot dibangun job berkala, jadi berapa pun jumlah
 * jemaah yang membuka laman, basis data hanya disentuh sekali tiap 30 detik.
 *
 * Jalankan: k6 run -e BASE=https://smarthaul.example tests/k6/snapshot.js
 * Tanpa -e BASE, ia menembak http://localhost:8000.
 */
import http from 'k6/http';
import { check, sleep } from 'k6';
import { Counter, Trend } from 'k6/metrics';

const asal = new Counter('origin_hits');
const umurCache = new Trend('umur_cache_detik');

export const options = {
  scenarios: {
    jemaah: {
      executor: 'ramping-vus',
      startVUs: 50,
      stages: [
        // docs/13 baris 13 menuntut 2.000 VU selama 2 menit. Tangga naiknya pendek
        // dan dataran puncaknya penuh dua menit: yang diuji adalah ketahanan pada
        // beban puncak, bukan kecepatan naiknya.
        { duration: '30s', target: 500 },
        { duration: '30s', target: 2000 },
        { duration: '2m', target: 2000 },
        { duration: '30s', target: 0 },
      ],
      gracefulRampDown: '15s',
    },
  },
  thresholds: {
    // Ambang docs/23 F-10. Keduanya membuat uji ini GAGAL bila dilanggar, bukan
    // sekadar dicatat: ambang yang tidak menggagalkan apa pun tidak menjaga apa pun.
    'http_req_duration{endpoint:snapshot}': ['p(95)<100'],
    'http_req_failed{endpoint:snapshot}': ['rate<0.01'],
    origin_hits: ['count<=4'],

    // Tanpa ambang ini, check() yang GAGAL hanya dicatat dan uji tetap hijau.
    // Akibatnya bukan teoretis: sebuah laman fallback yang menjawab 200 dengan
    // HTML cepat dan X-Cache: HIT akan lolos p95, lolos http_req_failed, dan
    // lolos origin_hits — sementara pemeriksaan JSON-nya diam-diam gagal. Uji
    // beban akan melaporkan hijau pada server yang sama sekali tidak melayani
    // snapshot. Ambang inilah yang membuat tiap check benar-benar mengikat.
    checks: ['rate==1.00'],
  },
};

const BASE = __ENV.BASE || 'http://localhost:8000';

/*
 * Ambang origin_hits sengaja TIDAK ikut naik bersama beban. Itulah intinya:
 * snapshot dibangun job berkala tiap 30 detik, jadi 2.000 jemaah maupun 200
 * jemaah sama-sama hanya boleh menyentuh origin empat kali dalam dua menit
 * (docs/13: origin <= 2 req/menit). Ambang yang ikut membesar bersama beban
 * tidak membuktikan apa pun tentang cache.
 */

export default function () {
  const r = http.get(`${BASE}/api/v1/publik/snapshot`, {
    headers: { Accept: 'application/json' },
    tags: { endpoint: 'snapshot' },
  });

  check(r, {
    'status 200': (res) => res.status === 200,
    'ber-cache-control': (res) => (res.headers['Cache-Control'] || '').includes('max-age'),
    'ada kantong_parkir': (res) => {
      try {
        return Array.isArray(res.json('kantong_parkir'));
      } catch (e) {
        return false;
      }
    },
  });

  // Reverse proxy menandai jawaban yang benar-benar menyentuh origin. Tanpa header
  // itu, setiap jawaban dihitung sebagai origin hit — lebih baik uji ini terlalu
  // galak daripada diam-diam membenarkan cache yang sebenarnya tidak bekerja.
  const cache = (r.headers['X-Cache'] || r.headers['Cf-Cache-Status'] || 'MISS').toUpperCase();
  if (!cache.includes('HIT')) {
    asal.add(1);
  }

  const umur = parseInt(r.headers['Age'] || '0', 10);
  if (!Number.isNaN(umur)) {
    umurCache.add(umur);
  }

  sleep(1);
}
