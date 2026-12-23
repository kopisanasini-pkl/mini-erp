# Refleksi Minggu 2: mnizaradiansyah-cell

## 1. 3 Masalah atau Kebingungan Saat Main Peran
1. Nomor dokumen sempat tidak sama antar-departemen karena masih tercampur baris contoh kemarin, jadi harus dicek ulang biar cocok.
2. Waktu transaksi pembelian tunai (Susu UHT dan Sirup), sempat bingung apakah barangnya tetap harus dicatat masuk ke Gudang dan Kartu Stok atau tidak.
3. Kalau satu transaksi ada lebih dari satu barang (seperti pesanan Kafe Senja), di spreadsheet harus dipecah jadi dua baris dan kadang angka yang di-copy terbaca sebagai teks sehingga rumus saldo stoknya tidak jalan.

## 2. Bagaimana Aplikasi ERP Bisa Mencegah Masalah Tersebut?
1. Nomor dokumen dibuat otomatis oleh sistem dan bisa langsung dipilih dari daftar PO/SO yang ada, jadi tidak bakal salah ketik atau lompat nomor.
2. Alur antar-bagian sudah otomatis terhubung di sistem, jadi setiap pembelian barang pasti langsung masuk ke bagian Gudang untuk dicatat stoknya.
3. Di aplikasi ERP tidak perlu repot bikin baris manual atau takut salah format rumus karena stok otomatis bertambah/berkurang dan langsung menolak kalau stoknya kurang.

## 3. Kenapa Data yang Sama (Misal Surat Jalan) Sebaiknya Tidak Ditulis di Dua Tempat?
Karena kalau ditulis di dua tempat (misalnya di tab Sales dan tab Gudang), datanya gampang beda atau selisih kalau salah satu lupa update. Lebih aman dicatat di satu tempat saja (di Gudang) dan bagian lain tinggal merujuk ke nomor dokumennya.

## 4. Apa Bedanya "Stok di Kartu Stok" dengan "Kolom Stok Awal di Master Data"?
- **Kolom stok awal di Master Data** itu angka patokan jumlah barang saat pertama kali sistem dipakai (angkanya tetap, tidak berubah).
- **Stok di Kartu Stok** itu catatan sisa stok terbaru yang terus berubah-ubah setiap ada barang masuk atau keluar.
