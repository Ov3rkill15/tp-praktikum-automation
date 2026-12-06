# Aturan Khusus Pemrograman Berorientasi Objek (PBO)

## Sumber Belajar Utama
Playbook praktikum: `playbooks/MODULPBO.pdf` (Laboratorium Informatika, S1 Teknologi Informasi, Universitas Telkom).

Peta materi per modul pada playbook:
- modul-01: Running Modul (Pengenalan Java, JDK, NetBeans)
- modul-02: Intro Pemrograman Berorientasi Objek (Tipe Data, Array, Operator, Kontrol, Compile/Run/Jar)
- modul-03: Konsep Dasar Pemrograman Berorientasi Objek (Class, Object, Constructor, Method)
- modul-04: Enkapsulasi (Access Modifier, Getter, Setter)
- modul-05: Relasi Antar Kelas (Association, Aggregation, Composition)
- modul-06: Inheritance (Pewarisan, Super, Overriding)
- modul-07: Abstract dan Interface
- modul-08: Presentasi Tugas Besar (Class Diagram)
- modul-09: Static Class dan Collection (ArrayList, HashMap, dll.)
- modul-10: Exception Handling
- modul-11: HTML, CSS, Javascript, dan Java Server Page (JSP)
- modul-12: Java Servlet dan JDBC Part 1
- modul-13: JDBC Part 2
- modul-14: JDBC Part 3 dan Session
- modul-15: Responsi dan Progress Tugas Besar

Selalu rujuk bab modul yang sesuai di `playbooks/MODULPBO.pdf` sebelum menulis kode.

## Stack Teknis dan Konvensi Project
1. Untuk modul 1 sampai 10 (Java Desktop/Console):
   - Gunakan struktur project Java With Ant (Java Application) NetBeans dengan `src/` dan `nbproject/`.
   - Kompilasi dan jalankan menggunakan `javac` dan `java`, lalu tangkap output terminal asli untuk laporan.
2. Untuk modul 11 sampai 14 (Java Web / JSP / Servlet / JDBC):
   - Gunakan project Java With Ant Web Application dengan versi Java EE Web 6 (`javax.servlet.*`, bukan `jakarta.servlet.*`).
   - Kompilasi bytecode dengan target Java 8 (`javac --release 8`) agar kompatibel penuh dengan Apache Tomcat 8.5 bawaan XAMPP (`C:\xampp\tomcat`).
   - Gunakan library `mysql-connector-java.jar` di `lib/` dan `web/WEB-INF/lib/`.
   - Simpan class utilitas database pada package `classes` (`src/java/classes/JDBC.java`) mengikuti pola playbook (`isConnected`, `message`, `disconnect()`, `runQuery(String query)`, `getData(String query)`).
   - Simpan servlet pada package `servlets` (`src/java/servlets/*.java`) dan daftarkan di `web/WEB-INF/web.xml` serta anotasi `@WebServlet`.
   - Ikuti struktur direktori `Web Pages` (`web/`) sesuai gambar/instruksi soal (contoh: `web/index.jsp`, `web/product/view.jsp`, `web/product/add.jsp`, `web/product/edit.jsp`).
   - Deploy hasil build (`build/web`) ke `C:\xampp\tomcat\webapps\<NamaProject>` dan uji langsung melalui `http://localhost:8080/<NamaProject>/`.

## Format Laporan PDF PBO
Referensi tata letak: `templates/pbo/TP_MOD_12_103032400104_Muhamad Alwan Suryadi.pdf`.

1. Penamaan file PDF akhir:
   `TP_MOD_[XX]_[NIM]_[Nama Lengkap].pdf`
   Contoh: `TP_MOD_13_103032400104_Muhamad Alwan Suryadi.pdf`
2. Identitas di bagian atas halaman 1 (rata kiri, tanpa bold):
   ```text
   Nama: [Nama Lengkap]
   NIM: [NIM]
   Kelas: [Kelas]
   K.Asprak: [Kode Asprak PBO]
   ```
3. Urutan isi laporan:
   - Query SQL dan screenshot phpMyAdmin (struktur tabel dan data dummy awal) jika modul menggunakan database.
   - Struktur folder project (disesuaikan dengan tampilan NetBeans pada soal).
   - Kode sumber setiap file Java dan JSP dengan tampilan latar terang (light theme) bernomor baris dan tanpa bold serta tanpa komentar.
   - Screenshot hasil pengujian setiap halaman dan alur fitur aplikasi secara berurutan.
   - Screenshot data akhir tabel di phpMyAdmin setelah operasi insert/update/delete.
4. Simpan hasil di `output/pbo/modul-XX/`.
