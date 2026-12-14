# Modul Inventory

- Pemilik: @mnizaradiansyah-cell
- Buddy reviewer: @levtofer

> Diisi lewat pull request di minggu 5–7. Hapus kalimat petunjuk (diawali "Petunjuk:") setelah bagiannya terisi.

## Tanggung jawab

Menjaga kebenaran stok: implementasi kontrak `StockLedger`, kartu stok, HPP rata-rata, penyesuaian stok, dan stock opname. Juga ikut menjaga generator nomor dokumen (BR-05) bersama Finance.

## Dokumen

| Dokumen | Kode | Status yang dipakai | Dampak saat Posted |
| --- | --- | --- | --- |
| Penyesuaian Stok | ADJ | Draft, Approved, Posted, Void | Stok naik atau turun, jurnal Beban Selisih Persediaan |
| Stock Opname | OPN | Draft, Posted | Menghasilkan Penyesuaian Stok untuk selisihnya |

Laporan: kartu stok per produk, daftar saldo stok dan nilai persediaan.

## Hak akses

Petunjuk: tabel peran × dokumen × aksi. Ingat: peran Gudang juga mem-post penerimaan barang (Purchasing) dan surat jalan (Sales).

## Alur

Petunjuk: gambar alur stock opname sampai penyesuaian disetujui Direktur.

```mermaid
sequenceDiagram
  participant Gudang
  participant Sistem
  participant Direktur
  Gudang->>Sistem: catat hasil hitung fisik (Stock Opname)
  Sistem->>Gudang: tampilkan selisih terhadap kartu stok
```

## Tabel

Petunjuk: `stock_movements` sudah ada di BLUEPRINT bagian 7. Tambahkan tabel milik modul ini, misalnya `stock_adjustments`, `stock_opnames`, dan tabel penomoran dokumen.

## Aturan bisnis modul

| Kode | Aturan | Nama test |
| --- | --- | --- |
| BR-01 | Barang keluar ditolak bila membuat saldo stok minus | BR-01 barang keluar ditolak kalau stok tidak cukup |
| BR-04 | Saldo stok hanya berubah lewat `StockLedger` | BR-04 saldo stok sama dengan jumlah semua mutasi di kartu stok |
| BR-06 | HPP rata-rata tertimbang dihitung ulang setiap barang masuk | BR-06 HPP rata-rata dihitung ulang setiap barang masuk |
| BR-xx | | |

Petunjuk, ide aturan: penyesuaian stok selalu butuh persetujuan; mutasi bertanggal mundur ditolak (ADR-0004); barang rusak atau kedaluwarsa keluar lewat penyesuaian (transaksi 18).

## Kontrak

- Menyediakan: `StockLedger` untuk Sales dan Purchasing
- Memakai: `JournalPoster` (penyesuaian stok)

## User story

Petunjuk: tautan ke issue.

## Pertanyaan terbuka

- Selisih opname langsung dikoreksi atau dicari penyebabnya dulu? Lihat transaksi 19.
- HPP dibulatkan berapa angka di belakang koma, dan kapan? Lihat ADR-0002 dan transaksi 13.
- Dua surat jalan di-post bersamaan untuk stok terakhir: bagaimana mencegah stok minus? Lihat transaksi 15.
