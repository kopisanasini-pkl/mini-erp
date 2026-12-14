# Cara kerja tim

Panduan ini untuk semua anggota tim. Baca sampai habis di hari pertama, lalu buka lagi setiap kali ragu.

## Lima aturan emas

1. **`main` selalu bisa jalan.** Tidak ada yang push langsung ke `main`. Semua perubahan masuk lewat pull request (PR).
2. **Satu tugas = satu issue = satu branch = satu PR.**
3. **PR kecil.** Usahakan di bawah 300 baris perubahan. PR besar sulit di-review dan sering konflik.
4. **Setiap aturan bisnis (BR-xx) punya test.** Tidak ada test berarti belum selesai.
5. **Kode dari AI boleh, asal kamu bisa menjelaskannya baris per baris** saat review.

## Setup pertama kali (sekali saja)

```bash
git config --global user.name "Nama Lengkap"
git config --global user.email "email-akun-github@contoh.com"
git config --global init.defaultBranch main
git config --global pull.rebase false

gh auth login            # pilih GitHub.com, HTTPS, lalu login lewat browser
gh repo clone kopisanasini-pkl/mini-erp
cd mini-erp

composer install
cp .env.example .env
php artisan key:generate
php artisan migrate --seed   # jawab "yes" bila ditanya membuat database SQLite
php artisan test             # semua harus lulus sebelum mulai kerja
```

## Siklus satu tugas

### 1. Ambil tugas

- Buka papan Projects tim, pilih issue di kolom **Todo** yang sesuai modulmu.
- Isi **Assignees** dengan dirimu, lalu geser kartunya ke **In progress**. Ini tanda "sedang saya kerjakan", supaya tidak ada dua orang mengerjakan hal yang sama.

### 2. Bikin branch dari `main` terbaru

```bash
git switch main
git pull
git switch -c feat/sales-12-sales-order
```

Format nama branch: `jenis/modul-nomorissue-deskripsi-singkat`.

| Jenis | Dipakai untuk |
| --- | --- |
| `feat` | Fitur baru |
| `fix` | Perbaikan bug |
| `test` | Menambah atau memperbaiki test saja |
| `docs` | Dokumentasi |
| `refactor` | Merapikan kode tanpa mengubah perilaku |
| `chore` | Urusan teknis lain: konfigurasi, dependensi |

### 3. Kerja dan commit kecil-kecil

```bash
git status                                   # file apa saja yang berubah
git diff                                     # isi perubahannya
git add app/Modules/Sales tests/Feature/Sales
git commit -m "feat(sales): simpan sales order dengan status Draft"
```

Format pesan commit: `jenis(modul): apa yang dilakukan`, huruf kecil, kalimat perintah, paling panjang sekitar 70 karakter.

- `feat(inventory): catat mutasi stok lewat StockLedger`
- `fix(finance): tolak jurnal yang tidak seimbang (BR-03)`
- `test(sales): surat jalan ditolak kalau stok kurang (BR-01)`

Commit adalah titik simpan: makin sering, makin mudah kembali kalau salah. Selalu cek `git status` sebelum `git add`, supaya `.env`, file log, atau file besar tidak ikut.

### 4. Cek sebelum push

```bash
vendor/bin/pint      # merapikan gaya kode otomatis
php artisan test     # semua test harus lulus
```

### 5. Push dan buka PR

```bash
git push -u origin feat/sales-12-sales-order   # pertama kali; berikutnya cukup: git push
gh pr create --fill --assignee @me
```

Bisa juga lewat web: GitHub menampilkan tombol **Compare & pull request** setelah kamu push.

- Isi template PR sampai lengkap.
- Tulis `Closes #12` di deskripsi supaya issue tertutup otomatis saat PR di-merge.
- Judul PR mengikuti format commit, karena judul PR menjadi pesan commit di `main`.
- Belum selesai tapi mau minta pendapat? Buka sebagai Draft PR: `gh pr create --draft`.

### 6. Tunggu CI dan review

- CI jalan otomatis dan memberi tanda centang hijau atau silang merah. Merah: klik **Details**, baca errornya, perbaiki, commit, push lagi.
- Reviewer diminta otomatis sesuai `.github/CODEOWNERS`.
- Ada komentar: perbaiki di branch yang sama, commit, push. PR ikut ter-update. Balas komentarnya, misalnya "Sudah diperbaiki di a1b2c3d", lalu klik **Resolve conversation**.

### 7. Kalau branch ketinggalan `main`

Kalau GitHub menulis "This branch is out-of-date with the base branch", klik **Update branch**. Atau di laptop:

```bash
git switch main
git pull
git switch feat/sales-12-sales-order
git merge main
# ada konflik? lihat bagian "Menyelesaikan konflik"
git push
```

Proyek ini memakai `merge`, bukan `rebase`, supaya lebih aman untuk pemula.

### 8. Merge dan bersih-bersih

- Setelah di-approve dan CI hijau, pembuat PR klik **Squash and merge**.
- Branch di GitHub terhapus otomatis. Di laptop:

