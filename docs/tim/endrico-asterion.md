# Endrico Akhtar gunawan
-modul: (isi: purchasing)
-paling ingin dipelajari: 
1.cara menjalankan pull request (apakah di terminal jika bukan berarti itu yang ingin saya pelajari)

2.saya ingin mempelajari tentang modul purchasing (contohnya seperti dimana apakah saya harus membuat file satu saja atau saya harus membuat full stack?)

## 3 hal yang saya pahami
1.saya paham cara membuat branch baru
2.saya paham cara pindah branch
3.saya mulai paham dengan commit kecil kecil
## 3 pertanyaan
1.apa itu pr besar dan pr kecil apakah maksudnya (pull request besar dan pull request kecil?)
2.apakah nanti setiap di clone harus membuat lagi branch baru?
3.apa maksud dari Satu tugas = satu issue = satu branch = satu PR (apakah setiap satu tugas memiliki satu issue begitu juga dengan branch)

CATATAN BELAJAR GIT, GITHUB, DAN LARAVEL

1. EKOSISTEM GIT & GITHUB (KOLABORASI KODE)

- GitHub: Layanan cloud untuk menyimpan proyek kode secara online, mencatat riwayat perubahan, backup, dan berkolaborasi dengan tim.
- Git Bash: Aplikasi terminal di Windows untuk menjalankan perintah Git serta perintah navigasi folder ala Linux (cd, ls, dll.).
- GitHub CLI (gh): Alat tambahan opsional untuk mengoperasikan fitur web GitHub (seperti login cepat, Pull Request, dan Issue) langsung dari terminal tanpa membuka browser.


2. PERINTAH PENTING GIT

- git clone: Mengunduh proyek dari GitHub ke komputer untuk pertama kalinya.
- git pull: Mengambil pembaruan kode terbaru dari GitHub dan menggabungkannya ke proyek lokal.
- Navigasi Folder (cd): Semua perintah Git (seperti git pull) wajib dijalankan di dalam folder proyek (cd mini-erp), bukan di folder luar, agar tidak muncul error "not a git repository".
- Alur Kerja Harian & Cabang:
    - git status, git add ., git commit, dan git push digunakan untuk mengecek, menyimpan, dan mengunggah perubahan kode ke GitHub.
    - git branch, git checkout, dan git merge digunakan untuk membuat dan menggabungkan cabang fitur terpisah agar tidak merusak kode utama (main).


3. COMPOSER & PERSIAPAN PROYEK LARAVEL

- Composer: Pengelola paket (dependency manager) PHP yang bertugas mengunduh dan mengatur pustaka kode (library) siap pakai agar tidak perlu menulis semua fitur dari nol.
- Langkah setelah git clone di Laravel: Karena folder vendor dan file .env tidak ikut terunggah ke GitHub, perlu menjalankan perintah berikut agar proyek bisa berjalan di komputer sendiri:

    composer install
    cp .env.example .env
    php artisan key:generate
    php artisan migrate


4. DASAR-DASAR LARAVEL

- Laravel: Framework PHP yang membagi aplikasi menjadi beberapa bagian dengan pola MVC (Model, View, Controller), sehingga kode lebih rapi dan mudah dikerjakan bersama.
- Route (routes/web.php): Menentukan alamat URL mana yang menjalankan controller tertentu.
- Controller: Tempat logika aplikasi, misalnya menyimpan data, mengubah status, atau menghitung total.
- Model (Eloquent): Mewakili satu tabel database dan hubungan antar tabelnya (relasi), sehingga data bisa diambil dan disimpan tanpa menulis SQL manual.
- View (Blade): File tampilan yang menggabungkan HTML dengan data dari controller.
- Migration: File yang berisi struktur tabel database. Karena ikut tersimpan di Git, semua anggota tim memiliki struktur tabel yang sama. Dijalankan dengan php artisan migrate.
- Seeder: File untuk mengisi data awal ke database, misalnya akun admin. Dijalankan dengan php artisan db:seed, atau sekaligus dengan php artisan migrate --seed.
- File .env: Pengaturan yang berbeda untuk tiap komputer (misalnya koneksi database). File ini tidak ikut Git, jadi dibuat dari salinan .env.example.
- SQLite: Jenis database yang berupa satu file di folder database/, sehingga tidak perlu phpMyAdmin. Dipakai di proyek mini-erp.
- Struktur modul di proyek mini-erp: kode tiap modul berada di app/Modules/NamaModul dan test-nya di tests/Feature/NamaModul.

Perintah artisan dan alat yang sering dipakai:
- php artisan serve: Menjalankan aplikasi di komputer sendiri.
- php artisan test: Menjalankan semua test. Semua harus lulus sebelum mulai kerja.
- php artisan migrate:fresh --seed: Membuat ulang database dari nol dengan data awal.
- vendor/bin/pint: Merapikan gaya penulisan kode.