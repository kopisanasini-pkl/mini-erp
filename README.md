# Mini ERP: PT Kopi Sana Sini

Proyek latihan PKL jurusan Rekayasa Perangkat Lunak: mini ERP untuk distributor kopi fiktif, dengan modul Sales, Purchasing, Inventory, dan Finance yang saling terhubung lewat kartu stok dan jurnal.

## Tim

| Modul | Pemilik | Buddy reviewer |
| --- | --- | --- |
| Sales | @GANTI_SISWA_A | @GANTI_SISWA_B |
| Purchasing | @GANTI_SISWA_B | @GANTI_SISWA_A |
| Inventory | @GANTI_SISWA_C | @GANTI_SISWA_D |
| Finance | @GANTI_SISWA_D | @GANTI_SISWA_C |
| Mentor | @keydito | |

## Menjalankan di laptop

```bash
gh repo clone NAMA-ORG/mini-erp
cd mini-erp
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate --seed   # jawab "yes" bila ditanya membuat database SQLite
php artisan serve
```

## Perintah sehari-hari

| Perintah | Fungsi |
| --- | --- |
| `php artisan test` | Menjalankan semua test |
| `vendor/bin/pint` | Merapikan gaya kode |
| `php artisan migrate:fresh --seed` | Mengulang database dari nol dengan data awal |

## Dokumen penting

- [Cara kerja tim](CONTRIBUTING.md): alur Git, review, konflik, P3K Git
- [Blueprint](docs/BLUEPRINT.md): batasan, alur, data, aturan bisnis, kontrak antarmodul
- [Dokumen modul](docs/modules/): rincian per modul, diisi pemiliknya
- [Keputusan arsitektur](docs/adr/): kenapa sesuatu dibuat begitu
