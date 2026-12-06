# Workflow Pengerjaan Tugas Pendahuluan (End-to-End)

Dokumen ini menjelaskan alur kerja standar dari input soal hingga output PDF siap kumpul untuk setiap week/modul praktikum.

## Struktur Direktori Input dan Output

```text
.
├── GEMINI.md                     System prompt utama
├── WORKFLOW.md                   Panduan alur kerja ini
├── README.md                     Panduan setup dan pemakaian repo
├── config/
│   ├── identity.example.md       Template identitas mahasiswa
│   └── identity.md               Identitas aktif (lokal, diabaikan git)
├── playbooks/
│   ├── MODULPBO.pdf              Playbook utama praktikum PBO (Modul 1-15)
│   └── MODULWebpro.pdf           Playbook utama praktikum Webpro (Modul 1-15)
├── rules/
│   ├── global.md                 Aturan umum format, bahasa, dan kode
│   ├── pbo.md                    Aturan khusus PBO
│   └── webpro.md                 Aturan khusus Pemrograman Web
├── templates/
│   ├── pbo/                      Contoh PDF keluaran PBO
│   └── webpro/                   Contoh PDF keluaran Webpro
├── input/
│   ├── pbo/
│   │   └── modul-XX/             Taruh gambar/PDF soal PBO Modul XX di sini
│   └── webpro/
│       └── modul-XX/             Taruh gambar/PDF soal Webpro Modul XX di sini
└── output/
    ├── pbo/
    │   └── modul-XX/             Project PBO + PDF akhir Modul XX
    └── webpro/
        └── modul-XX/             Project Webpro + PDF akhir Modul XX
```

Penamaan folder modul wajib menggunakan dua digit (`modul-01`, `modul-02`, ..., `modul-13`, `modul-14`, `modul-15`) agar urutan file selalu rapi sesuai week praktikum.

## Tahapan Eksekusi

### Tahap 0: Verifikasi dan Tanya Identitas Mahasiswa (Wajib di Awal)
1. Periksa apakah file `config/identity.md` sudah ada dan seluruh field (Nama, NIM, Kelas, Kode Asprak PBO, Kode Asprak Webpro) sudah terisi data nyata tanpa placeholder `[Isi ...]`.
2. Jika file `config/identity.md` belum ada atau ada data yang belum lengkap, hentikan eksekusi sementara dan langsung tanyakan kepada user:
   - Nama lengkap
   - NIM
   - Kelas
   - Kode Asprak PBO dan/atau Pemrograman Web
3. Jangan pernah mengambil atau menyalin identitas mahasiswa dari file contoh di `templates/`.
4. Setelah user menjawab, tulis jawaban ke `config/identity.md` lalu lanjutkan ke Tahap 1.

### Tahap 1: Deteksi Input dan Modul Target
1. Pindai `input/pbo/` dan `input/webpro/` secara berurutan dari nomor modul terkecil ke terbesar.
2. Identifikasi nomor modul (`XX`) dari nama folder (`modul-XX`) dan konfirmasi dengan isi gambar/PDF soal di dalamnya.
3. Jika user tidak menyebut modul tertentu, kerjakan seluruh folder di `input/` yang belum memiliki PDF hasil di `output/<matkul>/modul-XX/`.

### Tahap 2: Membaca Playbook Praktikum (Sumber Belajar Utama)
1. Buka `playbooks/MODULPBO.pdf` (untuk PBO) atau `playbooks/MODULWebpro.pdf` (untuk Webpro).
2. Baca bagian yang sesuai dengan nomor modul yang dikerjakan (serta modul sebelumnya jika soal merujuk pada class atau struktur dari modul sebelumnya, misalnya class `JDBC` pada PBO Modul 12-14 atau templating Laravel pada Webpro Modul 11-13).
3. Catat konvensi kode, package, nama method, struktur folder, dan library yang digunakan pada playbook.

### Tahap 3: Referensi Template Keluaran
1. Gunakan identitas mahasiswa dari `config/identity.md` yang sudah dikonfirmasi user pada Tahap 0.
2. Pelajari urutan bagian, gaya blok kode, dan pola penamaan file PDF dari folder `templates/<matkul>/` tanpa menyalin identitas pribadi yang ada di contoh tersebut.

### Tahap 4: Implementasi Project dan Pengujian Langsung
1. Baca seluruh kriteria minimal, ketentuan khusus, dan soal bonus pada soal. Kerjakan soal bonus selama tidak merusak alur utama.
2. Bangun project asli di dalam `output/<matkul>/modul-XX/<nama-project>/` sesuai aturan pada `rules/pbo.md` atau `rules/webpro.md`.
3. Jika modul membutuhkan database:
   - Nyalakan XAMPP MySQL dan Apache.
   - Buat database dan tabel nyata sesuai spesifikasi soal.
   - Jalankan query SQL atau migrasi framework dan pastikan berhasil tanpa error.
4. Jalankan aplikasi pada server lokal (Tomcat untuk Java Web, PHP/Laravel untuk Webpro, atau compiler Java untuk PBO konsol) dan uji setiap fitur secara nyata.
5. Pastikan tidak ada satu pun komentar tersisa di dalam seluruh file kode program.

### Tahap 5: Pengambilan Screenshot Asli
1. Buka aplikasi yang berjalan dan phpMyAdmin melalui browser headless atau browser lokal.
2. Ambil screenshot beresolusi tajam untuk setiap tahap penting yang diminta soal:
   - Struktur tabel di phpMyAdmin (jika menggunakan database).
   - Data awal di phpMyAdmin (jika ada data dummy).
   - Setiap halaman dan alur fitur (halaman awal, tambah, ubah, hapus, proteksi middleware/bonus, pesan sukses).
   - Data akhir di phpMyAdmin setelah pengujian selesai.
3. Periksa semua gambar hasil screenshot untuk memastikan tidak ada error halaman, tampilan pecah, atau data yang tidak sesuai.

### Tahap 6: Penyusunan PDF dan Pemeriksaan Visual
1. Susun file PDF akhir di `output/<matkul>/modul-XX/` dengan nama file mengikuti aturan masing-masing mata kuliah.
2. Masukkan kode dari file asli yang dijalankan (bukan potongan karangan) dengan highlight bersih tanpa kotak error dan tanpa bold.
3. Periksa halaman PDF hasil kompilasi secara visual untuk memastikan tidak ada teks terpotong, gambar hilang, highlight error, bold yang lolos, atau komentar kode yang tertinggal.

### Tahap 7: Pembersihan dan Pelaporan
1. Hentikan seluruh server sementara (MySQL, Apache, Tomcat, PHP dev server) yang dinyalakan selama pengujian agar port tidak bentrok.
2. Laporkan hasil pengerjaan secara ringkas dalam bahasa Indonesia natural (tanpa bold dan tanpa basa-basi) beserta tautan ke file PDF dan folder project yang dihasilkan.
