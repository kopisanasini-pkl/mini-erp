Minggu 2: Levtofer

Master data

1. Produk: KP-ARA — Kopi Arabika Java Preanger Gunung Tilu.
(alasan: Data spesifikasi dan harga dasarnya relatif tetap dan digunakan berulang saat membuat PO, SO, hingga faktur.)
2. Customer: Two Hands Full Coffee dan Yumaju Coffee.
(alasan: Data profil pelanggan, alamat pengiriman, dan syarat pembayaran digunakan berulang setiap kali pelanggan melakukan pemesanan.)
3. Supplier: Koperasi Produsen Kopi Margamulya (KPKM) dan GTP Coffee Pangalengan.
(alasan: Data pemasok jarang berubah dan digunakan berulang saat Purchasing melakukan restock atau Finance membayar tagihan.)
4. Akun: 1-1000 Kas dan 1-1100 Bank BCA.
(alasan: Kode dan nama akun akuntansi digunakan secara konsisten dalam pencatatan jurnal umum dan buku besar.)
5. Syarat Bayar: Tempo 14 Hari / Net 14.
(alasan: Ketentuan jatuh tempo pembayaran digunakan berulang untuk pelanggan yang melakukan pembelian secara kredit.)

Transaksi

1. Penerimaan Pembayaran (RCV) [Finance]: Yumaju Coffee melunasi faktur penjualan sebesar Rp1.050.000 melalui transfer bank.
(alasan: Merupakan kejadian harian saat uang masuk yang merujuk pada master Customer, nomor faktur, serta akun Bank dan Piutang Usaha.)
2. Pembayaran Supplier (PAY) [Finance]: PT Kopi Sana Sini membayar tagihan sebesar Rp1.750.000 kepada Koperasi Produsen Kopi Margamulya.
(alasan: Merupakan kejadian saat uang keluar yang merujuk pada master Supplier serta mengurangi saldo Bank/Kas dan Hutang Usaha.)
3. Purchase Order (PO) [Purchasing]: Memesan 10 kg Green Bean Arabika Java Preanger kepada GTP Coffee Pangalengan.
(alasan: Merupakan kejadian pemesanan stok pada tanggal tertentu yang merujuk pada master Supplier dan Produk.)
4. Surat Jalan (DO) [Gudang]: Mengirimkan 6 kg Roasted Beans Arabika kepada Two Hands Full Coffee.
(alasan: Merupakan kejadian pengiriman fisik barang yang merujuk pada master Customer dan Produk serta mengurangi stok gudang.)
5. Faktur Penjualan (INV) [Sales]: Membuat tagihan sebesar Rp1.050.000 kepada Yumaju Coffee atas pembelian 6 kg biji kopi.
(alasan: Merupakan kejadian penagihan resmi yang merujuk pada master Customer dan Produk untuk mencatat piutang dan pendapatan.)

Dokumen sumber departemen saya


1. Bukti Kas Masuk / Keluar (BKM & BKK)

Kolom yang selalu ada:
• Nomor Dokumen (format: RCV-2026-0001 untuk penerimaan dan PAY-2026-0001 untuk pembayaran).
• Tanggal Transaksi.
• Diterima Dari (BKM) / Dibayarkan Kepada (BKK).
• Uraian / Keterangan Transaksi.
• Nomor Referensi Faktur / Tagihan.
• Metode Pembayaran (Tunai / Transfer Bank / Cek).
• Kode Akun (COA) Lawan.
• Nominal Angka (Rp).
• Terbilang (Huruf).
• Dibuat Oleh / Kasir.
• Disetujui Oleh / Manager Finance.
• Diterima / Disetor Oleh.
• Status Dokumen (Draft / Posted).

2. Jurnal Umum (General Journal)

Kolom yang selalu ada:
• Nomor Jurnal (format: JRN-2026-0001).
• Tanggal Pencatatan.
• Nomor Bukti / Referensi Dokumen Sumber (misalnya INV, RCV, atau PAY).
• Kode Akun (COA).
• Nama Akun.
• Keterangan Singkat Transaksi.
• Ref (tanda centang/checklist posting ke Buku Besar).
• Nominal Debit (Rp).
• Nominal Kredit (Rp).
• Status Posting (Draft / Posted).
