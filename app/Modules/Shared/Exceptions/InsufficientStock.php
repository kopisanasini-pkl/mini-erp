<?php

namespace App\Modules\Shared\Exceptions;

use RuntimeException;

class InsufficientStock extends RuntimeException
{
    public static function forProduct(int $productId, string $available, string $requested): self
    {
        return new self("Stok produk #{$productId} tidak cukup: tersedia {$available}, diminta {$requested}.");
    }
}
