# Blueprint Mini ERP: PT Kopi Sana Sini

> Versi 0.1, kerangka dari mentor. Rincian tiap modul ditulis siswa di `docs/modules/` lewat pull request pada minggu 5–7. Perubahan pada file ini hanya lewat PR yang disetujui mentor.

## 1. Tujuan

Mini ERP untuk PT Kopi Sana Sini, distributor kopi fiktif dengan satu gudang di Padalarang. Sistem mencatat pembelian, penjualan, stok, dan jurnal akuntansi yang saling terhubung: satu dokumen yang di-post di satu modul otomatis mengubah kartu stok dan jurnal.

**Ukuran berhasil:** 20 transaksi simulasi PKL bisa dijalankan di aplikasi, dan hasilnya (kas, stok, laba kotor) sama dengan hitungan manual di minggu 2–4.

## 2. Batasan

### Dikerjakan

- 4 modul: Sales, Purchasing, Inventory, Finance, ditambah kontrak bersama (Shared)
- Dokumen dengan status, nomor otomatis, void, dan jejak audit
- Kartu stok dengan HPP rata-rata tertimbang
- Jurnal otomatis dari setiap dokumen yang di-post
- Laporan: kartu stok, umur piutang, neraca saldo, laba rugi sederhana
- Import data awal dari Excel (minggu 14)

### Tidak dikerjakan

| Tidak dikerjakan | Penggantinya |
| --- | --- |
| Banyak gudang | Satu gudang |
| Banyak mata uang | Rupiah saja |
| Pajak (PPN, PPh) | Harga dianggap sudah final |
| Banyak cabang atau perusahaan | Satu perusahaan |
| Persetujuan berjenjang | Satu level, oleh peran Direktur |
| Penawaran harga dan permintaan pembelian | Langsung Sales Order dan Purchase Order |
| Cetak PDF semua dokumen | Hanya faktur penjualan |
| Aplikasi mobile dan API publik | Admin panel web saja |

Fitur di luar daftar "Dikerjakan" butuh ADR dan persetujuan mentor. Daftar "Tidak dikerjakan" ini yang menjaga proyek tetap muat dalam 4 bulan.

## 3. Teknologi

| Bagian | Pilihan |
| --- | --- |
| Framework | Laravel |
| Admin panel (form, tabel, CRUD) | Filament, dipasang di minggu 8 |
| Database | SQLite untuk lokal dan CI; MySQL Laragon boleh untuk lokal |
| Test | Pest, dijalankan dengan `php artisan test` |
| Gaya kode | Laravel Pint |
| Hitungan uang | String desimal dan ekstensi bcmath (ADR-0002) |

## 4. Aktor dan hak akses

| Peran | Dimainkan oleh | Boleh |
| --- | --- | --- |
| Sales | Siswa A | Membuat dan mem-post Sales Order, faktur, retur; melihat stok |
| Purchasing | Siswa B | Membuat dan mem-post Purchase Order dan tagihan supplier |
| Gudang | Siswa C | Mem-post penerimaan barang dan surat jalan (konfirmasi fisik), penyesuaian stok, stock opname |
| Finance | Siswa D | Mencatat pembayaran masuk dan keluar, jurnal umum, semua laporan |
| Direktur | Mentor | Menyetujui dokumen yang butuh persetujuan; melihat semua |
| Admin | Mentor | Mengelola user dan master data |

Matriks hak akses per dokumen ditulis di dokumen modul masing-masing.

## 5. Alur besar antarmodul

```mermaid
flowchart LR
  subgraph Purchasing
    PO[Purchase Order] --> GR[Penerimaan Barang]
    GR --> BILL[Tagihan Supplier]
  end
  subgraph Sales
    SO[Sales Order] --> DO[Surat Jalan]
    DO --> INV[Faktur Penjualan]
  end
  subgraph Finance
    PAY[Pembayaran Supplier]
    RCV[Penerimaan Pembayaran]
  end
  subgraph Shared
    SL[(Kartu Stok)]
    GL[(Jurnal)]
  end
  GR -- stok masuk --> SL
  DO -- stok keluar --> SL
  GR -- jurnal --> GL
  DO -- jurnal HPP --> GL
  INV -- jurnal --> GL
  BILL --> PAY
  PAY -- jurnal --> GL
  INV --> RCV
  RCV -- jurnal --> GL
```

