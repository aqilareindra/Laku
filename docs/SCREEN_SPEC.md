# Laku — Spesifikasi layar Android

**Versi 1.0 · 27 Desember 2026**  
Lokasi `docs/SCREEN_SPEC.md` · [Kebutuhan produk](PRD.md) · [Alur pengguna](USER_FLOW.md)

## Cara menggunakan dokumen ini

Cari ID frame di bawah, baca aturan UF terkait, lalu periksa hanya frame yang dibutuhkan di FigCraft. Gunakan nama dan ID untuk pencarian desain. Angka ID bukan nama rute aplikasi. Layar dengan beberapa kondisi dapat berbagi satu implementasi.

- **Sumber** — Laporan inventaris dan audit OpenCode hingga R3.1 yang dikirim Rei, serta tangkapan layar Forum, Proyek dan Uji Pemahaman. Dokumen FigCraft `tes Laku design system`, halaman `Laku / Android • Material 3` (1).
- **Cakupan** — 32 frame produk, terdiri dari 30 frame 390 × 844 dan 2 panel pemulihan sandi. Papan desain, komponen dan frame bersarang dikecualikan.
- **Bukti** — Panah pada kolom navigasi mencatat konfigurasi yang dilaporkan. R3.1 menggantikan data lama pada tautan yang diubah. Pengujian klik menyeluruh belum dilakukan. Tujuan yang belum diketahui tidak boleh ditebak.
- **Batas kerja** — Phase 1A hanya menampilkan variasi statis dalam gallery debug setelah izin Rei. Kolom navigasi mendokumentasikan prototipe dan target interaksi berikutnya. Ikuti [TODO.md](../TODO.md) untuk fase aktif dan [DESIGN_SYSTEM.md](DESIGN_SYSTEM.md) untuk penyesuaian visual.

## Navigasi bersama · UF-02

| Tab | Tujuan FigCraft | Perilaku yang dituju |
|---|---|---|
| Beranda | 7974 | Kembali ke ringkasan belajar. |
| Roadmap | 3849 | Buka pemilihan jalur. Pertahankan akses ke navigasi utama. |
| Forum | 8473 | Buka diskusi umum. |
| Proyek | 8522 atau 8814 | Pilih kondisi berdasarkan progres roadmap pengguna. |
| Profil | 8568 | Buka profil yang sama dengan akses dari foto pengguna. |

**Penyesuaian Flutter.** L1 dan L7 menetapkan Roadmap aktif di Explore 3849 dan peta 3855. Pakai satu bilah atau rail sesuai L2. Panel node menutup akses ke latar. Dalam 1A, tampilkan tab aktif secara statis, termasuk Proyek di 8522 dan 8814.

**Mulai 1B.** Simpan posisi gulir tiap tab. Ketuk ulang untuk kembali ke atas, dengan kontrol fokus dan reset khusus peta. Sembunyikan navigasi utama pada autentikasi, overview, materi dan evaluasi. Kembali Android menutup panel atau detail terlebih dahulu, lalu dari tab utama lain menuju Beranda. Di Beranda ikuti perilaku sistem.

## Daftar frame dan interaksi

Nama frame disusun dari awalan pada judul kelompok dan nama pada tabel, dipisahkan tanda “ — ”. Angka dalam kurung pada aksi adalah ID kontrol, bukan frame tambahan.

### 02 · Auth · UF-01 · F07, F11

| ID | Nama | Isi dan tujuan | Navigasi prototipe |
|---|---|---|---|
| 7916 | Login | Email, kata sandi, masuk, daftar dan pemulihan. | Masuk → 7974, daftar → 7945, lupa sandi → 8442. |
| 7945 | Register | Nama lengkap, email, sandi dan konfirmasi, ikon tampilkan sandi. Petunjuk minimal 8 karakter. | Daftar → 3849, Masuk → 7916. Penawaran tes belum tersedia. |
| 8442 | Password Recovery — Request Link | Panel 358 × 288 untuk meminta tautan pemulihan melalui email. | Kirim → 8450. |
| 8450 | Password Recovery — Check Email | Panel 358 × 220 untuk konfirmasi pengecekan kotak masuk. | Tujuan berikutnya belum terverifikasi. |

