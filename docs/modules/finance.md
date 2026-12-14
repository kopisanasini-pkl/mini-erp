# Modul Finance

- Pemilik: @levtofer
- Buddy reviewer: @mnizaradiansyah-cell

> Diisi lewat pull request di minggu 5–7. Hapus kalimat petunjuk (diawali "Petunjuk:") setelah bagiannya terisi.

## Tanggung jawab

Menjaga kebenaran angka uang: implementasi kontrak `JournalPoster`, pembayaran masuk dan keluar, jurnal umum, dan laporan keuangan. Juga membuat fungsi pembulatan uang bersama (ADR-0002).

## Dokumen

| Dokumen | Kode | Status yang dipakai | Dampak saat Posted |
| --- | --- | --- | --- |
| Penerimaan Pembayaran | RCV | Draft, Posted, Void | Jurnal Kas/Piutang Usaha; faktur jadi Closed bila lunas |
| Pembayaran Supplier | PAY | Draft, Posted, Void | Jurnal Hutang Usaha/Kas |
| Jurnal Umum | JU | Draft, Approved, Posted, Void | Jurnal sesuai isian, termasuk saldo awal |

Laporan: neraca saldo, laba rugi sederhana, umur piutang, daftar hutang.

## Hak akses

Petunjuk: tabel peran × dokumen × aksi (buat, ubah, setujui, post, void, lihat).

## Alur

Petunjuk: gambar alur pelunasan faktur, termasuk pembayaran sebagian.

```mermaid
sequenceDiagram
  actor Customer
  participant Finance
  participant Sales
  Customer->>Finance: transfer pembayaran
  Finance->>Finance: cocokkan dengan faktur yang belum lunas
```

## Tabel

Petunjuk: `accounts`, `journal_entries`, `journal_lines` sudah ada di BLUEPRINT bagian 7. Tambahkan tabel milik modul ini, misalnya `customer_payments`, `supplier_payments`, dan tabel alokasi pembayaran ke faktur.

## Aturan bisnis modul

| Kode | Aturan | Nama test |
| --- | --- | --- |
| BR-03 | Jurnal minimal dua baris, total debit sama dengan total kredit | BR-03 jurnal yang tidak seimbang ditolak |
| BR-xx | | |

Petunjuk, ide aturan: pembayaran tidak boleh melebihi sisa tagihan (transaksi 16); jurnal umum selalu butuh persetujuan; uang yang belum jelas pemiliknya dicatat di akun penampung (transaksi 20).

## Kontrak

- Menyediakan: `JournalPoster` untuk semua modul
- Memakai: data faktur belum lunas dari Sales dan tagihan dari Purchasing (bentuknya disepakati di minggu 7)

## User story

Petunjuk: tautan ke issue.

## Pertanyaan terbuka

- Transfer masuk tanpa keterangan dicatat ke mana sampai pemiliknya jelas? Lihat transaksi 20.
- Faktur dibayar 50%: bagaimana umur piutangnya dihitung? Lihat transaksi 16.
- Kapan hutang diakui? Lihat ADR-0003 dan transaksi 3.