Alur rinci per modul (siapa melakukan apa, dokumen apa yang terbit) digambar di `docs/modules/`.

## 6. Dokumen dan status

| Dokumen | Kode | Modul | Butuh persetujuan Direktur |
| --- | --- | --- | --- |
| Sales Order | SO | Sales | Ya, bila ada diskon di atas 5% |
| Surat Jalan | DO | Sales | Tidak |
| Faktur Penjualan | INV | Sales | Tidak |
| Retur Penjualan | RTJ | Sales | Tidak |
| Purchase Order | PO | Purchasing | Ya, bila total di atas Rp5.000.000 |
| Penerimaan Barang | GR | Purchasing | Tidak |
| Tagihan Supplier | BILL | Purchasing | Tidak |
| Penyesuaian Stok | ADJ | Inventory | Ya, selalu |
| Stock Opname | OPN | Inventory | Tidak; penyesuaian yang dihasilkannya yang disetujui |
| Penerimaan Pembayaran | RCV | Finance | Tidak |
| Pembayaran Supplier | PAY | Finance | Tidak |
| Jurnal Umum | JU | Finance | Ya, selalu |

Format nomor: `KODE-TAHUN-URUT`, misalnya `SO-2027-0001` (BR-05). Batas 5% dan Rp5.000.000 boleh diubah lewat ADR.

```mermaid
stateDiagram-v2
  [*] --> Draft
  Draft --> Approved: disetujui Direktur
  Draft --> Posted: post (dokumen tanpa persetujuan)
  Approved --> Posted: post
  Draft --> [*]: dihapus (hanya Draft)
  Posted --> Closed: selesai atau lunas
  Posted --> Void: void, dengan mutasi dan jurnal pembalik
```

| Status | Arti |
| --- | --- |
| Draft | Masih bisa diubah dan dihapus; belum berdampak ke stok atau jurnal |
| Approved | Sudah disetujui; tidak bisa diubah lagi |
| Posted | Sudah sah; stok dan jurnal sudah berubah; terkunci (BR-02) |
| Closed | Selesai, misalnya faktur sudah lunas |
| Void | Dibatalkan dengan dokumen pembalik; tetap terlihat untuk jejak audit |

## 7. Data inti bersama

```mermaid
erDiagram
  PRODUCTS ||--o{ STOCK_MOVEMENTS : "punya"
  ACCOUNTS ||--o{ JOURNAL_LINES : "dipakai di"
  JOURNAL_ENTRIES ||--|{ JOURNAL_LINES : "berisi"
  JOURNAL_ENTRIES |o--o| JOURNAL_ENTRIES : "membalik"
  PRODUCTS {
    bigint id PK
    string code UK
    string name
    string unit
    decimal purchase_price
    decimal sale_price
  }
  PARTNERS {
    bigint id PK
    string name
    string type "customer atau supplier"
    int payment_term_days
  }
  STOCK_MOVEMENTS {
    bigint id PK
    bigint product_id FK
    date date
    decimal qty "plus masuk, minus keluar"
    decimal unit_cost
    string source_type "jenis dokumen asal"
    bigint source_id
    string note
    bigint created_by
  }
  ACCOUNTS {
    bigint id PK
    string code UK
    string name
    string type "aset, kewajiban, modal, pendapatan, beban"
  }
  JOURNAL_ENTRIES {
    bigint id PK
    string number UK
    date date
    string description
    string source_type
    bigint source_id
    bigint reversal_of_id FK "terisi bila ini jurnal pembalik"
  }
  JOURNAL_LINES {
    bigint id PK
    bigint journal_entry_id FK
    bigint account_id FK
    decimal debit
    decimal credit
  }
```