Phase 1B memeriksa input kosong, format email, panjang dan kecocokan sandi. Phase 1C menggunakan akun contoh. Pada produk akhir, registrasi berhasil membuat sesi dan menawarkan tes opsional sebelum Beranda.

### 03 · Home · UF-02 · F01, F07, F12

| ID | Nama | Isi dan tujuan | Navigasi prototipe |
|---|---|---|---|
| 7974 | Beranda | Beranda V2. Sapaan, notifikasi, foto profil, kartu Lanjut Belajar dan lima kategori. Contoh Alamat IP 20%. | Tautan ke 3861, 3849, 3855 dan 3858 terdeteksi. Pemetaan tiap kontrol belum lengkap. Lihat juga navigasi bersama. |

Target kartu mengikuti kondisi pengguna. Tawarkan pilihan jalur atau tes saat kosong, Mulai Belajar setelah memilih, aktivitas terakhir pada roadmap utama saat aktif, serta sertifikat setelah lulus.

### 04 · Learning · UF-02, UF-03, UF-05 · F01, F02, F08

| ID | Nama | Isi dan tujuan | Navigasi prototipe |
|---|---|---|---|
| 3849 | Explore | Jelajahi bidang. Tab Roadmap Saya belum terkonfirmasi. | Pilih bidang → 3852. |
| 3852 | Roadmap Overview | Ringkasan Jaringan, tingkat, durasi, modul, keahlian, prasyarat dan syarat sertifikat. | Lanjut belajar → 3855. Kembali ke asal. |
| 3855 | Interactive Roadmap | Pohon kompetensi, hubungan prasyarat dan progres. | Pilih node → 3858. Ada tautan ke 7974. |
| 3858 | Node Detail | Panel Alamat IP. Status, tujuan, prasyarat, durasi, jumlah materi dan kuis. | Lanjut belajar → 3861. Ketuk latar atau tutup untuk kembali ke peta. |
| 3861 | Material — 60 Percent | Materi pada progres baca 60%. Mulai Kuis nonaktif. | Berikutnya → 3864. |
| 3864 | Material — 80 Percent | Progres baca 80%. Berikutnya (5265) nonaktif. Kontrol 5267 berlabel Mulai Uji Pemahaman. | 5267 → 6289 jika belum mengirim, → 5878 jika sudah selesai. |
| 6553 | Competency Completion | Konfirmasi satu kompetensi dan daftar aktivitas selesai, tanpa persetujuan mentor. | Lanjut belajar atau kembali → 3855. |
| 7560 | Roadmap — Required Competencies Completed | Seluruh kompetensi wajib selesai. Proyek terbuka, ujian dan sertifikat masih bersyarat. | Mulai Tantangan Proyek → 8814. Kembali → 3855. |

**Aturan produk.** Node terkunci menjelaskan prasyarat yang belum terpenuhi. Semua prasyarat harus selesai untuk membuka node. Dukung geser, zoom, fokus dan atur ulang peta. Materi dalam node terbuka dapat dipilih bebas. Tombol Tandai Selesai tersedia di akhir materi. Persentase baca 60/80 tidak membuktikan semua materi sudah ditandai selesai. Periksa syarat tersebut sebelum evaluasi. Pada node dengan kedua evaluasi, 5267 nonaktif sampai semua materi ditandai selesai. Tampilkan **Mulai Uji Pemahaman** lalu **Mulai Kuis** setelah jawaban valid dikirim. Frame 3864 menampilkan label awal secara statis.

### 05 · Learning — Uji Pemahaman · UF-04 · F04

| ID | Nama | Isi dan tujuan | Navigasi prototipe |
|---|---|---|---|
| 6289 | Answer | Pertanyaan konflik IP, panduan, isian, penghitung karakter, draf. Wajib tanpa nilai. | Kirim Jawaban (6327) → 6430. Hanya aktivitas ini yang selesai. |
| 6430 | Submitted | Konfirmasi, waktu kirim dan jawaban asli. | Lihat Diskusi → 6471. Lanjut Belajar (6465) → 5878 jika selesai, selain itu → 6289. |
| 6471 | Discussion | Pertanyaan, Jawaban Saya, jawaban peserta, dukungan dan komentar. | Tambahkan Revisi → 6512, kembali → 6430. Lanjut (6506) mengikuti syarat 6465. |
| 6512 | Reflection Revision | Jawaban awal hanya baca, editor Pemahaman Baru dan penghitung. | Simpan atau batal → 6471. Penyimpanan dinamis belum terbukti. |

