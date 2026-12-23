# Refleksi Minggu 2

## 1 & 2. Masalah saat main peran dan cara ERP mencegahnya

1.Data PO saya sempat dobel, ada format blok dan format tabel.
   Pencegahan: ERP hanya punya satu form PO dan nomornya dibuat otomatis.

2.Status PO berbeda di dua tempat (Posted dan Draft).
   Pencegahan: status disimpan di satu tempat, semua bagian membaca data yang sama.

3.Harga satuan sempat terbaca 160.00, bukan 160.000.
   Pencegahan: harga diambil otomatis dari Master Data dan input angka divalidasi.

## 3. Kenapa data yang sama tidak ditulis di dua tempat?
Karena kalau satu diubah dan yang lain lupa, datanya jadi berbeda
dan kita bingung mana yang benar. Kerjanya juga dua kali.

## 4. Stok di kartu stok vs stok awal di Master Data
Stok awal adalah jumlah saat mulai dan tidak berubah karena transaksi.
Stok di kartu stok adalah jumlah terkini: stok awal + masuk - keluar.