# BUILD — Panduan NIB & OSS

Date: 2026-06-26 · Builder run · Type: digital-product (RECOMMENDED idea #1)

## Done ✅
- **`Panduan-NIB-OSS-UMKM.pdf`** — 11 halaman, A4, valid PDF-1.4 (485KB). Asset utama, usable as-is.
- Semua 7 bagian dari scope scout terisi penuh:
  - Bagian 1: NIB + dasar hukum (PP 5/2021) + tabel 3 tingkat risiko
  - Bagian 2: checklist dokumen + tabel 8 kode KBLI umum UMKM
  - Bagian 3: walkthrough 7 langkah, tiap langkah ada ilustrasi layar (text-frame)
  - Bagian 4: 5 kategori error umum + solusi (NIK, KBLI, OTP, portal lambat, password)
  - Bagian 5: 5 langkah pasca-NIB (marketplace, PIRT, Halal, KUR, LKPM)
  - Bagian 6: 8 FAQ
  - Bagian 7: lembar checklist printable
- Cover berwarna + TOC + disclaimer hukum.
- Source HTML (`src/guide.html`) print-styled (@page A4), reproducible via `build.sh`.
- Verified: `pdftotext` extract menunjukkan 95 keyword match (NIB/KBLI/OSS/dll) — konten benar-benar ter-render, bukan halaman kosong.

## Stubbed / disederhanakan
- **Ilustrasi layar = text-frame, bukan screenshot asli.** Keputusan sengaja: (1) menghindari fabrikasi screenshot, (2) tetap akurat saat UI portal berubah, (3) tidak meniru aset resmi. Diberi label jelas di tiap kotak.
- **Cover desain = tipografi + gradient**, belum ada ilustrasi/foto branded.
- KBLI table = 8 kode tersering, bukan daftar lengkap (cukup untuk target makanan/jasa/online shop).

## Next steps (jika dipromosikan)
1. (Opsional) Tambah screenshot asli annotated dari oss.go.id saat ada akun uji — naikkan persepsi nilai. Pastikan tidak melanggar ToS portal & tetap label "rekaan/ilustrasi" bila perlu.
2. Cover grafis lebih menjual (Canva/foto UMKM) untuk thumbnail marketplace.
3. Buat mockup listing copy (judul + deskripsi Tokopedia Digital) — bisa dikerjakan manager.
4. Bundle dengan invoice generator + terbilang converter sebagai "Paket Mulai Usaha".

## Catatan akurasi
Konten faktual (NIB gratis, PP 5/2021, alur risiko rendah NIB terbit seketika, KBLI 10792 makanan ringan, NIK→Dukcapil, PIRT untuk pangan kemasan, Halal self-declare) berbasis pengetahuan umum prosedur OSS RBA. Tidak ada metrik/testimoni/screenshot palsu. Disclaimer "bukan nasihat hukum" tercantum di PDF. Pembeli selalu diarahkan ke oss.go.id resmi.

## Build artifacts
- `src/guide.html` — source
- `build.sh` — render via Chromium headless (Brave/Chrome/chromium fallback)
- `Panduan-NIB-OSS-UMKM.pdf` — deliverable
