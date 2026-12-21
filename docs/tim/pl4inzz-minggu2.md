# Minggu 2: Mikael

## Master Data

1. **Kopi Arabika Java Preanger (KP-ARA)**  
   Alasan: Termasuk data produk yang digunakan berulang kali dalam transaksi penjualan maupun pembelian. Data produk tidak perlu dibuat ulang setiap ada transaksi.

2. **Kopi Robusta (KP-ROB)**  
   Alasan: Merupakan produk yang dijual oleh PT Kopi Sana Sini. Nama, kode, satuan, dan harga produk digunakan sebagai referensi ketika membuat pesanan.

3. **Kafe Senja**  
   Alasan: Merupakan customer yang melakukan pembelian produk. Data customer dapat digunakan kembali setiap kali ada transaksi penjualan.

4. **Hotel Bukit Asri**  
   Alasan: Merupakan customer yang memiliki syarat pembayaran tempo 30 hari. Data ini perlu disimpan agar tidak perlu memasukkan identitas dan ketentuan pembayaran berulang kali.

5. **Kebun Kopi Pangalengan Jaya**  
   Alasan: Merupakan supplier yang menyediakan barang untuk perusahaan. Data supplier digunakan kembali ketika perusahaan melakukan pembelian barang.

## Transaksi

1. **Sales Order (SO)**  
   Alasan: Digunakan untuk mencatat pesanan barang dari customer, termasuk produk dan jumlah yang dipesan. Transaksi ini termasuk bagian dari departemen Sales.

2. **Surat Jalan (DO)**  
   Alasan: Digunakan sebagai dokumen pengiriman barang kepada customer setelah pesanan diproses. Transaksi ini termasuk bagian dari alur departemen Sales.

3. **Faktur Penjualan (INV)**  
   Alasan: Digunakan untuk mencatat tagihan atas barang yang dijual kepada customer. Dokumen ini menjadi dasar penagihan pembayaran. Transaksi ini termasuk bagian dari departemen Sales.

4. **Purchase Order (PO)**  
   Alasan: Digunakan untuk mencatat pesanan barang yang dilakukan perusahaan kepada supplier sebelum barang diterima.

5. **Penerimaan Barang (GR)**  
   Alasan: Digunakan untuk mencatat barang yang sudah diterima dari supplier. Setelah diposting, penerimaan barang akan menambah stok dan menghasilkan jurnal sesuai alur perusahaan.

## Dokumen Sumber Departemen Saya

### 1. Sales Order (SO)

Kolom yang umum terdapat pada dokumen:

- Nomor Sales Order
- Tanggal pesanan
- Nama customer
- Alamat customer atau alamat pengiriman
- Syarat pembayaran (tunai atau kredit)
- Kode dan nama produk
- Kuantitas barang
- Harga satuan
- Jumlah harga setiap barang
- Subtotal dan total pesanan
- Tanggal pengiriman atau catatan tambahan

### 2. Faktur Penjualan (INV)

Kolom yang umum terdapat pada dokumen:

- Nomor faktur
- Tanggal faktur
- Nama dan alamat customer
- Nomor Sales Order atau referensi pesanan
- Nomor Surat Jalan jika ada
- Kode dan nama barang
- Kuantitas barang
- Harga satuan
- Total harga setiap barang
- Subtotal
- Diskon jika ada
- Total tagihan
- Tanggal jatuh tempo
- Syarat atau informasi pembayaran

## Referensi Dokumen

1. Contoh formulir Sales Order: https://repositori.ukwms.ac.id/id/eprint/11663/7/LAMPIRAN.pdf
2. Contoh Faktur Penjualan: https://repository.stie-mce.ac.id/63/18/19.%20LAMPIRAN.pdf