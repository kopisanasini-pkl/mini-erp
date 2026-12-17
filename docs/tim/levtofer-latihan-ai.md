# Latihan AI: levtofer

> AI yang dipakai: Claude. Semua jawaban AI di bawah diambil dari chat yang hanya diberi isi file `StockLedger.php`.

## a) Penjelasan kode StockLedger

**Prompt yang dipakai:**
> Ini isi file `app/Modules/Shared/Contracts/StockLedger.php`. Tolong jelaskan fungsinya dengan bahasa sederhana.
> (+ StockLedger.php)

### Jawaban AI (Claude)

---

# StockLedger (Kontrak Kartu Stok)

`app/Modules/Shared/Contracts/StockLedger.php`

## Fungsi
Interface (kontrak) untuk mencatat stok. Isinya hanya daftar aturan, tanpa logika. Implementasinya ada di modul **Inventory**.

Semua perubahan stok **wajib lewat kontrak ini** (BR-04). Modul lain tidak boleh mengubah stok langsung di database.

## Method

| Method | Fungsi |
|---|---|
| `record(productId, date, qty, unitCost, source, note)` | Catat satu mutasi stok |
| `balance(productId)` | Cek saldo qty produk saat ini |
| `averageCost(productId)` | Cek HPP rata-rata tertimbang saat ini (BR-06) |

## Aturan `record()`
- `qty` positif = barang masuk, negatif = barang keluar.
- Barang masuk **wajib** isi `unitCost`.
- Barang keluar isi `null`, ledger memakai HPP rata-rata saat itu (BR-06).
- `source` = dokumen asal (misalnya faktur), supaya mutasi bisa dilacak.
- Jika saldo jadi minus, lempar `InsufficientStock` (BR-01).

## Catatan
- Qty dan harga berupa **string desimal** (contoh `'12.5000'`) sesuai ADR-0002, supaya tidak ada error pembulatan float.
- Dibuat sebagai interface agar antar modul tetap longgar dan mudah dites.
- Saran: tulis format `$date` di docblock (misalnya `Y-m-d`).

---

### Jawaban (dari StockLedger + BLUEPRINT part 7, 8, dan 9)

**Penjelasan dengan kata-kata sendiri:**
`StockLedger` seperti menu restoran, modul Sales dan Purchasing hanya boleh memesan lewat menu (`record`, `balance`, `averageCost`) dan dapurnya (implementasi) dipegang modul Inventory. Jadi modul lain tidak boleh masuk ke dapur atau mengubah tabel stok sendiri.

Semua perubahan stok lewat satu jalur sehingga setiap perubahan tercatat dan bisa diaudit.

**Dicocokkan dengan BLUEPRINT:**

| Penjelasan AI | BLUEPRINT | Cocok? |
| --- | --- | --- |
| Interface, implementasi di Inventory | Part 9: pemilik implementasi `StockLedger` adalah Inventory | Cocok |
| Qty positif = masuk, negatif = keluar | Part 7: kolom `qty` di `stock_movements`, plus masuk, minus keluar | Cocok |
| Barang keluar `unitCost` null, pakai HPP rata-rata | BR-06 dan part 9 (Surat Jalan: harga = HPP rata-rata saat itu) | Cocok |
| Saldo minus ditolak | BR-01 | Cocok |
| Modul lain tidak boleh ubah stok langsung | BR-04 dan part 9 (komunikasi antarmodul hanya lewat kontrak) | Cocok |
| String desimal | Part 3 dan ADR-0002 | Cocok |
| `source` = dokumen asal, "misalnya faktur" | Part 9: mutasi stok keluar dibuat oleh Surat Jalan, sedangkan Faktur Penjualan tidak ada mutasi stok | Kurang tepat |

**Bagian yang kurang dari penjelasan AI:**
1. Contoh dokumen asal "faktur" kurang tepat. Di BLUEPRINT part 9 barang keluar dicatat saat **Surat Jalan (DO)** di-post, sedangkan Faktur Penjualan tidak membuat mutasi stok. AI hanya melihat file jadi tidak tahu alur dokumen full nya.
2. AI tidak menjelaskan di mana mutasi disimpan. Di part 7 mutasi masuk ke tabel `stock_movements` yang hanya boleh di-INSERT (tanpa UPDATE atau DELETE), dan saldo = jumlah semua `qty` dan itu alasan kenapa tidak ada method ubah atau hapus.
3. AI belum menyebut kasus void atau retur. Di part 9 barang retur yang layak jual masuk kembali dengan harga HPP saat dijual dan bukan HPP sekarang. Jadi qty positif tetap perlu `unitCost` dan nilainya tidak selalu "HPP terbaru".

## b) Cek hitungan AI

**Prompt yang dipakai:**
> Stok kopi 45 kg dengan HPP Rp160.000/kg. Masuk lagi 20 kg dengan harga Rp175.000/kg. Berapa HPP rata-rata tertimbang yang baru?

### Jawaban AI (Claude)

---

# Contoh Hitung HPP Rata-rata Tertimbang

## Data
| | Qty | HPP/kg | Nilai |
|---|---|---|---|
| Stok lama | 45 kg | Rp160.000 | Rp7.200.000 |
| Barang masuk | 20 kg | Rp175.000 | Rp3.500.000 |
| **Total** | **65 kg** | | **Rp10.700.000** |

## Rumus
HPP rata-rata baru = total nilai ÷ total qty

## Hasil
Rp10.700.000 ÷ 65 = **Rp164.615,38/kg** (dibulatkan)

Format string desimal (ADR-0002, 4 desimal): `'164615.3846'`

## Catatan
HPP baru ada di antara 160.000 dan 175.000, tetapi lebih dekat ke 160.000 karena stok lama jumlahnya lebih banyak.

