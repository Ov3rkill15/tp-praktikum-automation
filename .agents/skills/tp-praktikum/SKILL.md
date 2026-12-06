---
name: tp-praktikum
description: Mengerjakan Tugas Pendahuluan (TP) praktikum PBO dan Pemrograman Web secara end-to-end berdasarkan playbook resmi praktikum, aturan mata kuliah, dan format keluaran PDF. Selalu menanyakan identitas mahasiswa (Nama, NIM, Kelas, Kode Asprak) terlebih dahulu saat baru ditarik atau belum dikonfigurasi.
---

# Skill Pengerjaan TP Praktikum (PBO & Pemrograman Web)

## Langkah Wajib Pertama: Tanya Identitas Mahasiswa
Setiap kali skill ini dipanggil pada workspace yang baru ditarik, atau ketika `config/identity.md` belum ada / belum lengkap, wajib berhenti dan langsung menanyakan kepada user sebelum memulai pengerjaan apa pun:
1. Nama lengkap
2. NIM
3. Kelas
4. Kode Asprak (PBO dan/atau Pemrograman Web)

Aturan keras:
- Dilarang keras menebak atau menyalin identitas mahasiswa dari contoh PDF di folder `templates/`.
- Simpan jawaban user ke `config/identity.md` (diabaikan oleh git) lalu lanjutkan pengerjaan.
- Jika user meminta memakai identitas lain, perbarui `config/identity.md` sebelum membuat dokumen PDF.

## Referensi Wajib
Setelah identitas dikonfirmasi, baca dan ikuti secara berurutan:
1. `GEMINI.md`
2. `WORKFLOW.md`
3. `rules/global.md`
4. `rules/pbo.md` (untuk PBO) dan/atau `rules/webpro.md` (untuk Pemrograman Web)
5. Playbook sumber belajar utama:
   - `playbooks/MODULPBO.pdf`
   - `playbooks/MODULWebpro.pdf`
6. Contoh tata letak (hanya format, bukan identitas):
   - `templates/pbo/`
   - `templates/webpro/`

## Ringkasan Aturan Inti
1. Pindai soal di `input/<matkul>/modul-XX/` secara berurutan.
2. Bangun project asli di `output/<matkul>/modul-XX/`, jalankan di server lokal, uji langsung ke database MySQL/phpMyAdmin, dan ambil screenshot asli seluruh tahap.
3. Susun PDF akhir sesuai format mata kuliah di `output/<matkul>/modul-XX/` menggunakan identitas dari `config/identity.md`.
4. Jangan gunakan bold di mana pun (chat, heading, paragraf, PDF, maupun blok kode).
5. Jangan sertakan komentar apa pun di dalam seluruh kode program, termasuk hapus komentar bawaan framework.
6. Verifikasi halaman PDF secara visual dan matikan server sementara setelah selesai.