```bash
git switch main
git pull
git branch -d feat/sales-12-sales-order
```

## Cara mereview PR teman

1. Baca deskripsi dan issue-nya: apa tujuan PR ini?
2. Pastikan CI hijau. Kalau masih merah, tunggu dulu.
3. Buka tab **Files changed**, baca file per file. Centang **Viewed** untuk file yang sudah dibaca.
4. Kalau perlu, coba di laptop: `gh pr checkout 15`, lalu `php artisan test`.
5. Periksa: ada test untuk aturan bisnis yang disentuh? Nama variabel jelas? Ada password atau data asli? Ada perubahan di luar tujuan PR?
6. Tulis komentar dengan awalan:
    - **Wajib:** harus diperbaiki sebelum merge.
    - **Saran:** boleh diikuti, boleh tidak.
    - **Tanya:** kamu belum paham; penulis menjelaskan.
7. Akhiri dengan **Approve** atau **Request changes**, plus satu kalimat ringkasan.

Kritik kodenya, bukan orangnya. "Fungsi ini belum menangani stok 0" lebih baik daripada "Kamu lupa stok 0". Untuk perbaikan kecil, pakai tombol **Suggest changes** (ikon ±) supaya penulis tinggal klik **Commit suggestion**.

## Menyelesaikan konflik

Konflik terjadi kalau dua orang mengubah baris yang sama. Git tidak bisa menebak mana yang benar, jadi kamu yang memutuskan. Setelah `git merge main`, Git menulis misalnya:

```text
CONFLICT (content): Merge conflict in app/Modules/Sales/Services/SalesOrderService.php
```

Di dalam file itu muncul tanda seperti ini:

```text
<<<<<<< HEAD
        $status = 'Draft';
=======
        $status = DocumentStatus::Draft;
>>>>>>> main
```

Bagian atas (`HEAD`) adalah versi branch kamu, bagian bawah versi `main`.

1. Pilih isi yang benar (bisa gabungan keduanya), lalu hapus semua tanda `<<<<<<<`, `=======`, dan `>>>>>>>`. Di VS Code ada tombol **Accept Current**, **Accept Incoming**, dan **Accept Both**.
2. Jalankan `php artisan test`.
3. `git add` file tersebut, lalu `git commit` (pesannya terisi otomatis).
4. `git push`.

Ragu? Tanya pemilik kode yang bentrok. Mau batal dan kembali ke sebelum merge: `git merge --abort`.

## P3K Git

| Situasi | Yang dilakukan |
| --- | --- |
| Lupa sedang di branch mana | `git status` |
| Terlanjur ngoding di `main`, belum commit | `git switch -c feat/nama-branch` (perubahan ikut pindah) |
| Terlanjur commit di `main`, belum push | `git switch -c feat/nama-branch`, lalu `git switch main` dan `git reset --hard origin/main` |
| Mau membatalkan commit terakhir yang belum di-push | `git reset --soft HEAD~1` (perubahannya tetap ada) |
| Commit yang sudah di-push ternyata salah | `git revert <hash-commit>`, lalu `git push` |
| Mau membuang perubahan satu file yang belum di-commit | `git restore <file>` |
| Push ditolak: "rejected ... fetch first" | `git pull`, lalu push lagi |
| Push ke `main` ditolak: "protected branch" | Memang begitu aturannya. Bikin branch, push branch itu, buka PR |
| `.env` atau password ikut ter-commit | Berhenti dan lapor mentor saat itu juga. Repo ini publik: password harus diganti, tidak cukup dihapus |

## Definisi selesai

Sebuah issue dianggap selesai bila:

- PR sudah di-merge ke `main` dan CI hijau
- Setiap aturan bisnis yang ditambah atau diubah punya test
- Dokumen modul di `docs/modules/` sudah diperbarui bila alur atau tabel berubah
- Bisa didemokan saat demo Jumat

## Aturan memakai AI

- Boleh untuk menulis kode, test, dan dokumentasi.
- Sebutkan bagian yang dibantu AI di deskripsi PR.
- Saat review kamu wajib bisa menjelaskan setiap baris. Kalau tidak bisa, PR ditolak dan kita bahas bersama.
- Jangan pernah menempelkan isi `.env`, password, atau data asli ke AI.

## Struktur folder

```text
app/Modules/
  Sales/  Purchasing/  Inventory/  Finance/
  Shared/
    Contracts/     kontrak antarmodul: StockLedger, JournalPoster
    Exceptions/
app/Filament/Resources/<Modul>/   tampilan admin per modul (mulai minggu 8)
database/migrations/
tests/Feature/<Modul>/
docs/
  BLUEPRINT.md     gambaran besar sistem
  modules/         rincian tiap modul
  adr/             catatan keputusan arsitektur
```

Sebuah modul hanya boleh memanggil modul lain lewat kontrak di `app/Modules/Shared/Contracts/`. Jangan mengubah tabel milik modul lain secara langsung.