- Tabel `stock_movements`, `journal_entries`, dan `journal_lines` hanya boleh di-INSERT. Tidak ada UPDATE atau DELETE (BR-02, BR-04).
- Saldo stok sebuah produk = jumlah semua `qty` di `stock_movements` untuk produk itu.
- Tabel milik modul (misalnya `sales_orders`, `purchase_orders`) digambar di dokumen modul masing-masing.

## 8. Aturan bisnis inti

| Kode | Aturan | Pemilik test |
| --- | --- | --- |
| BR-01 | Barang keluar ditolak bila membuat saldo stok minus | Inventory |
| BR-02 | Dokumen Posted tidak bisa diubah atau dihapus; koreksi hanya lewat Void yang membuat mutasi stok dan jurnal pembalik | Semua modul |
| BR-03 | Setiap jurnal minimal dua baris, dan total debit sama dengan total kredit | Finance |
| BR-04 | Saldo stok hanya berubah lewat kontrak `StockLedger` | Inventory |
| BR-05 | Nomor dokumen unik dan berurutan per jenis per tahun, tetap aman walau dua dokumen dibuat bersamaan | Inventory dan Finance |
| BR-06 | HPP memakai rata-rata tertimbang yang dihitung ulang setiap ada barang masuk (ADR-0004) | Inventory |

Aturan BR-07 dan seterusnya diusulkan siswa lewat issue berlabel `aturan-bisnis`, lalu dicatat di dokumen modul. Setiap aturan wajib punya minimal satu test yang namanya diawali kodenya, misalnya `test('BR-01 barang keluar ditolak kalau stok tidak cukup')`.

## 9. Kontrak antarmodul

Sebuah modul tidak boleh mengubah tabel milik modul lain. Komunikasi antarmodul hanya lewat kontrak di `app/Modules/Shared/Contracts/`.

| Kontrak | Pemilik implementasi | Dipakai oleh |
| --- | --- | --- |
| `StockLedger` | Inventory | Purchasing (penerimaan barang), Sales (surat jalan, retur), Inventory (penyesuaian) |
| `JournalPoster` | Finance | Semua modul saat dokumen di-post atau di-void |

### Pemetaan jurnal (usulan awal)

| Dokumen di-post | Mutasi stok | Debit | Kredit |
| --- | --- | --- | --- |
| Penerimaan Barang | + qty, harga = harga PO | Persediaan | Hutang Usaha |
| Tagihan Supplier | Tidak ada | Tidak ada jurnal; dicocokkan dengan penerimaan barang (ADR-0003) | |
| Pembayaran Supplier | Tidak ada | Hutang Usaha | Kas |
| Surat Jalan | − qty, harga = HPP rata-rata saat itu | HPP | Persediaan |
| Faktur Penjualan | Tidak ada | Piutang Usaha, atau Kas bila tunai | Penjualan |
| Penerimaan Pembayaran | Tidak ada | Kas | Piutang Usaha |
| Retur Penjualan, nilai jual | Tidak ada | Retur Penjualan | Piutang Usaha atau Kas |
| Retur Penjualan, barang layak jual kembali ke stok | + qty, harga = HPP saat dijual | Persediaan | HPP |
| Penyesuaian Stok, barang kurang | − qty | Beban Selisih Persediaan | Persediaan |
| Penyesuaian Stok, barang lebih | + qty | Persediaan | Beban Selisih Persediaan |

### Bagan akun

| Kode | Nama | Jenis |
| --- | --- | --- |
| 1-1000 | Kas | Aset |
| 1-1100 | Piutang Usaha | Aset |
| 1-1200 | Persediaan | Aset |
| 2-1000 | Hutang Usaha | Kewajiban |
| 3-1000 | Modal | Modal |
| 4-1000 | Penjualan | Pendapatan |
| 4-1100 | Retur Penjualan | Pengurang pendapatan |
| 5-1000 | Harga Pokok Penjualan | Beban |
| 6-1000 | Beban Selisih Persediaan | Beban |

## 10. Data awal (seeder)

