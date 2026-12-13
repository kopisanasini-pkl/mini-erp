# ADR-0003: Hutang diakui saat barang diterima

- Status: Usulan, diputuskan setelah diskusi minggu 3 (transaksi simulasi 3 dan 11)
- Tanggal: 2026-12-14
- Pengusul: mentor

## Konteks

Kapan hutang ke supplier dicatat: saat barang diterima di gudang, atau saat tagihan supplier datang? Transaksi 11 (barang datang 80 pack, ditagih 100 pack) menunjukkan keduanya bisa berbeda.

## Pilihan yang dipertimbangkan

1. Saat barang diterima: penerimaan barang membuat jurnal Persediaan (debit) dan Hutang Usaha (kredit). Tagihan supplier tidak membuat jurnal, hanya dicocokkan dengan penerimaan.
2. Saat tagihan datang: penerimaan barang mencatat ke akun perantara "Barang Diterima Belum Ditagih", lalu tagihan memindahkannya ke Hutang Usaha.

## Keputusan (usulan)

Pilihan 1, karena lebih sederhana untuk satu gudang. Tagihan yang melebihi barang yang diterima ditolak, sehingga kasus transaksi 11 muncul sebagai peringatan, bukan selisih diam-diam.

## Konsekuensi

- Purchasing perlu aturan baru (BR) untuk pencocokan tagihan dan penerimaan.
- Laporan hutang dibaca dari jurnal, bukan dari tabel tagihan.
