<?php

namespace App\Latihan;

class levtofer
{
    public function halo()
    {
        return 'halo';
    }

    public function sapa($nama = 'dunia')
    {
        if ($nama == '') {
            return 'kosong';
        }

        return 'Halo, '.$nama;
    }
}
