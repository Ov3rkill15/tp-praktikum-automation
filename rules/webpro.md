# Aturan Khusus Pemrograman Web (Webpro)

## Sumber Belajar Utama
Playbook praktikum: `playbooks/MODULWebpro.pdf` (Laboratorium Informatika, S1 Teknologi Informasi, Universitas Telkom).

Peta materi per modul pada playbook:
- modul-01: Aturan Praktikum
- modul-02: Git
- modul-03: HTML
- modul-04: CSS (Cascading Style Sheet)
- modul-05: Bootstrap
- modul-06: JavaScript dan jQuery
- modul-07: Responsi dan Evaluasi Tugas Besar 1
- modul-08: Coding on the Spot 1 (COTS 1)
- modul-09: PHP
- modul-10: AJAX
- modul-11: Laravel: Introduction (MVC, Routing, View, Controller)
- modul-12: Laravel: Database 1 (CRUD, Migration, Model, Controller, View, Templating, Form Validation)
- modul-13: Laravel: Database 2 (Session, Middleware, Model Relasi)
- modul-14: Responsi dan Evaluasi Tugas Besar 2
- modul-15: Coding on the Spot (COTS)

Selalu rujuk bab modul yang sesuai di `playbooks/MODULWebpro.pdf` sebelum menulis kode.

## Stack Teknis dan Konvensi Project
1. Untuk modul 3 sampai 10 (HTML/CSS/Bootstrap/JS/jQuery/PHP/AJAX):
   - Bangun file web standar sesuai struktur soal, uji langsung via XAMPP Apache atau PHP built-in server.
2. Untuk modul 11 sampai 14 (Laravel 12):
   - Gunakan Laravel 12 (`composer create-project laravel/laravel <nama-project> "12.*"`), arsitektur MVC, Eloquent ORM, dan MySQL.
   - Jika soal menyebut "Bootstrap 6", gunakan CDN Bootstrap 5.3 terbaru karena Bootstrap 6 belum dirilis secara resmi.
   - Konfigurasikan database MySQL pada `.env` (`DB_CONNECTION=mysql`, `DB_HOST=127.0.0.1`, `DB_PORT=3306`, `DB_DATABASE=<nama_db>`, `DB_USERNAME=root`, `DB_PASSWORD=`).
   - Definisikan schema di migration (`database/migrations/`), `$fillable` pada Model (`app/Models/`), validasi input di Controller (`app/Http/Controllers/`), serta routing sesuai spesifikasi soal di `routes/web.php`.
   - Sesuaikan tampilan Blade (`resources/views/`) mendekati mockup yang diberikan di soal, termasuk badge status, tombol aksi, validasi form, dan pesan flash sukses.
   - Kerjakan soal bonus (misalnya middleware `auth:sanctum`, session, atau relasi model) apabila diminta pada bagian Soal Bonus, tanpa merusak fitur CRUD utama.
   - Hapus seluruh komentar bawaan Laravel pada seluruh file yang dimodifikasi atau ditampilkan ke laporan (`User.php`, migration, controller, route, blade).
   - Jalankan migrasi ke MySQL (`php artisan migrate:fresh`) dan jalankan server lokal PHP (`php -S 127.0.0.1:8085 -t public public/index.php` jika `php artisan serve` terkendala di Windows).

## Format Laporan PDF Webpro
Referensi tata letak: `templates/webpro/TP_MOD12_103032400104_MUHAMAD ALWAN SURYADI.pdf`.

1. Penamaan file PDF akhir:
   `TP_MOD[XX]_[NIM]_[NAMA KAPITAL].pdf`
   Contoh: `TP_MOD13_103032400104_MUHAMAD ALWAN SURYADI.pdf`
2. Identitas di bagian atas halaman 1 (rata kiri, tanpa bold):
   ```text
   Nama: [Nama Lengkap]
   NIM: [NIM]
   Kelas: [Kelas]
   K.Asprak: [Kode Asprak Webpro]
   ```
3. Urutan isi laporan:
   - Blok kode berlatar gelap (dark theme, tanpa bold, tanpa kotak error highlight, tanpa komentar) diawali label `File: <path>` untuk:
     1. `.env (Konfigurasi Database)` (hanya baris konfigurasi DB)
     2. File migration tabel utama
     3. File Model (termasuk `User.php` jika ada modifikasi bonus seperti Sanctum)
     4. File Controller (utama dan autentikasi jika ada bonus)
     5. File `routes/web.php`
     6. Seluruh file Blade views
   - Bagian `Hasil Tampilan Aplikasi dan Database` berisi screenshot bernomor secara berurutan:
     1. Struktur tabel di phpMyAdmin
     2. Alur autentikasi/middleware (jika ada soal bonus)
     3. Tampilan halaman utama sebelum ada data
     4. Pengujian Create, Update, dan Delete beserta pesan suksesnya
     5. Data akhir tersimpan pada tabel di phpMyAdmin
4. Simpan hasil di `output/webpro/modul-XX/`.
