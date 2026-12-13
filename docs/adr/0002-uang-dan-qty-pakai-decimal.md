# ADR-0002: Uang dan qty disimpan sebagai DECIMAL, bukan FLOAT

- Status: Diterima
- Tanggal: 2026-12-14
- Pengusul: mentor

## Konteks

Tipe float tidak bisa menyimpan angka seperti 0,1 dengan tepat. Di PHP, `var_dump(0.1 + 0.2)` menghasilkan `float(0.30000000000000004)`. Di aplikasi akuntansi, selisih satu rupiah saja sudah membuat neraca saldo tidak seimbang.

## Pilihan yang dipertimbangkan

1. FLOAT di database dan PHP: paling mudah, tetapi hasil hitungan bisa meleset.
2. Integer rupiah: tepat untuk uang, tetapi HPP rata-rata butuh angka di belakang koma.
3. DECIMAL di database, string di PHP, dihitung dengan bcmath: tepat, sedikit lebih repot.

## Keputusan

Pilihan 3.

- Kolom uang: `DECIMAL(18,2)`. Kolom qty dan harga per unit, termasuk HPP: `DECIMAL(18,4)`.
- Di model Eloquent pakai cast `decimal:2` atau `decimal:4`, sehingga nilainya berupa string.
- Hitungan memakai `bcadd`, `bcsub`, `bcmul`, `bcdiv` dengan skala yang ditulis jelas.
- bcmath memotong angka, tidak membulatkan. Finance membuat satu fungsi pembulatan di `app/Modules/Shared`, dan semua modul memakainya.

## Konsekuensi

- Test membandingkan string, misalnya `expect($hpp)->toBe('164615.3846')`.
- Dilarang memakai operator `+ - * /` langsung pada nilai uang. Ini dicek saat code review.
