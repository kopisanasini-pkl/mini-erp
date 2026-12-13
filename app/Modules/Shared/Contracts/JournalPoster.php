<?php

namespace App\Modules\Shared\Contracts;

use App\Modules\Shared\Exceptions\UnbalancedJournal;
use Illuminate\Database\Eloquent\Model;

/**
 * Kontrak jurnal. Implementasi dibuat oleh modul Finance.
 *
 * Setiap dokumen yang di-post atau di-void membuat jurnal lewat kontrak ini.
 * Nilai uang dikirim sebagai string desimal, misalnya '160000.00' (ADR-0002).
 */
interface JournalPoster
{
    /**
     * Buat dan posting satu jurnal untuk dokumen asal $source.
     *
     * Setiap baris $lines berbentuk ['account' => '1-1200', 'debit' => '160000.00', 'credit' => '0.00'],
     * dengan kode akun dari bagan akun di docs/BLUEPRINT.md.
     * Mengembalikan ID jurnal yang dibuat.
     *
     * @param  array<int, array{account: string, debit: string, credit: string}>  $lines
     *
     * @throws UnbalancedJournal bila baris kurang dari dua atau total debit tidak sama dengan total kredit (BR-03).
     */
    public function post(string $date, string $description, array $lines, Model $source): int;

    /**
     * Buat jurnal pembalik untuk jurnal $journalId saat dokumennya di-void (BR-02).
     * Mengembalikan ID jurnal pembalik.
     */
    public function reverse(int $journalId, string $date, string $reason): int;
}
