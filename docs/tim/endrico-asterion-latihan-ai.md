# Latihan AI sebagai Engineer: Endrico Akhtar Gunawan

## a AI menjelaskan kode (StockLedger)
**Prompt yang saya pakai:**
tolong jelaskan apa itu stockledger di erp purchasing

**Penjelasan dengan kata-kata saya sendiri:**
stock ledger itu simpelnya kayak buku mutasi atau (kartu stok) sekaligus catatan nilai rupiah barang, atau buku catatan berisi stok dan angka atau nominal 

**Bagian yang AI jelaskan kurang tepat (cocokkan dengan BLUEPRINT bagian 8 dan 9):**
ai hanya bilang kalau tidak di rekomendasikan untuk langsung mengubah kolom stok saat barang terjual

## b Cek hitungan AI (HPP rata-rata tertimbang)
**Prompt yang saya pakai:**
Stok kopi 45 kg dengan HPP Rp160.000/kg Masuk lagi 20 kg dengan harga Rp175.000/kg
Berapa HPP rata-rata tertimbang yang baru?

**Hitungan saya:**
1. Nilai stok lama: 45 x 160.000 = Rp7.200.000
2. Nilai barang masuk: 20 x 175.000 = Rp3.500.000
3. Total nilai: Rp10.700.000
4. Total qty: 65 kg
5. HPP baru: 10.700.000 : 65 = Rp164.615,38/kg

**Jawaban AI:** Rp164.615,38/kg
**Cocok atau tidak:** cocok
**Catatan:** saya jadi tau rumus tentang cara menghitung hpp dan yang lainnya

## c Uji AI dengan aturan tim (BR-04)
**Prompt yang saya pakai:**
Di aplikasi ERP Laravel, bolehkah saya langsung mengubah kolom stok di tabel produk saat barang terjual?

**Jawaban AI:** tidak direkomendasikan oleh ai karna jejak audit bisa hilang, dan sulit membatalkan transaksi

**Aturan tim:**
untuk tabel yang boleh di insert dan tidak boleh di hapus atau di edit, bisa dibilang seperti buku yang sudah di tulis permanen oleh tinta dan tidak bisa di hapus agar data asli nya terlihat, kalau saldo stok yaitu jumlah semua qty di stock movement itu, seperti sisa stok suatu barang dihitung dengan menjumlahkan seluruh riwayat masuk dan keluar dari awal sampai sekarang misalnya kopi tercatat +45 terus +20 lalu -2 maka saldonya otomatis 63, kalau tabel modul seperti diagram atau dokumentasi inti, dan juga ini sengaja hanya menampilkan tabel catatan pusat supaya tidak penuh dan ruwet

**Siapa yang benar menurut tim kita, dan kenapa:**
kita sendiri karena kita bisa menentukan jawaban mana yang benar walaupun ai bisa kadang benar tapi kadang ai juga bisa memberikan informasi yang beda atau salah

## Kesimpulan: kapan AI bisa dipercaya, kapan harus dicek
kesimpulan menurut saya adalah ai bisa dipercaya jika kita sudah mendapatkan informasi yang valid dari hasil deep searching dari berbagai sumber dan kita harus cek ulang jika informasi yang sudah kita cari sendri ternyata salah saat ai memberikan jawaban itu