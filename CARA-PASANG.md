# Cara memasang starter kit (untuk mentor)

Hapus file ini setelah semua langkah selesai. Penjelasan lengkap tiap langkah ada di tab "Panduan kerja tim GitHub" dokumen PKL.

## Yang perlu disiapkan

- Akun GitHub mentor dan username GitHub keempat siswa
- Organization GitHub gratis, misalnya `kopisanasini-pkl`
- GitHub CLI terpasang dan sudah login: `gh auth login`
- PHP 8.3 atau lebih baru, Composer, Git (Laragon sudah cukup)

## Langkah

1. Buat proyek Laravel baru dengan Pest:

    ```bash
    laravel new mini-erp
    ```

    Pilih: starter kit **None**, testing framework **Pest**, database **SQLite**. Kalau belum punya Laravel installer: `composer global require laravel/installer`.

2. Salin seluruh isi folder starter kit ini ke folder `mini-erp`, timpa `README.md`.

3. Ganti semua `GANTI_MENTOR` dan `GANTI_SISWA_A` sampai `GANTI_SISWA_D` dengan username GitHub asli (tanpa @ tambahan) di:
    - `.github/CODEOWNERS`
    - `README.md`
    - `docs/modules/*.md`

    Di VS Code: Ctrl+Shift+H (Replace in Files).

4. Pastikan di `phpunit.xml` baris `DB_CONNECTION` = `sqlite` dan `DB_DATABASE` = `:memory:` tidak dikomentari.

5. Rapikan gaya kode dan jalankan test:

    ```bash
    vendor/bin/pint
    php artisan test
    ```

    Test bertanda todo memang belum diisi; yang penting tidak ada yang gagal.

6. Commit pertama dan buat repo publik:

    ```bash
    git add .
    git commit -m "chore: proyek awal dari starter kit"
    gh repo create NAMA-ORG/mini-erp --public --source=. --push
    ```

    Kalau `laravel new` belum membuat repo Git, jalankan `git init` dulu.

7. Tunggu CI pertama selesai (tab Actions di GitHub, sekitar 1–2 menit), lalu jalankan:

    ```bash
    bash scripts/setup-github.sh NAMA-ORG mini-erp
    bash scripts/undang-siswa.sh NAMA-ORG mini-erp username1 username2 username3 username4
    ```

8. Buka papan Projects, tambahkan kolom **Review** di antara In progress dan Done, lalu hubungkan ke repo.

9. Hapus file ini lewat PR pertamamu sendiri, sebagai contoh untuk siswa.
