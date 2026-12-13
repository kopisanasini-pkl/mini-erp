# ADR-0004: HPP memakai rata-rata tertimbang

- Status: Usulan, diputuskan setelah diskusi minggu 3 (FIFO vs rata-rata)
- Tanggal: 2026-12-14
- Pengusul: mentor

## Konteks

Harga beli Arabika naik dari Rp160.000 menjadi Rp175.000 per kg (transaksi simulasi 13). Berapa modal per kg Arabika yang terjual setelahnya?

## Pilihan yang dipertimbangkan

1. FIFO: barang yang masuk duluan dianggap keluar duluan. Perlu mencatat sisa per lapisan harga.
2. Rata-rata tertimbang bergerak: setiap barang masuk, HPP dihitung ulang dari seluruh stok.

## Keputusan (usulan)

Pilihan 2. Rumusnya:

HPP baru = (qty lama × HPP lama + qty masuk × harga masuk) ÷ (qty lama + qty masuk)

Contoh transaksi 13: (45 × 160.000 + 20 × 175.000) ÷ 65 = 164.615,3846 per kg. Barang keluar memakai HPP yang berlaku saat itu.

## Konsekuensi

- Setiap mutasi menyimpan `unit_cost` supaya riwayat HPP bisa ditelusuri.
- Mutasi bertanggal mundur (sebelum mutasi terakhir produk itu) membuat HPP harus dihitung ulang. Usulan: tolak mutasi seperti itu dan jadikan aturan bisnis baru.
