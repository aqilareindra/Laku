# Laku — Dokumen kebutuhan produk

**Versi 1.0 · 27 Desember 2026**  
Lokasi `docs/PRD.md` · Platform awal Android · Bahasa Indonesia saja

> **Ruang lingkup** — Bagian 2 menetapkan target Phase 1A. Bagian 3–6 menjelaskan produk yang dituju. Ikuti [TODO.md](../TODO.md) untuk urutan kerja. Implementasi Flutter dan setiap perpindahan fase memerlukan persetujuan eksplisit Rei.

## 1. Masalah dan tujuan

Orang yang ingin belajar TI sering kesulitan menentukan urutan belajar, mengenali prasyarat, dan menilai kesiapan untuk menerapkan materi. Laku memetakan kompetensi dalam pohon interaktif. Pengguna bisa melihat apa yang perlu dipelajari berikutnya, menjelaskan pemahaman sendiri, lalu membuktikan keterampilan melalui proyek dan ujian.

- **Pengguna sasaran** — Semua kalangan yang tertarik belajar TI, termasuk pemula yang belum menentukan bidang.
- **Lima bidang awal** — Troubleshooting, jaringan, keamanan siber, Internet of Things (IoT), dan robotika.
- **Tujuan proyek** — Memenuhi tugas kuliah dan membangun portofolio. Publikasi umum direncanakan jauh setelah tahap awal.

## 2. Prioritas minggu pertama — demo antarmuka Android

Target tim untuk minggu pertama adalah menampilkan 32 frame dalam Flutter sebelum penilaian desain oleh dosen. Cakupan ini dapat berubah setelah tinjauan. Gunakan Preview Gallery khusus debug untuk memilih tampilan secara independen.

**Acuan desain.** Gunakan FigCraft MCP pada halaman 1, `Laku / Android • Material 3`. Ikuti [inventaris layar](SCREEN_SPEC.md) dan [keputusan desain](DESIGN_SYSTEM.md). Beranda V2 (7974) menjadi acuan Beranda. Ukuran referensi layar 390 × 844.

| ID | Kriteria penerimaan demo |
|---|---|
| UI-01 | Gallery memuat 30 frame layar dan dua panel pemulihan sandi. Bandingkan tiap varian dengan sumbernya dan catat selisih visual. |
| UI-02 | Setiap tampilan dapat dipilih dan ditutup dalam gallery debug. Bilah atau rail menunjukkan tab aktif sesuai L1–L3 dan L7. Navigasi produk dan perilaku kembali antarhalaman masuk Phase 1B. |
| UI-03 | Gunakan data contoh statis. Izinkan gulir dan fokus untuk memeriksa tata letak. Tombol produk tidak memicu aksi. Validasi formulir masuk Phase 1B, simulasi akun dan progres masuk Phase 1C. |
| UI-04 | Tema terang dan komponen berulang digunakan bersama. Layar tetap dapat digunakan pada lebar berbeda, saat teks diperbesar dan saat papan ketik terbuka. |
| UI-05 | Demo berjalan dengan data lokal tanpa layanan eksternal. Uji pada POCO M7 Pro dan periksa setidaknya satu lebar layar lain. Catat hasil pemeriksaan dan keterbatasannya. |

**Di luar demo** — Backend, API, basis data sungguhan, autentikasi nyata termasuk Google, dashboard admin, penilaian dan validasi proyek sungguhan, penerbitan sertifikat, serta notifikasi push. Tampilan fitur tersebut boleh disimulasikan jika frame pengguna tersedia.

## 3. Peran dan akses produk

| Peran | Tanggung jawab dan batas akses |
|---|---|
| Pengguna | Mengelola profil, roadmap, jawaban, pengumpulan proyek, diskusi, sertifikat dan portofolio miliknya. Dapat membaca dan menanggapi diskusi yang terbuka baginya. |
| Admin | Memantau statistik dan status akun, mengelola roadmap, prasyarat, materi, pertanyaan, kunci jawaban, durasi ujian, tes minat bakat, tantangan dan sertifikat. Memeriksa proyek serta memoderasi forum. |
| Mentor | Kandidat peran masa depan. Belum memiliki hak akses pada versi awal. |

Dashboard admin web terpisah adalah **pilihan sementara** untuk memudahkan penyuntingan konten dan pemeriksaan proyek. Platformnya menunggu diskusi tim.

## 4. Kebutuhan fungsional dan kriteria penerimaan produk

Setiap baris menyatakan hasil yang dapat diuji ketika modul terkait dikembangkan. Urutan prioritas produk mengikuti alur belajar inti, kemudian fitur pendukung. Fitur pendukung tetap wajib jika menjadi syarat penyelesaian node.

