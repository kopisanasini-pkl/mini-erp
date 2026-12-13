<?php

namespace App\Modules\Shared\Contracts;

use App\Modules\Shared\Exceptions\InsufficientStock;
use Illuminate\Database\Eloquent\Model;

/**
 * Kontrak kartu stok. Implementasi dibuat oleh modul Inventory.
 *
 * Semua perubahan stok wajib lewat kontrak ini (BR-04).
 * Qty dan harga dikirim sebagai string desimal, misalnya '12.5000' (ADR-0002).
 */
interface StockLedger
{
    /**
     * Catat satu mutasi stok untuk dokumen asal $source.
     *
     * Qty positif berarti barang masuk, negatif berarti barang keluar.
     * Barang masuk wajib membawa $unitCost. Untuk barang keluar isi null:
     * ledger memakai HPP rata-rata saat itu (BR-06).
     *
     * @throws InsufficientStock bila saldo menjadi minus (BR-01).
     */
    public function record(int $productId, string $date, string $qty, ?string $unitCost, Model $source, string $note = ''): void;

    /**
     * Saldo qty sebuah produk saat ini.
     */
    public function balance(int $productId): string;

    /**
     * HPP rata-rata tertimbang sebuah produk saat ini (BR-06).
     */
    public function averageCost(int $productId): string;
}
