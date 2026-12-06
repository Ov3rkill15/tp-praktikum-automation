# Aturan Global Pengerjaan TP

Aturan ini berlaku untuk seluruh mata kuliah (PBO maupun Pemrograman Web) tanpa pengecualian.

## Aturan Gaya Penulisan dan Format Dokumen
1. Ikuti struktur, urutan, dan gaya tata letak file contoh pada `templates/<matkul>/` secara konsisten.
2. Jangan gunakan bold di mana pun:
   - Tidak ada bold pada teks biasa, judul, subjudul, label file, maupun respons chat.
   - Tidak ada `font-weight: bold` pada CSS dokumen PDF maupun di dalam blok kode syntax highlighting.
3. Jangan gunakan garis pemisah horizontal seperti `---`, `***`, atau `___`.
4. Jangan gunakan emoji, ikon dekoratif, atau simbol hiasan apa pun.
5. Jangan gunakan highlight teks, warna teks dekoratif, atau variasi jenis font yang tidak perlu pada narasi.
6. Gunakan bahasa Indonesia yang natural, singkat, dan langsung ke inti layaknya tulisan mahasiswa.
7. Hindari gaya bahasa AI:
   - Tidak ada kalimat pembuka atau penutup basa-basi.
   - Tidak ada frasa klise seperti "Penting untuk dicatat", "Dapat disimpulkan bahwa", "Secara keseluruhan", atau "Di era digital".
   - Gunakan paragraf singkat jika lebih tepat dibanding daftar bullet bertingkat.

## Aturan Kode Program
1. Kode harus rapi, valid, sesuai standar materi pada playbook praktikum, dan benar-benar berjalan saat diuji.
2. Jangan sertakan komentar apa pun di dalam kode program (`//`, `/* ... */`, `#`, `<!-- ... -->`, `{{-- ... --}}`).
3. Hapus seluruh komentar bawaan generator atau template framework (misalnya docblock default Laravel pada model/migration/controller atau komentar bawaan NetBeans) sebelum kode dimasukkan ke PDF laporan.
4. Seluruh kode yang dicantumkan di laporan PDF harus 100% identik dengan file kode yang dijalankan saat pengujian.

## Aturan Penamaan Modul dan Folder
1. Gunakan format dua digit berbasis urutan minggu/modul: `modul-01`, `modul-02`, hingga `modul-15`.
2. Jangan campurkan file input, template, playbook, dan output dalam satu folder.
3. Setiap modul di `output/<matkul>/modul-XX/` berisi folder project yang bisa dijalankan serta file PDF akhir siap kumpul.

## Aturan Verifikasi dan Lingkungan Lokal
1. Selalu uji aplikasi secara nyata sebelum mengambil screenshot.
2. Periksa setiap halaman PDF hasil akhir secara visual sebelum menyatakan tugas selesai.
3. Matikan kembali proses server sementara setelah pengujian dan pengambilan screenshot selesai.
