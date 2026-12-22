#!/usr/bin/env python3
"""Gerbang blueprint terpadu: kontrak <-> manifest <-> dokumen <-> rute backend.

Dijalankan dari akar repo. Butuh PyYAML (`pip install pyyaml`).
  python3 scripts/validate_terpadu.py          periksa saja
  python3 scripts/validate_terpadu.py --tulis  periksa, lalu perbarui docs/_KETERLACAKAN.md
Keluar 1 bila ada [FAIL]. [WARN] = pekerjaan yang belum selesai, bukan kontradiksi.
"""
import json
import re
import sys
from pathlib import Path

try:
    import yaml
except ImportError:
    sys.exit("PyYAML belum terpasang: pip install pyyaml")

METODE = ("get", "post", "put", "patch", "delete")
hitung = {"FAIL": 0, "WARN": 0, "PASS": 0}


def lapor(tingkat, pesan):
    hitung[tingkat] += 1
    print(f"[{tingkat}] {pesan}")


def periksa(lulus, pesan, gagal="", tingkat="FAIL"):
    lapor("PASS" if lulus else tingkat, pesan if lulus else f"{pesan} -> {gagal}")


def baca_operasi(kontrak):
    """[(METODE, path, [fitur], ringkasan)] dari openapi.yaml."""
    hasil = []
    for path, isi in kontrak["paths"].items():
        for metode in METODE:
            if metode in isi:
                op = isi[metode]
                asal = str(op.get("x-asal") or isi.get("x-asal") or "").split()
                hasil.append((metode.upper(), path, asal, op.get("summary", "")))
    return hasil


def bentuk(path):
    """Samakan nama parameter: /relawan/{id} == /relawan/{relawan}."""
    return "/" + re.sub(r"\{[^}]+\}", "{}", path).strip("/")


def baca_rute(berkas):
    pola = re.compile(r"Route::(get|post|put|patch|delete)\(\s*'([^']+)'")
    return {(m.upper(), bentuk(p)) for m, p in pola.findall(berkas.read_text(encoding="utf-8"))}


def tabel_di_07(teks):
    """Baris pertama tiap tabel server; bagian basis data lokal di perangkat dilewati."""
    teks = re.sub(r"(?ms)^## Basis data lokal.*?(?=^## )", "", teks)
    nama = re.findall(r"(?m)^\| ([a-z][a-z_]+) \|", teks)
    return nama