Minimum bawaan 50 karakter, dapat diatur admin. Cegah akses jawaban lain sebelum pengiriman valid, termasuk lewat tautan langsung. Diskusi dan revisi opsional. Simpan jawaban asli. Jika node tidak memiliki kuis, lanjut sesuai aktivitas wajib tersisa.

### 05 · Quiz · UF-04 · F03

| ID | Nama | Isi dan tujuan | Navigasi prototipe |
|---|---|---|---|
| 5878 | Introduction | Pengantar, ambang 80, mulai atau pelajari lagi. | Mulai (5944) → 3867 bila Uji Pemahaman selesai, jika belum → 6289. Materi → 3864. |
| 3867 | Question | Satu soal, pilihan, nomor, indikator jawaban dan progres. | Akhir simulasi atau kirim → 5950. |
| 5950 | Review | Periksa pilihan sebelum dikumpulkan. | Kembali → 3867. Kirim → 6072 atau 6118 sesuai hasil simulasi. |
| 6072 | Result — Passed | Nilai lulus dan akses pembahasan. | Selesaikan Kompetensi (6112) → 6553 dan perbarui progres. Pembahasan → 6174. |
| 6118 | Result — Failed | Nilai di bawah 80, rekomendasi materi, tanpa pembahasan. | Ulangi (6166) → 5878 jika Uji Pemahaman selesai, jika belum → 6289. Materi → 3864. |
| 6174 | Answer Explanation | Tinjau jawaban dan alasan setelah lulus. | Buka materi → 3864. |

Simulasi menghubungkan 3 dari 20 soal. Ambang 80 terlihat pada label, hasil ditentukan variabel simulasi. Produk akhir mendukung kuis tanpa timer, konfirmasi keluar, lanjut dari jawaban sementara dan pengulangan tanpa batas. Pertahankan nilai tertinggi serta progres. Terapkan syarat Uji Pemahaman hanya jika aktivitas itu ditugaskan.

### 05 · Exam · UF-06 · F05, F06

| ID | Nama | Isi dan tujuan | Navigasi prototipe |
|---|---|---|---|
| 6607 | Introduction | Persiapan ujian. Akses dari alur persetujuan proyek belum tersedia. | Mulai → 6677. |
| 6677 | Question | Soal ujian dan waktu tersisa. | Review → 6730. Keluar (6691) → 3855 tanpa mengubah hasil. |
| 6730 | Review | Tinjau pilihan terakhir sebelum mengirim. | Kembali → 6677. Kirim → 6936 atau 6997. |
| 6936 | Result — Passed | Nilai lulus dan konfirmasi penerbitan sertifikat. | Kembali → 3855. Lihat Sertifikat belum terhubung. |
| 6997 | Result — Failed | Nilai, ambang 80 dan kompetensi untuk ditinjau. | Ulangi → 6607. Tinjau roadmap → 3855. |

Syarat masuk ujian adalah semua kompetensi selesai, proyek disetujui dan email terverifikasi. Admin menentukan jumlah soal dan durasi. Acak soal tiap percobaan. Timer tetap berjalan setelah keluar. Kembali ke sesi yang sama atau kumpulkan otomatis jika waktu habis. Ujian tidak menyediakan pembahasan.

### 06–08 · Forum, Project dan Profile · UF-05, UF-07, UF-08 · F06–F12

