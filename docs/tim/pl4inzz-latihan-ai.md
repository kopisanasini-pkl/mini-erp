# Latihan Menggunakan AI sebagai Engineer

## A. Meminta AI Menjelaskan Kode

`StockLedger` adalah interface atau kontrak yang mengatur proses perubahan dan pencatatan stok. Kontrak ini nantinya diimplementasikan oleh modul Inventory dan digunakan oleh modul lain seperti Sales dan Purchasing.

Terdapat tiga fungsi utama di dalam `StockLedger`:

1. `record()` digunakan untuk mencatat mutasi stok masuk dan keluar.
2. `balance()` digunakan untuk mengetahui jumlah stok yang tersedia saat ini.
3. `averageCost()` digunakan untuk mengetahui HPP rata-rata tertimbang suatu produk.

Setelah saya bandingkan dengan BLUEPRINT bagian 8 dan 9, penjelasan AI sudah sesuai dengan aturan BR-04, BR-01, dan BR-06.

**Kesimpulan:**

Menurut saya, penjelasan `Stockledger` dari AI (ChatGPT) cukup sesuai dengan isi `BLUEPRINT.md` di bagian 8 dan 9. Dari kode tersebut, saya jadi paham bahwa `Stockledger` digunakan sebagai penghubung untuk mengatur perubahan stock. Ada 3 fungsi utama, mencatat stock masuk dan keluar, melihat jumlah stock saat ini, dan mengetahui HPP (Harga Pokok Penjualan) rata-rata barang. Hal yang menurut saya kurang tepat adalah `Stockledger` hanya interface atau kontrak sedangkan proses penerapannya diproses modul inventory

## B. Memeriksa Hitungan AI

**Data yang diketahui:**
- Stok awal: 45 kg × Rp160.000 = Rp7.200.000.
- Stok masuk: 20 kg × Rp175.000 = Rp3.500.000.
- Total nilai stok = Rp10.700.000.
- Total kuantitas stok = 65 kg.

**Perhitungan HPP rata-rata tertimbang:**

HPP rata-rata = Total nilai stok ÷ Total kuantitas stok

HPP rata-rata = Rp10.700.000 ÷ 65

Hasil = **Rp164.615,38 per kg**

**Kesimpulan:**

Setelah saya coba hitung ulang secara manual, hasil dari AI (ChatGPT) sudah benar. Total stok setelah barang masuk adalah 65 kilo, dengan total nilai persediaan sebesar RP10.700.000. Total nilai tersebut dibagi dengan jumlah stok, didapatkan HPP (Harga Pokok Penjualan) rata-rata baru sebesar RP164.615,38 per kilo. Jadi, perhitungan AI sudah sesuai dengan hasil perhitungan saya sendiri.

## C. Menguji AI dengan Aturan Tim

**Pertanyaan:** Bolehkah langsung mengubah kolom stok di tabel produk saat barang terjual?

**Jawaban:** Tidak boleh.

Berdasarkan aturan BR-04, saldo stok hanya boleh berubah melalui kontrak `StockLedger`. Setiap perubahan stok harus dicatat sebagai mutasi pada kartu stok. Modul Sales tidak boleh mengubah tabel milik Inventory secara langsung.

**Kesimpulan:**

Menurut saya, mengubah jumlah stok secara langsung di tabel produk saat barang terjual itu tidak boleh. Karena dari aturan BR-04, setiap perubahan stok harus melalui kontrak `Stockledger`. Dengan begitu, setiap barang yang masuk atau keluar tetap tercatat dengan jelas dan stok bisa dihitung dari catatan mutasinya. Jadi, meskipun cara mengubah stok secara langsung terlihat lebih mudah, kita tetap harus mengikuti aturan tim agar data stok tidak berantakan dan setiap perubahan bisa dilacak.

## D. Kesimpulan Akhir: Kapan AI Bisa Dipercaya?

Menurut saya, AI bisa dipercaya saat jawaban yang dikasih sudah diperiksa dan sesuai dengan sumber atau aturan yang digunakan. AI memang bisa membantu kita memahami kode, menghitung sesuatu, dan mencari solusi dengan lebih cepat. Namun, kita tidak boleh langsung menerima semua jawabannya begitu saja. Kita tetap harus mengecek kembali hasilnya, misalnya dengan membaca dokumentasi, membandingkan dengan BLUEPRINT, atau menghitung secara manual. Jadi, AI bisa menjadi alat bantu yang sangat berguna, tetapi keputusan akhir tetap harus berdasarkan pemahaman dan pengecekan kita sendiri.