| ID | Fitur | Hasil yang diharapkan |
|---|---|---|
| F01 | Roadmap | Pengguna dapat mengikuti beberapa roadmap dan menetapkan satu sebagai prioritas Lanjut Belajar di Beranda. Node terhubung sesuai prasyarat. |
| F02 | Materi | Pengguna dapat membaca teks, gambar, cuplikan kode dan referensi eksternal serta menonton video YouTube pada node yang terbuka. |
| F03 | Kuis | Nilai minimal 80 untuk lulus. Pengguna dapat mengulang tanpa batas. |
| F04 | Uji Pemahaman | Aktivitas pendukung wajib pada node yang memuatnya. Setelah mempelajari materi, pengguna mengirim jawaban uraian sendiri sebelum melihat jawaban lain. Pengiriman menyelesaikan aktivitas tanpa nilai. Membaca dan mengomentari thread bersifat opsional. |
| F05 | Ujian akhir | Setelah semua kompetensi selesai, proyek disetujui dan email terverifikasi, pengguna dapat mengikuti ujian pilihan ganda berbatas waktu. Soal diacak tiap percobaan. Nilai minimal 80. Pengguna yang gagal dapat mengulang. |
| F06 | Sertifikat | Setelah seluruh syarat kelulusan terpenuhi, sistem otomatis menerbitkan PDF yang dapat diunduh, berisi nama lengkap, roadmap, tanggal kelulusan, ID unik dan kode QR. Verifikasi publik dapat menyusul. |
| F07 | Tes minat bakat | Pengguna dapat melewati tes setelah registrasi, mengaksesnya kembali kapan saja dan menerima rekomendasi bidang. |
| F08 | Tantangan proyek | Pengguna mengirim tautan GitHub, deskripsi dan tangkapan layar hasil proyek. Admin memberi umpan balik, meminta revisi atau menyetujui. Pengguna dapat mengirim ulang revisi. |
| F09 | Portofolio dan pembuat CV | Pengguna dapat menyusun portofolio dari kompetensi dan hasil proyek serta membuat dan mengunduh CV. |
| F10 | Forum umum | Pengguna dapat membuat topik dan komentar seputar TI tanpa harus menjawab pertanyaan materi. Admin dapat memoderasi diskusi. |
| F11 | Akun dan profil | Pengguna dapat mendaftar, masuk dengan email dan kata sandi, memulihkan kata sandi, mengubah profil dan keluar. Google Sign-In menyusul setelah autentikasi email. |
| F12 | Notifikasi | Tampilkan pengingat belajar, hasil pemeriksaan proyek, balasan diskusi, penerbitan sertifikat dan pembaruan materi atau roadmap di dalam aplikasi. Notifikasi push menyusul. |

## 5. Aturan lintas fitur

1. Node awal tanpa prasyarat tersedia langsung. Node lain terkunci sampai **semua** prasyaratnya selesai. Jika satu dari dua cabang belum selesai, node gabungan tetap terkunci.
2. Selesaikan materi dan setiap aktivitas wajib yang ditetapkan pada node. Jika keduanya wajib, urutannya materi → Uji Pemahaman → kuis → kompetensi selesai. Mengirim uraian tidak mengubah nilai kuis, hasil ujian atau keputusan admin.
3. Hitung progres per roadmap dengan rumus `node kompetensi selesai / total node kompetensi × 100%`. Lima dari 20 node berarti 25%. Tampilkan status proyek, ujian dan sertifikat secara terpisah.
4. Alur proyek menggunakan status Draf → Menunggu pemeriksaan → Disetujui. Jika admin meminta revisi, status berubah menjadi Perlu revisi dan kembali ke Menunggu pemeriksaan setelah dikirim ulang.
5. Progres materi 100% masih memungkinkan proyek menunggu pemeriksaan. Sertifikat baru terbit setelah semua kompetensi selesai, proyek disetujui, email terverifikasi dan ujian akhir lulus.

## 6. Kebutuhan nonfungsional

| Aspek | Ketentuan |
|---|---|
| Platform dan bahasa | Android terlebih dahulu, orientasi awal potret. iOS dapat dipertimbangkan kemudian. Seluruh antarmuka dan pesan sistem berbahasa Indonesia. Pertahankan istilah teknis yang lazim. |
| Tampilan | Material Design 3, tema terang terpusat, animasi mengikuti pola Material. Tema gelap menyusul. Gunakan ukuran frame sebagai referensi proporsi dan sesuaikan tata letak dengan ruang layar. |
| Aksesibilitas | Area sentuh minimal 48 × 48 dp. Pastikan teks terbaca saat diperbesar, kontras memadai dan status dapat dikenali tanpa mengandalkan warna saja. |
| Performa | Target 60 FPS saat menggulir dan berpindah layar pada perangkat uji. Ukur dalam mode profil. Laporkan hasil aktual dan bagian yang tersendat. |
| Koneksi | Produk akhir mengutamakan koneksi internet dan menyimpan cache lokal materi yang pernah dibuka. Cakupan cache media belum diputuskan. Pembelajaran luring penuh di luar cakupan awal. |

## 7. Tahapan dan keputusan terbuka

| Tahap | Hasil yang dituju |
|---|---|
| Dokumentasi | Panduan tersedia di [AGENTS.md](../AGENTS.md). Tunggu izin implementasi dan persetujuan task. |
| Demo minggu pertama | Penuhi UI-01 hingga UI-05 untuk layar yang sudah disepakati. |
| Phase 1B dan 1C | Tambahkan navigasi dan interaksi, kemudian simulasi lokal serta uji integrasi. |
| Phase 2–4 | Validasi kandidat backend, integrasikan layanan dan siapkan rilis setelah persetujuan tiap fase. |
| Jangka panjang | Evaluasi kesiapan publikasi, verifikasi publik sertifikat, peran Mentor dan dukungan iOS. |

**Hal yang perlu diputuskan sebelum pekerjaan terkait**

- Tujuan interaksi dan layar yang belum tersedia di SCREEN_SPEC.
- Platform admin dan pilihan backend, autentikasi serta basis data setelah uji konsep sesuai [arsitektur](ARCHITECTURE.md).
- Aktivitas wajib per node, durasi ujian, cakupan cache dan tujuan kode QR sebelum layanan verifikasi tersedia.

Jika suatu detail belum disepakati, catat sebagai pertanyaan pada dokumen terkait. Jangan memperluas target mingguan berdasarkan daftar fitur produk.
