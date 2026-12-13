# Modul Sales

- Pemilik: @GANTI_SISWA_A
- Buddy reviewer: @GANTI_SISWA_B

> Diisi lewat pull request di minggu 5–7. Hapus kalimat petunjuk (diawali "Petunjuk:") setelah bagiannya terisi.

## Tanggung jawab

Mencatat pesanan customer sampai faktur, termasuk retur. Uang masuk dicatat modul Finance.

## Dokumen

| Dokumen | Kode | Status yang dipakai | Dampak saat Posted |
| --- | --- | --- | --- |
| Sales Order | SO | Draft, Approved, Posted, Closed, Void | Belum ada (bahas transaksi 15: perlu reservasi stok?) |
| Surat Jalan | DO | Draft, Posted, Void | Stok keluar, jurnal HPP/Persediaan |
| Faktur Penjualan | INV | Draft, Posted, Closed, Void | Jurnal Piutang atau Kas / Penjualan |
| Retur Penjualan | RTJ | Draft, Posted, Void | Jurnal retur; stok masuk bila barang layak jual |

## Hak akses

Petunjuk: tabel peran × dokumen × aksi (buat, ubah, setujui, post, void, lihat).

## Alur

Petunjuk: lanjutkan diagram di bawah sampai faktur dan pelunasan.

```mermaid
sequenceDiagram
  actor Customer
  participant Sales
  participant Gudang
  participant Finance
  Customer->>Sales: pesan barang
  Sales->>Sales: buat Sales Order (Draft)
```

## Tabel

Petunjuk: ERD tabel milik modul ini, misalnya `sales_orders`, `sales_order_lines`, `delivery_orders`, `invoices`. Pakai `erDiagram` Mermaid.

## Aturan bisnis modul

| Kode | Aturan | Nama test |
| --- | --- | --- |
| BR-xx | | |

Petunjuk, ide aturan: faktur hanya untuk barang yang sudah dikirim; diskon di atas 5% butuh persetujuan (transaksi 17); retur tidak boleh melebihi qty yang dijual (transaksi 12).

## Kontrak

- Memakai: `StockLedger` (surat jalan, retur), `JournalPoster` (surat jalan, faktur, retur)
- Menyediakan untuk modul lain: Petunjuk: misalnya daftar faktur belum lunas untuk Finance

## User story

Petunjuk: tautan ke issue, misalnya `#12 Sebagai Sales saya ingin membuat Sales Order`.

## Pertanyaan terbuka

- Apakah Sales Order mengurangi stok tersedia (reservasi)? Lihat transaksi 15.
- Bagaimana status faktur yang dibayar sebagian? Lihat transaksi 16.
- Apa yang terjadi bila barang sudah dikirim tapi faktur belum dibuat? Lihat transaksi 14.
