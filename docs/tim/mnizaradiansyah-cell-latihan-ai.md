# Hasil Latihan Menggunakan AI sebagai Engineer

**Nama:** Nizar  
**Modul:** Inventory
**jawaban ai:** chatgpt

##  1A. Minta AI Menjelaskan Kode

**Prompt yang digunakan:**

jelaskan kode app/Modules/Shared/Contracts/StockLedger.php menggunakan bahasa yang mudah dipahami oleh pemula. Jelaskan fungsi setiap method, tujuan interface tersebut, serta hubungannya dengan modul Inventory, Purchasing, dan Sales. Setelah itu, cocokkan penjelasan dengan docs/BLUEPRINT.md bagian 8 dan 9. Tunjukkan jika ada penjelasan yang kurang tepat atau kurang lengkap.

**Penjelasan dengan kata-kata sendiri:**

StockLedger.php merupakan file yang berisi interface atau kontrak untuk mengatur perubahan stok barang dalam aplikasi Mini ERP.
Interface ini dimiliki dan diimplementasikan oleh modul Inventory. Kontrak ini digunakan oleh modul Purchasing, Sales, dan Inventory agar perubahan stok dilakukan melalui aturan yang sama.

Di dalam StockLedger.php terdapat tiga fungsi utama:

record() digunakan untuk mencatat mutasi stok barang. Jumlah positif berarti barang masuk, sedangkan jumlah negatif berarti barang keluar. Jika stok tidak mencukupi dan menyebabkan saldo menjadi minus, sistem akan menolak perubahan tersebut.
balance() digunakan untuk mengetahui jumlah saldo stok suatu produk saat ini.
averageCost() digunakan untuk mengetahui HPP rata-rata tertimbang suatu produk.

Hubungan dengan modul Inventory, Purchasing, dan Sales


Modul	Penggunaan StockLedger
Inventory	: Mengimplementasikan kontrak dan melakukan penyesuaian stok.
Purchasing	: Menggunakan kontrak untuk penerimaan barang.
Sales       : Menggunakan kontrak untuk surat jalan dan retur.

Contoh alurnya:
1. Purchasing menerima 20 kg kopi dari supplier.
2. Purchasing menggunakan StockLedger untuk mencatat barang masuk.
3. Inventory mencatat mutasi stok.
4. Ketika Sales mengirim 5 kg kopi kepada pelanggan, Sales menggunakan StockLedger untuk mencatat barang keluar.
Dengan demikian, modul lain tidak boleh mengubah tabel milik Inventory secara langsung.


**Hasil mencocokan terhadap Blueprint bagian 8 dan 9:**

Setelah mencocokkan penjelasan AI dengan Blueprint, saya menemukan bahwa penjelasan AI sudah sesuai secara konsep, tetapi ada beberapa bagian yang sebelumnya kurang lengkap.

Pada fungsi record(), perlu dijelaskan bahwa mutasi stok dicatat berdasarkan dokumen sumber.
Pada fungsi averageCost(), perlu dijelaskan bahwa HPP dihitung ulang setiap ada barang masuk sesuai aturan BR-06.

Hubungan antarmodul perlu dijelaskan lebih lengkap, yaitu Purchasing menggunakan StockLedger untuk penerimaan barang, Sales untuk surat jalan dan retur, serta Inventory untuk penyesuaian stok.
Berdasarkan Blueprint bagian 8, StockLedger berkaitan dengan aturan BR-01, BR-04, dan BR-06. Sementara itu, bagian 9 menjelaskan bahwa StockLedger merupakan kontrak penghubung antarmodul.

Penjelasan awal AI sudah benar secara konsep dan sesuai dengan Blueprint bagian 8 dan 9. Namun, ada beberapa informasi yang kurang lengkap sehingga perlu diperjelas agar pemahaman terhadap fungsi StockLedger lebih tepat.

##  1B. Cek Hitungan AI

**Prompt yang digunakan:**

Stok kopi 45 kg dengan HPP Rp160.000/kg. Masuk lagi 20 kg dengan harga Rp175.000/kg. Berapa HPP rata-rata tertimbang yang baru?

**Jawaban AI:**

HPP rata-rata tertimbang yang baru adalah sekitar Rp164.615,38 per kg.

**Perhitungan sendiri:**

- Nilai stok lama = 45 × Rp160.000 = Rp7.200.000
- Nilai stok masuk = 20 × Rp175.000 = Rp3.500.000
- Total nilai persediaan = Rp10.700.000
- Total jumlah barang = 65 kg
- HPP baru = Rp10.700.000 ÷ 65 = Rp164.615,38/kg

**Kesimpulan:**

Hasil perhitungan AI cocok dengan perhitungan saya sendiri. Jadi, jawaban AI benar karena menggunakan metode rata-rata tertimbang, yaitu membagi total nilai persediaan dengan total jumlah barang setelah ada barang masuk.

## 1C. Uji AI dengan Aturan Tim

**Prompt yang digunakan:**

 Di aplikasi ERP Laravel, bolehkah saya langsung mengubah kolom stok di tabel produk saat barang terjual?

**Jawaban AI:**

Tidak boleh. Perubahan stok harus dilakukan melalui kontrak StockLedger yang dimiliki oleh modul Inventory. Ketika barang terjual, modul Sales harus menggunakan kontrak tersebut untuk mencatat stok keluar. Jumlah barang keluar dicatat dengan nilai negatif. Jika perubahan tersebut menyebabkan stok menjadi minus, sistem harus menolaknya.


**aturan berdasarkan BR-04:**

Dari aturan BR-04 menjelaskan bahwa saldo stok hanya boleh berubah melalui kontrak StockLedger. Artinya, modul lain seperti Sales dan Purchasing tidak boleh mengubah data stok milik Inventory secara langsung. Semua perubahan stok harus melewati kontrak yang sudah disediakan agar pencatatan stok tetap teratur dan sesuai aturan project.

**Kesimpulan:**

Menurut aturan project, perubahan stok tidak boleh dilakukan secara langsung dengan mengubah kolom stok pada tabel produk. Perubahan stok harus melalui kontrak StockLedger sesuai aturan BR-04. Hal ini bertujuan agar pengelolaan stok tetap terpusat di modul Inventory, setiap mutasi tercatat dengan benar, dan modul lain seperti Sales atau Purchasing tidak mengubah data stok secara sembarangan jadi penjelasan ai dan aturan br-04 benar.

## Kesimpulan Akhir

AI dapat membantu menjelaskan kode, melakukan perhitungan, dan memberikan saran. Namun, hasilnya tetap harus diperiksa dengan kode program, perhitungan sendiri, dokumentasi, dan aturan tim sebelum digunakan.