| ID | Nama lengkap | Isi dan tujuan | Navigasi prototipe |
|---|---|---|---|
| 8473 | Forum — Home | Diskusi Umum, cari, daftar thread, simpan, dukung, komentar dan tambah. Tanpa tab uraian. | Enam filter dua baris. Semua dan Jaringan menampilkan data. Empat bidang lain menampilkan keadaan kosong. Detail, pencarian dan pembuatan belum terhubung. |
| 8522 | Project — Home | Tantangan dan Proyek Saya. Kartu Simulasi Jaringan Lab Kampus terkunci dengan pesan “Selesaikan seluruh kompetensi Jaringan.” | Tujuan umum tab Proyek. Akses detail belum terverifikasi. |
| 8814 | Project — Home — Challenge Available | Varian kartu tersedia dengan tanda centang dan Mulai Proyek. | Dari 7560. Tombol Mulai Proyek belum punya tujuan. |
| 8568 | Profile — Home | Identitas, statistik, Edit Profil, Karier Saya dan Pembelajaran. | Portofolio, Sertifikat, CV Builder, Roadmap Saya, Riwayat Belajar dan Tes Minat dan Bakat terlihat. Tujuan menu belum terverifikasi. |

Proyek yang disetujui tetap di Proyek Saya. XP, hari beruntun dan riwayat belajar pada Profil adalah contoh visual. Aturan gamifikasi belum disetujui.

## Prioritas demo dan kondisi tambahan

Ikuti M01–M09 untuk 32 frame. Jangan membuat tujuan baru hanya karena tombolnya terlihat.

| Fase | Cakupan | Pemeriksaan |
|---|---|---|
| 1A | Tampilan statis dan gallery debug | Varian dapat dibuka secara terpisah, visual, gulir, keyboard, ukuran teks, target sentuh 48 × 48 dp dan perangkat. |
| 1B | Navigasi dan interaksi | Tab, kembali, validasi, gestur peta dan kontrol evaluasi. |
| 1C | Simulasi lokal | Prasyarat, progres, nilai, akses proyek dan kelayakan ujian. |

Saat layanan tersedia, tangani kondisi memuat, kosong, gagal dan coba lagi. Hindari menampilkan data lama sebagai hasil baru.

### Tujuan yang masih menunggu desain atau verifikasi

- **Akun dan Beranda** — Selamat Datang, sesi awal, atur ulang sandi, verifikasi email, penawaran dan hasil tes, notifikasi serta variasi Beranda.
- **Belajar** — Roadmap Saya, kondisi terkunci, pemilihan cabang, penanda materi selesai dan transisi antar-node hingga 7560.
- **Proyek dan kelulusan** — Detail, draf, pengumpulan, masukan, revisi, persetujuan admin, akses ujian 6607 dan pratinjau sertifikat.
- **Forum dan Profil** — Pencarian, thread, moderasi, bookmark, edit profil, pengaturan, portofolio dan pembuat CV. Periksa dulu kemungkinan berupa panel atau kondisi layar yang sama.

## Uji penerimaan alur Phase 1B–1C

Skenario berikut adalah target uji, bukan hasil pengujian. Gunakan data contoh lokal untuk demo.

| Uji | Hasil yang diharapkan |
|---|---|
| Belajar pertama kali | Setelah semua materi wajib selesai, 3864 → 6289 → 6430. Pengiriman saja belum membuka 6553 jika kuis wajib. |
| Masuk langsung ke kuis | Pada node dengan Uji Pemahaman wajib yang belum selesai, Mulai di 5878 mengarah ke 6289. |
| Jalur opsional | Dari 6430, langsung lanjut atau buka 6471 → 6512 → 6471. Keduanya dapat menuju 5878 setelah jawaban terkirim. |
| Gagal dan coba lagi | Hasil 79 → 6118 tanpa akses 6174. Ulangi atau tinjau materi lalu kembali ke kuis tanpa mengirim ulang uraian. |
| Lulus | Hasil 80 → 6072. Pembahasan tersedia. Selesaikan Kompetensi → 6553. Progres hanya bertambah sekali. |
| Proyek | Kondisi belum lengkap menampilkan 8522. Dari 7560 buka 8814. Perpindahan tab di Flutter mempertahankan status yang benar. |
| Ujian | Keluar dari 6677 menuju 3855 tanpa menetapkan hasil. Pengujian persistensi timer lintas sesi menunggu implementasi terkait. |
| Navigasi dan Forum | Kunjungi kelima tab, uji kembali dan posisi gulir. Pilih kategori kosong lalu Semua untuk memulihkan daftar. |
