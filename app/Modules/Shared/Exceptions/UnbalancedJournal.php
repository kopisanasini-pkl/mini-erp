<?php

namespace App\Modules\Shared\Exceptions;

use RuntimeException;

class UnbalancedJournal extends RuntimeException
{
    public static function totals(string $debit, string $credit): self
    {
        return new self("Jurnal tidak seimbang: total debit {$debit}, total kredit {$credit}.");
    }

    public static function tooFewLines(int $count): self
    {
        return new self("Jurnal minimal dua baris, yang dikirim {$count} baris.");
    }
}
