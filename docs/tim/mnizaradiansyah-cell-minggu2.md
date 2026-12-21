# Minggu 2: mnizaradiansyah-cell

## Master data
1. Kopi Arabika Java Preanger (alasan: merupakan data produk yang disimpan untuk digunakan berulang kali dalam transaksi pembelian dan penjualan).
2. Kopi Robusta (alasan: merupakan jenis produk berbeda yang memiliki data dan jumlah stok tersendiri).
3. Kafe Senja (alasan: data customer yang digunakan saat melakukan penjualan).
4. Kebun Kopi Pangalengan Jaya (alasan: data supplier yang digunakan saat melakukan pembelian).
5. Akun Persediaan (alasan: digunakan untuk mencatat nilai persediaan dalam jurnal).

## Transaksi
1. Purchase Order (alasan: mencatat pesanan barang kepada supplier).
2. Penerimaan Barang (alasan: mencatat barang yang diterima dari supplier).
3. Surat Jalan (alasan: mencatat barang yang dikeluarkan untuk dikirim kepada customer).
4. Penyesuaian Stok (alasan: mencatat perubahan stok karena barang lebih atau kurang).
5. Faktur Penjualan (alasan: mencatat tagihan penjualan kepada customer).

Nomor 2, 3, dan 4 berkaitan langsung dengan pekerjaan Gudang.

## Dokumen sumber departemen inventory (gudang)

### Penerimaan Barang
Kolom yang selalu ada:
- Nomor penerimaan barang
- Tanggal penerimaan
- Nama supplier
- Nomor PO
- Kode dan nama barang
- Jumlah barang
- Satuan
- Kondisi barang
- Petugas penerima

### Surat Jalan
Kolom yang selalu ada:
- Nomor surat jalan
- Tanggal pengiriman
- Nama customer
- Alamat pengiriman
- Kode dan nama barang
- Jumlah barang
- Satuan
- Nama pengirim
- Tanda tangan penerima

### Kartu Stok
Kolom yang selalu ada:
- Tanggal
- Nomor dokumen
- Keterangan
- Barang masuk
- Barang keluar
- Saldo stok
- Harga satuan atau HPP