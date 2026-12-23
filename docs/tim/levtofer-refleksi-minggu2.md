# Refleksi Minggu 2 (Finance)

## 1. Masalah dan 2. Cara ERP mencegahnya

**a. Angka tersimpan sebagai teks**
stok robusta tidak berkurang karena jumlahnya dibaca sebagai teks jadi dilewati SUMIFS
pencegahan: aplikasi hanya menerima angka di kolom qty dan uang

**b. Rumus menunjuk baris yang salah**
saat tabel bergeser atau ditempel di baris lain saldo dan jurnal ikut salah dan kadang tanpa pesan error
Pencegahan: data dihubungkan lewat ID dokumen dan bukan posisi sel dan jurnal dibuat otomatis saat dokumen di post

**c. Stok bisa minus**
di spreadsheet pengiriman 25 kg padahal stok 17 kg tetap bisa diketik dan paling pencegahan hanya dengan warna merah / warning
Pencegahan: aplikasi menolak barang keluar kalau stok tidak cukup seperti di blueprint

## 3. Kenapa data yang sama jangan ditulis di dua tempat?
karena kalau salah satu diubah dan yang lain lupa datanya jadi berbeda dan kita tidak tahu mana yang benar jadi tulis sekali dan tempat lain mengambil dari sana

## 4. Stok di kartu stok vs stok awal di Master Data
stok awal hanya angka pembukaan dan tidak berubah oleh transaksi. stok di kartu stok adalah stok saat ini jadi stok awal ditambah barang masuk dikurangi barang keluar
