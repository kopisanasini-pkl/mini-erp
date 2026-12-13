# Modul Purchasing

- Pemilik: @GANTI_SISWA_B
- Buddy reviewer: @GANTI_SISWA_A

> Diisi lewat pull request di minggu 5–7. Hapus kalimat petunjuk (diawali "Petunjuk:") setelah bagiannya terisi.

## Tanggung jawab

Mencatat pembelian ke supplier dari Purchase Order sampai tagihan. Pembayaran ke supplier dicatat modul Finance.

## Dokumen

| Dokumen | Kode | Status yang dipakai | Dampak saat Posted |
| --- | --- | --- | --- |
| Purchase Order | PO | Draft, Approved, Posted, Closed, Void | Belum ada |
| Penerimaan Barang | GR | Draft, Posted, Void | Stok masuk, jurnal Persediaan/Hutang Usaha (ADR-0003) |
| Tagihan Supplier | BILL | Draft, Posted, Closed, Void | Tidak ada jurnal; dicocokkan dengan penerimaan (ADR-0003) |

## Hak akses

Petunjuk: tabel peran × dokumen × aksi (buat, ubah, setujui, post, void, lihat). Ingat: penerimaan barang di-post oleh peran Gudang.

## Alur

Petunjuk: lanjutkan diagram di bawah sampai tagihan dan pembayaran.

```mermaid
sequenceDiagram
  participant Purchasing
  participant Direktur
  participant Supplier
  participant Gudang
  Purchasing->>Purchasing: buat Purchase Order (Draft)
  Purchasing->>Direktur: minta persetujuan bila di atas Rp5.000.000
```

## Tabel

Petunjuk: ERD tabel milik modul ini, misalnya `purchase_orders`, `purchase_order_lines`, `goods_receipts`, `supplier_bills`.

## Aturan bisnis modul

| Kode | Aturan | Nama test |
| --- | --- | --- |
| BR-xx | | |

Petunjuk, ide aturan: penerimaan tidak boleh melebihi qty PO; tagihan tidak boleh melebihi barang yang diterima (transaksi 11); PO di atas batas butuh persetujuan.

## Kontrak

- Memakai: `StockLedger` (penerimaan barang), `JournalPoster` (penerimaan barang)
- Menyediakan untuk modul lain: Petunjuk: misalnya daftar tagihan jatuh tempo untuk Finance

## User story

Petunjuk: tautan ke issue.

## Pertanyaan terbuka

- Barang datang kurang dari PO: PO langsung Closed atau menunggu sisa? Lihat transaksi 11.
- Pembelian tunai tanpa PO: boleh atau tidak? Lihat transaksi 9.
- Harga beli berubah di tengah jalan: harga mana yang dipakai di penerimaan? Lihat transaksi 13.
