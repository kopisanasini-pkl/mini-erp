# Hasan Asykari
- Modul: Finance
- Paling ingin dipelajari: alur kerja git secara tim, cara menghubungkan modul finance dengan modul lain, cara membuat test feature.
## 3 hal yang saya pahami
1. dilarang push langsung ke branch main dan kalau ingin cek branch yang sedang dipakai, cek menggunakan git status.
2. setiap perubahan diusahakan dibawah 300 baris dan wajib melalui pull request dan juga php artisan test.
3. kode untuk modul finance ada di app/Modules/Finance dan harus merapihkan kode dengan vendor/bin/pint sebelum push.
## 3 pertanyaan
1. bagaimana contoh simpel menghubungkan modul lain dengan modul finance lewat file kontrak? (StockLedger dan JournalPoster)?
2. apakah struktur tabel database akan diatur dari awal sebelum kode atau dibuat per-sendiri saat koding?
3. apakah ada sesi penjelasan visual seperti live demo cara dari awal atau screen sharing untuk mencontohkan alur kerjanya secara visual?

# Catatan

---

# Git, GitHub, Laravel, dan Composer

## 1. Git

Git adalah alat untuk mencatat perubahan kode dan mengelola versi
project.

**Istilah penting:** - **Repository:** Tempat menyimpan kode project. -
**Commit:** Catatan perubahan. - **Branch:** Cabang untuk mengerjakan
fitur secara terpisah. - **Merge:** Menggabungkan perubahan branch. -
**Conflict:** Bentrokan perubahan kode.

**Perintah umum:**

``` bash
git init
git clone <url>
git status
git add .
git commit -m "pesan"
git push origin main
git pull origin main
git branch
git switch nama-branch
git switch -c nama-branch
git merge nama-branch
git log
```

## 2. GitHub

GitHub adalah platform online untuk menyimpan repository Git dan bekerja
sama dengan developer lain.

**Istilah penting:** - **Remote:** Repository yang berada di server
online. - **Pull Request (PR):** Permintaan untuk menggabungkan
perubahan. - **Issues:** Tempat mencatat bug atau tugas. -
**README.md:** Penjelasan project. - **Fork:** Salinan repository ke
akun sendiri.

**Perintah umum:**

``` bash
git remote -v
git remote add origin <url>
git push -u origin main
git pull origin main
git push origin nama-branch
```

**Perbedaan:** Git mengelola versi kode, sedangkan GitHub menyimpan
repository secara online dan mendukung kolaborasi.

## 3. Laravel

Laravel adalah framework PHP untuk membuat aplikasi web. Laravel
menggunakan pola **MVC** untuk memisahkan bagian aplikasi.

**Bagian penting:** - **Route:** Mengatur URL. - **Controller:**
Mengatur proses dan logika aplikasi. - **Model:** Mengelola data dan
hubungan dengan database. - **View / Blade:** Mengatur tampilan. -
**Migration:** Mengatur struktur tabel database. - **Seeder:** Mengisi
data awal. - **Middleware:** Memeriksa request sebelum diproses. -
**Validation:** Memeriksa data dari pengguna. - **`.env`:** Menyimpan
konfigurasi project.

**Perintah umum:**

``` bash
php artisan serve
php artisan make:controller NamaController
php artisan make:model NamaModel
php artisan make:migration nama_migration
php artisan make:seeder NamaSeeder
php artisan migrate
php artisan migrate:rollback
php artisan db:seed
php artisan route:list
php artisan optimize:clear
```

## 4. Composer

Composer adalah alat untuk mengelola library atau package PHP yang
dibutuhkan project.

**File dan folder penting:** - **`composer.json`:** Daftar dependency
dan konfigurasi package. - **`composer.lock`:** Versi dependency yang
digunakan. - **`vendor/`:** Tempat package yang sudah diunduh. -
**Autoload:** Memuat class secara otomatis.

**Perintah umum:**

``` bash
composer install
composer update
composer require nama-package
composer remove nama-package
composer dump-autoload
composer show
composer validate
```

## Alur Kerja Tim

1.  Clone repository dari GitHub.
2.  Jalankan `composer install`.
3.  Atur konfigurasi pada file `.env`.
4.  Buat branch untuk fitur yang dikerjakan.
5.  Kerjakan bagian project masing-masing.
6.  Jalankan `git add .` dan `git commit -m "pesan"`.
7.  Kirim perubahan dengan `git push`.
8.  Buat Pull Request untuk diperiksa dan digabungkan.

## Istilah Tambahan

  Istilah        Arti
  -------------- ---------------------------------------------
  Local          Project di komputer sendiri.
  Remote         Repository di server online.
  Main Branch    Branch utama project.
  Staging Area   Tempat perubahan sebelum commit.
  Dependency     Library atau package yang dibutuhkan.
  Framework      Kerangka kerja untuk membangun aplikasi.
  CLI            Cara menjalankan perintah melalui terminal.
  API            Penghubung komunikasi antar aplikasi.
  CRUD           Create, Read, Update, Delete.