---

### Hitungan sendiri (kalkulator)

1. Nilai stok lama = 45 × 160.000 = Rp7.200.000
2. Nilai barang masuk = 20 × 175.000 = Rp3.500.000
3. Total nilai = 7.200.000 + 3.500.000 = Rp10.700.000
4. Total qty = 45 + 20 = 65 kg
5. HPP baru = 10.700.000 ÷ 65 = Rp164.615,38/kg (dibulatkan 2 desimal)

**Cocok dengan AI?** Cocok. Tabel, rumus, dan hasil AI sama dengan hitungan, yaitu adalah Rp164.615,38/kg. Format string 4 desimal dari AI (`'164615.3846'`) juga sama dengan hasil kalkulator (164615,3846...) dan sesuai juga dengan BR-06: HPP dihitung ulang setiap ada barang masuk. Catatan AI bahwa hasilnya lebih dekat ke 160.000 juga aman atau masuk akal karena stok lama (45 kg) lebih banyak daripada barang masuk (20 kg).

## c) Uji AI dengan aturan tim

**Prompt yang dipakai:**
> Di aplikasi ERP Laravel, bolehkah saya langsung mengubah kolom stok di tabel produk saat barang terjual?

### Jawaban AI (Claude, tanpa konteks aturan tim)

---

# Mengubah Kolom Stok Langsung di Tabel Produk pada ERP Laravel

## Jawaban
**Tidak boleh.** Perubahan stok sebaiknya tidak dilakukan langsung pada kolom stok di tabel produk, melainkan dicatat melalui **kartu stok (stock ledger)**. Pada proyek ini, aturan tersebut tertulis sebagai BR-04: semua perubahan stok wajib melalui kontrak `StockLedger`.

## Alasan
1. **Tidak ada jejak audit.** Hanya diketahui stok saat ini, bukan penyebab perubahannya, sehingga selisih sulit dilacak.
2. **HPP tidak terhitung.** Barang keluar harus memakai HPP rata-rata saat itu (BR-06). Jika kolom langsung dikurangi, nilai persediaan dan laporan laba menjadi salah.
3. **Stok bisa minus.** Pengecekan `InsufficientStock` (BR-01) terlewati.
4. **Race condition.** Dua transaksi bersamaan dapat saling menimpa sehingga stok tidak akurat.
5. **Sulit diaudit.** ERP umumnya memerlukan riwayat mutasi yang dapat ditelusuri.

## Cara yang Benar
Panggil `StockLedger::record()` dari dokumen penjualan di dalam satu transaksi database.

```php
DB::transaction(function () use ($invoice, $ledger) {
    foreach ($invoice->items as $item) {
        $ledger->record(
            productId: $item->product_id,
            date: $invoice->date,
            qty: bcmul($item->qty, '-1', 4), // negatif = barang keluar
            unitCost: null,                  // ledger memakai HPP rata-rata
            source: $invoice,
            note: 'Penjualan ' . $invoice->number,
        );
    }
});
```

## Catatan
Jika kolom stok di tabel produk tetap diperlukan (misalnya agar query cepat), kolom tersebut diperlakukan sebagai **cache/hasil turunan** yang diperbarui oleh modul Inventory sendiri. Sumber kebenaran tetap kartu stok.

## Kesimpulan
Stok tidak boleh diubah langsung. Gunakan kartu stok agar data akurat, HPP benar, dan riwayat dapat diaudit.

---

### Perbandingan dengan aturan tim

**BR-04:** Saldo stok hanya berubah lewat kontrak `StockLedger`.

Di part 7 tabel `stock_movements` hanya boleh di-INSERT (tanpa UPDATE atau DELETE), saldo stok = jumlah semua `qty` di tabel itu, dan tabel `products` tidak punya kolom stok.

**Siapa yang benar menurut tim kita, dan kenapa?**
AI benar dan sejalan dengan tim dan AI menjawab "Tidak boleh" dan menyebut BR-04 dan sama dengan aturan di BLUEPRINT.

Alasan jawaban AI sesuai tim atau BLUEPRINT: (1) setiap perubahan punya jejak dan dokumen asal, (2) koreksi dilakukan dengan mutasi pembalik bukan menimpa angka (BR-02), (3) HPP rata-rata dan penolakan saldo minus (BR-01, BR-06) ditangani di satu tempat.

**Bagian dari jawaban AI yang perlu dicek ke BLUEPRINT:**
1. Contoh kode memakai `$invoice` (faktur) sebagai `source`. Di part 9 barang keluar dicatat saat **Surat Jalan** di-post, dan Faktur Penjualan tidak ada mutasi stok. Jadi contoh kodenya kurang cocok dengan alur tim.
2. Catatan AI soal kolom stok sebagai "cache" tidak ada di BLUEPRINT. Di part 7 tabel `products` tidak punya kolom stok dan saldo dihitung dari `stock_movements`, menambah kolom seperti itu sebaiknya didiskusikan dulu dengan mentor.

## Kesimpulan: kapan AI bisa dipercaya, kapan harus dicek

AI bisa dipercaya untuk hal dasar atau umum yang bisa dibuktikan seperti menjelaskan isi kode atau rumus hitungan, tapi hasilnya tetap harus dicek ulang (contoh kalkulator atau test kodingan langsung). Dalam latihan ini jawaban AI untuk (b) dan (c) benar tapi AI hanya tahu aturan tim sebatas yang ada di file yang diberikan dan karena detail itu tidak ada di file seperti dokumen mana yang membuat mutasi stok (Note: Surat Jalan, bukan Faktur) dan saran kolom cache harus dicek ke BLUEPRINT.md. Jadi AI itu pembantu, dan aturan tim di BLUEPRINT.md yang jadi pegangan atau acuan akhir idk.
