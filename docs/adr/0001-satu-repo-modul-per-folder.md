# ADR-0001: Satu repo, modul dipisah per folder

- Status: Diterima
- Tanggal: 2026-12-14
- Pengusul: mentor

## Konteks

Empat siswa membangun empat modul yang saling bergantung: Sales dan Purchasing mengubah stok, semua modul membuat jurnal. Integrasi antarmodul adalah inti pelajaran ERP.

## Pilihan yang dipertimbangkan

1. Empat repo terpisah: kepemilikan jelas, tetapi integrasi baru teruji di akhir dan rawan gagal.
2. Satu repo, satu folder per modul: integrasi teruji di setiap PR, kepemilikan diatur lewat CODEOWNERS.
3. Satu repo tanpa pemisahan folder: paling cepat di awal, tetapi kode cepat kusut dan tidak jelas siapa pemiliknya.

## Keputusan

Pilihan 2. Setiap modul ada di `app/Modules/<Nama>`, pemiliknya diatur di `.github/CODEOWNERS`, dan komunikasi antarmodul hanya lewat kontrak di `app/Modules/Shared/Contracts`.

## Konsekuensi

- Integrasi diuji CI di setiap PR, bukan di minggu terakhir.
- Konflik Git akan terjadi, dan menyelesaikannya adalah bagian dari latihan.
- PHP tidak melarang satu modul membaca tabel modul lain, jadi aturan ini dijaga lewat code review.