| Kode | Produk | Satuan | Harga beli (Rp) | Harga jual (Rp) | Stok awal |
| --- | --- | --- | --- | --- | --- |
| KP-ARA | Kopi Arabika Java Preanger | kg | 160.000 | 210.000 | 20 |
| KP-ROB | Kopi Robusta | kg | 90.000 | 125.000 | 20 |
| KP-HOU | House Blend | kg | 120.000 | 165.000 | 30 |
| SU-UHT | Susu UHT | liter | 17.500 | 20.000 | 60 |
| SI-VAN | Sirup vanila 750 ml | botol | 85.000 | 110.000 | 12 |
| CUP-12 | Cup plastik 12 oz isi 50 | pack | 30.000 | 42.000 | 40 |

| Partner | Jenis | Syarat bayar |
| --- | --- | --- |
| Kafe Senja | Customer | Tunai |
| Kedai Rindu | Customer | Tunai |
| Warkop Mang Ujang | Customer | Tunai |
| Hotel Bukit Asri | Customer | Tempo 30 hari |
| Kebun Kopi Pangalengan Jaya | Supplier | Tempo 14 hari |
| CV Robusta Lampung Makmur | Supplier | Tempo 14 hari |
| Toko Bahan Kafe Sentosa | Supplier | Tunai |
| PT Plastik Rapi | Supplier | Tempo 14 hari |

Jurnal saldo awal: Kas Rp50.000.000 dan Persediaan Rp11.870.000 di debit, Modal Rp61.870.000 di kredit. Nilai persediaan = stok awal × harga beli.

## 11. Irisan tipis pertama (Sprint 1, minggu 8–9)

Sebelum tiap modul dibuat lengkap, satu alur ujung ke ujung harus jalan dulu dalam versi paling sederhana:

1. Purchasing membuat dan mem-post PO 10 kg Arabika @Rp160.000.
2. Gudang mem-post penerimaan barang: kartu stok +10, jurnal Persediaan/Hutang Usaha.
3. Sales membuat Sales Order 3 kg Arabika untuk Kafe Senja, tunai.
4. Gudang mem-post surat jalan: kartu stok −3, jurnal HPP/Persediaan.
5. Sales mem-post faktur Rp630.000: jurnal Kas/Penjualan.

**Selesai bila:** saldo Arabika 27 kg (20 + 10 − 3), neraca saldo seimbang, dan satu test ujung ke ujung di `tests/Feature/AlurUjungKeUjungTest.php` lulus. Boleh tanpa persetujuan, tanpa void, dan tanpa tampilan yang rapi. Setelah ini lulus, baru tiap modul dipertebal.

## 12. Keputusan arsitektur (ADR)

| No | Keputusan | Status |
| --- | --- | --- |
| [ADR-0001](adr/0001-satu-repo-modul-per-folder.md) | Satu repo, modul dipisah per folder | Diterima |
| [ADR-0002](adr/0002-uang-dan-qty-pakai-decimal.md) | Uang dan qty disimpan sebagai DECIMAL, bukan FLOAT | Diterima |
| [ADR-0003](adr/0003-hutang-diakui-saat-barang-diterima.md) | Hutang diakui saat barang diterima | Usulan, diputuskan setelah diskusi minggu 3 |
| [ADR-0004](adr/0004-hpp-rata-rata-tertimbang.md) | HPP memakai rata-rata tertimbang | Usulan, diputuskan setelah diskusi minggu 3 |

Keputusan baru: salin `docs/adr/0000-template.md`, beri nomor berikutnya, ajukan lewat PR.

## 13. Glosarium

| Istilah | Arti |
| --- | --- |
| SO | Sales Order, pesanan dari customer |
| PO | Purchase Order, pesanan ke supplier |
| GR | Goods Receipt, penerimaan barang |
| DO | Delivery Order, surat jalan |
| HPP | Harga pokok penjualan, modal barang yang terjual |
| COA | Chart of accounts, daftar akun |
| Post | Mengesahkan dokumen sehingga berdampak ke stok dan jurnal |
| Void | Membatalkan dokumen Posted dengan dokumen pembalik |
| Kartu stok | Riwayat mutasi satu produk; saldonya = jumlah semua mutasi |
