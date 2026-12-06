# TP Automation Workspace (PBO & Pemrograman Web)

Workspace terstruktur untuk mengerjakan Tugas Pendahuluan (TP) praktikum Pemrograman Berorientasi Objek (PBO) dan Pemrograman Web secara otomatis berdasarkan playbook resmi praktikum, aturan masing-masing mata kuliah, dan contoh format keluaran.

## Struktur Folder

- `GEMINI.md`: System prompt utama yang dibaca oleh AI coding agent.
- `WORKFLOW.md`: Alur kerja end-to-end dari input soal hingga kompilasi PDF dan verifikasi.
- `rules/`: Aturan penulisan dan teknis yang dipisah antara `global.md`, `pbo.md`, dan `webpro.md`.
- `playbooks/`: Sumber belajar utama praktikum (`MODULPBO.pdf` dan `MODULWebpro.pdf`).
- `templates/`: Contoh PDF keluaran per mata kuliah sebagai acuan struktur dan penamaan file.
- `config/`: Template identitas mahasiswa (`identity.example.md`).
- `input/`: Tempat meletakkan file/screenshot soal berdasarkan mata kuliah dan nomor modul (`modul-01` sampai `modul-15`).
- `output/`: Hasil project yang dapat dijalankan beserta PDF akhir siap kumpul, terurut per mata kuliah dan modul.

## Prasyarat Lokal

Untuk pengujian otomatis aplikasi dan pengambilan screenshot phpMyAdmin:
- XAMPP (Apache, MySQL, phpMyAdmin, dan Tomcat untuk PBO Java Web)
- JDK (untuk PBO)
- PHP 8.2+ dan Composer (untuk Webpro Laravel 12)
- Node.js 20+ dan Google Chrome (untuk pengambilan screenshot otomatis dan render PDF)
- Python 3 dengan paket `pygments` dan `pymupdf`

## Cara Pakai (Untuk Testing / Mahasiswa Baru)

1. Clone repository ini ke komputer lokal:
   ```bash
   git clone https://github.com/Ov3rkill15/tp-praktikum-automation.git
   cd tp-praktikum-automation
   ```
2. Salin `config/identity.example.md` menjadi `config/identity.md`, lalu isi Nama, NIM, Kelas, K.Asprak PBO, dan K.Asprak Webpro milikmu.
3. Masukkan file soal (screenshot PNG/JPG atau PDF) ke folder input sesuai mata kuliah dan minggu modulnya:
   - PBO: `input/pbo/modul-14/`
   - Webpro: `input/webpro/modul-14/`
4. Jalankan perintah ke agent di workspace ini:
   `baca GEMINI.md dan kerjakan modul-14`
5. Setelah selesai, cek hasil project dan file PDF siap kumpul di:
   - `output/pbo/modul-14/`
   - `output/webpro/modul-14/`

## Daftar Modul yang Sudah Tersedia

- `output/pbo/modul-13/`: Project `TP_Modul13` (Java Servlet & JDBC Part 2) + PDF laporan.
- `output/webpro/modul-13/`: Project `task-management` (Laravel 12 CRUD + Sanctum Middleware) + PDF laporan.