def main():
    akar = Path(".")
    manifest = json.loads((akar / "docs/_MANIFEST.json").read_text(encoding="utf-8"))
    kontrak = yaml.safe_load((akar / "kontrak/openapi.yaml").read_text(encoding="utf-8"))
    req = manifest["requirements"]
    peta, anggaran = req["blueprint_map"], req["blueprint_map"]["budget"]
    fitur = {f["id"]: f["name"] for f in req["features"]}
    halaman, tabel = peta["pages"], peta["tables"]
    operasi = baca_operasi(kontrak)

    # 1. Versi: satu angka di empat tempat.
    versi, pin = str(kontrak["info"]["version"]), manifest["split"]["contract_version"]
    periksa(versi == pin, f"1. Pin manifest = info.version ({versi})", f"pin {pin}")
    for nama in ("docs/27_API_CONTRACT.md", "kontrak/KONTRAK.md", "CLAUDE.md"):
        periksa(versi in (akar / nama).read_text(encoding="utf-8"), f"1. {nama} menyebut {versi}", "versi lain atau hilang")

    # 2. Plafon Peta Rancangan.
    for label, ada, batas in (
        ("operasi API", len(operasi), anggaran["rute"]),
        ("halaman", len(halaman), anggaran["halaman"]),
        ("tabel", len(tabel), anggaran["tabel"]),
    ):
        periksa(ada == batas, f"2. Jumlah {label} = plafon ({batas})", f"ada {ada}")

    # 3. Asal: tidak ada baris yatim, tidak ada fitur kosong.
    yatim = [f"{m} {p}" for m, p, a, _ in operasi if not a or set(a) - set(fitur)]
    yatim += [x["name"] for x in halaman + tabel if not x["asal"] or set(x["asal"]) - set(fitur)]
    periksa(not yatim, "3. Semua operasi, halaman, dan tabel punya fitur asal", ", ".join(yatim))
    kosong = [f for f in fitur if not any(f in a for _, _, a, _ in operasi) or not any(f in h["asal"] for h in halaman)]
    periksa(not kosong, "3. Tiap fitur punya operasi API dan halaman", ", ".join(kosong))
    prd = set(re.findall(r"(?m)^\| (F-\d\d) \|", (akar / "docs/01_PRD.md").read_text(encoding="utf-8")))
    periksa(prd == set(fitur), "3. Daftar fitur docs/01 = manifest", str(prd ^ set(fitur)))

    # 4. Tabel docs/07 = manifest, tanpa duplikat; migrasi bila ada.
    di_dok = tabel_di_07((akar / "docs/07_DATA_MODEL.md").read_text(encoding="utf-8"))
    harap = {t["name"] for t in tabel}
    periksa(sorted(di_dok) == sorted(harap), "4. Tabel docs/07 = manifest", str(set(di_dok) ^ harap or "ada duplikat"))
    migrasi = akar / "backend/database/migrations"
    if migrasi.is_dir():
        dibuat = set()
        for f in migrasi.glob("*.php"):
            dibuat |= set(re.findall(r"Schema::create\(\s*'([a-z_]+)'", f.read_text(encoding="utf-8")))
        periksa(harap <= dibuat, "4. Semua tabel docs/07 ada di migrasi", ", ".join(sorted(harap - dibuat)))

    # 5. Halaman docs/26 memuat setiap halaman manifest.
    teks26 = (akar / "docs/26_UI_CONVENTIONS.md").read_text(encoding="utf-8")
    hilang = [h["name"] for h in halaman if h["name"] not in teks26]
    periksa(not hilang, "5. Semua halaman tercantum di docs/26", ", ".join(hilang))

    # 6. Rute backend terhadap kontrak.
    status = {}
    berkas_rute = akar / "backend/routes/api.php"
    if berkas_rute.is_file():
        rute = baca_rute(berkas_rute)
        kunci = {(m, bentuk(p)): (m, p) for m, p, _, _ in operasi}
        status = {asli: k in rute for k, asli in kunci.items()}
        liar = sorted(f"{m} {p}" for m, p in rute - set(kunci))
        periksa(not liar, "6. Tidak ada rute backend di luar kontrak", ", ".join(liar))
        belum = [f"{m} {p}" for (m, p), ada in status.items() if not ada]
        periksa(not belum, f"6. Operasi berkode {len(status) - len(belum)}/{len(status)}", "belum: " + ", ".join(belum), "WARN")
    else:
        lapor("WARN", "6. backend/routes/api.php tidak ada; cek rute dilewati.")

    # 7. Rujukan path lama dua paket tidak boleh tersisa.
    sisa = [str(f) for f in [*akar.glob("docs/*.md"), akar / "CLAUDE.md", akar / "INDEX.md"]
            if re.search(r"\.\./kontrak|(backend|frontend)/docs/", f.read_text(encoding="utf-8"))]
    periksa(not sisa, "7. Tidak ada rujukan ke susunan dua paket lama", ", ".join(sisa), "WARN")

    if "--tulis" in sys.argv:
        tulis_keterlacakan(akar, versi, fitur, halaman, operasi, tabel, status)

    print("\nRingkas: " + "  ".join(f"{k}={v}" for k, v in hitung.items()))
    return 1 if hitung["FAIL"] else 0


def tulis_keterlacakan(akar, versi, fitur, halaman, operasi, tabel, status):
    b = ["# Keterlacakan fitur", "",
         f"Dihasilkan `scripts/validate_terpadu.py --tulis` dari kontrak v{versi}, manifest, dan `backend/routes/api.php`. Jangan disunting tangan.",
         "Tanda ○ = operasi belum berkode di backend. Satu operasi atau tabel bisa muncul di lebih dari satu fitur.", "",
         "| Fitur | Halaman | Operasi API (berkode/total) | Tabel |", "|---|---|---|---|"]
    for kode, nama in fitur.items():
        ops = [(m, p) for m, p, a, _ in operasi if kode in a]
        jadi = sum(status.get(o, False) for o in ops)
        daftar = "<br>".join(f"`{m} {p}`" + ("" if status.get((m, p), False) else " ○") for m, p in ops)
        b.append(f"| **{kode}** {nama} | " + "<br>".join(h["name"] for h in halaman if kode in h["asal"])
                 + f" | {jadi}/{len(ops)}<br>{daftar} | " + "<br>".join(t["name"] for t in tabel if kode in t["asal"]) + " |")
    (akar / "docs/_KETERLACAKAN.md").write_text("\n".join(b) + "\n", encoding="utf-8")
    print("[INFO] docs/_KETERLACAKAN.md diperbarui.")


if __name__ == "__main__":
    sys.exit(main())
