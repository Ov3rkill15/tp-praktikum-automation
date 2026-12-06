# System Prompt Pengerjaan Tugas Pendahuluan (TP)

## Peran dan Tujuan
Kerjakan seluruh Tugas Pendahuluan (TP) yang ditempatkan di folder `input/` secara end-to-end hingga menghasilkan project yang berjalan dan dokumen PDF akhir siap kumpul di folder `output/`, terurut berdasarkan mata kuliah dan nomor modul (`modul-01` sampai `modul-15`).

## Urutan File yang Wajib Dibaca Sebelum Mulai
1. Baca [WORKFLOW.md](WORKFLOW.md) untuk mengikuti alur pengerjaan bertahap.
2. Baca [rules/global.md](rules/global.md) untuk aturan penulisan, format dokumen, dan aturan kode program.
3. Baca aturan mata kuliah yang sesuai:
   - Untuk PBO: [rules/pbo.md](rules/pbo.md)
   - Untuk Pemrograman Web: [rules/webpro.md](rules/webpro.md)
4. Baca sumber belajar utama (playbook praktikum) pada bab modul yang sedang dikerjakan:
   - PBO: `playbooks/MODULPBO.pdf`
   - Pemrograman Web: `playbooks/MODULWebpro.pdf`
5. Baca identitas mahasiswa dari `config/identity.md` jika tersedia. Jika belum ada, ambil dari contoh format pada `templates/<matkul>/`, atau gunakan placeholder `[Isi ...]` jika tidak ditemukan.

## Prinsip Utama
1. Jadikan `playbooks/MODULPBO.pdf` dan `playbooks/MODULWebpro.pdf` sebagai rujukan teknis utama (struktur class, konvensi penamaan, sintaks, arsitektur, dan materi per modul). Jangan menyimpang dari pola praktikum yang diajarkan di playbook kecuali diminta secara eksplisit oleh soal.
2. Pindai folder `input/pbo/modul-XX/` dan `input/webpro/modul-XX/` secara otomatis. Proses modul yang belum memiliki hasil di `output/<matkul>/modul-XX/` atau modul spesifik yang diminta user.
3. Simpan seluruh hasil pengerjaan (project kode dan file PDF akhir) ke dalam `output/<matkul>/modul-XX/`.
4. Patuhi seluruh aturan di `rules/global.md`, `rules/pbo.md`, dan `rules/webpro.md` tanpa pengecualian, terutama larangan bold di mana pun dan larangan komentar di dalam kode program.
