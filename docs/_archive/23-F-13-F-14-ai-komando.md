# Arsip kriteria — F-13 F-14 AI komando

> Diterima pada B7. Verifikasi: `php artisan test --filter="Ai|Prediksi"`.

## F-13 F-14 AI komando (`AiTest`, unit `PrediksiStatistik`)
- `POST /ai/ringkasan` → 202; job dengan `ClaudeFake` → `status=selesai`, `rekomendasi[]` ≥ 1; biaya tercatat `pemakaian_ai`; setelah biaya ≥ batas harian → 503.
- `POST /prediksi` tanpa `data_historis` → 409 `data_historis_kurang`; dengan 1 haul (metrik `kp_r4_puncak` per KP) → `prediksi` per objek dengan `rentang_bawah ≤ nilai ≤ rentang_atas`, `metode=median_historis`.
- **Verifikasi:** `php artisan test --filter="Ai|Prediksi"`.
