# Laku — Alur pengguna

**Versi 1.0 · 27 Desember 2026**  
Lokasi `docs/USER_FLOW.md` · Acuan [PRD Laku v1.0](PRD.md) · Android · Bahasa Indonesia

Dokumen ini menjelaskan perilaku produk dari sudut pandang pengguna. Nomor F mengacu pada kebutuhan di PRD. Gunakan bagian yang relevan untuk setiap pekerjaan.

**Batas fase.** Phase 1A menampilkan 32 frame statis melalui gallery debug. Gunakan [SCREEN_SPEC.md](SCREEN_SPEC.md) untuk kondisi tampilan. Panah dan tindakan di bawah menjelaskan perilaku produk. Phase 1B menambahkan navigasi dan validasi lokal. Phase 1C menyimulasikan aturan dengan data dalam memori. Persistensi lintas proses serta layanan nyata menunggu integrasi. Ikuti [TODO.md](../TODO.md) dan tunggu izin Rei.

## Alur utama

```mermaid
flowchart TD
    A[Beranda] --> B[Pilih atau lanjutkan roadmap]
    B --> C[Pelajari materi di node terbuka]
    C --> D[Selesaikan aktivitas wajib]
    D --> E{Semua kompetensi selesai?}
    E -->|Belum| B
    E -->|Ya| F[Kirim proyek]
    F --> G{Keputusan admin}
    G -->|Revisi| H[Baca masukan dan perbaiki]
    H --> F
    G -->|Disetujui| I{Email terverifikasi?}
    I -->|Belum| J[Verifikasi email]
    J --> I
    I -->|Ya| K[Ujian akhir]
    K --> L{Nilai minimal 80?}
    L -->|Belum| M[Pelajari ulang atau coba lagi]
    M --> K
    L -->|Ya| N[Lihat sertifikat]
```

## UF-01 · Masuk, daftar dan pemulihan akun — F07, F11

| Kondisi atau tindakan | Tujuan dan respons |
|---|---|
| Buka aplikasi | Setelah layar pembuka, periksa sesi. Sesi valid langsung ke Beranda, termasuk setelah aplikasi ditutup. |
| Pertama kali tanpa sesi | Tampilkan satu halaman Selamat Datang dengan pilihan Masuk dan Daftar. Pada kunjungan berikutnya tanpa sesi, buka Masuk. |
| Daftar | Isi nama lengkap, email, kata sandi dan konfirmasi. Validasi sebelum mengirim. Jika berhasil, masuk otomatis dan tawarkan Tes Minat Bakat. |
| Ikuti atau lewati tes | Ikuti tes untuk melihat rekomendasi bidang lalu lanjut ke Beranda. Lewati untuk langsung ke Beranda. Tes tetap tersedia di Profil. |
| Masuk | Gunakan email dan kata sandi. Jika berhasil, buka Beranda. Google Sign-In menyusul pada fase autentikasi berikutnya. |
| Lupa kata sandi | Buka pemulihan, selesaikan pengaturan ulang, lalu kembali ke Masuk. |
| Sesi kedaluwarsa atau keluar | Saat kedaluwarsa, beri tahu pengguna dan arahkan ke Masuk. Saat keluar, hapus sesi lokal dan tampilkan Masuk. |

Tampilkan kesalahan yang sesuai untuk format email, email terdaftar, konfirmasi berbeda, kredensial salah, koneksi terputus atau server tidak tersedia. Pengguna dapat memperbaiki input atau mencoba kembali. Pengguna boleh belajar sebelum email terverifikasi.

## UF-02 · Navigasi, Beranda dan notifikasi — F01, F07, F12

Lima tujuan utama ialah **Beranda, Roadmap, Forum, Proyek, Profil**. Gunakan satu bilah atau rail adaptif sesuai [sistem desain](DESIGN_SYSTEM.md) L1–L3. Explore 3849 dan peta 3855 menampilkan Roadmap aktif. Panel 3858 menutup akses ke latar. Sembunyikan navigasi utama pada autentikasi, overview, materi, Uji Pemahaman, kuis dan ujian. Mulai Phase 1B, simpan posisi gulir tab. Ketuk ulang untuk kembali ke atas. Peta mengikuti L7.

- **Kembali Android** — Dari detail, kembali ke layar asal. Dari tab utama lain, kembali ke Beranda. Dari Beranda, ikuti perilaku sistem Android. Saat evaluasi, ikuti aturan UF-04 dan UF-06.
- **Belum memilih roadmap** — Tawarkan pemilihan bidang atau tes. Jika sudah memilih tetapi belum mulai, tampilkan Mulai Belajar.
- **Sedang belajar** — Kartu Lanjut Belajar membuka aktivitas terakhir yang belum selesai pada roadmap utama, termasuk materi, Uji Pemahaman, kuis atau proyek. Jika proyek menunggu pemeriksaan, buka status pengumpulan.
- **Sudah lulus** — Tawarkan Lihat Sertifikat dan pilihan memulai roadmap lain. Progres materi 100% saja belum berarti lulus.
- **Kategori** — Buka detail bidang berisi nama, deskripsi, kompetensi, estimasi waktu, jumlah materi, tingkat kesulitan dan aksi Mulai atau Lanjut Belajar.
- **Foto profil** — Buka tab Profil yang sama dengan navigasi bawah.
- **Ikon notifikasi** — Buka daftar dengan penanda belum dibaca. Ketuk untuk menuju konten terkait sesuai hak akses. Cakupan awal meliputi pengingat belajar, review proyek, balasan, sertifikat dan pembaruan materi atau roadmap. Notifikasi push menyusul.

## UF-03 · Roadmap dan materi — F01, F02

1. Buka **Roadmap → Jelajahi** untuk melihat pilihan atau **Roadmap Saya** untuk jalur yang diikuti dan selesai. Pengguna dapat mengikuti beberapa jalur dengan satu jalur utama di urutan teratas.
2. Pilih jalur untuk membuka pohon kompetensi. Tampilkan garis prasyarat, status dan persentase progres. Dukung geser, cubit untuk mengatur skala, atur ulang tampilan dan fokus ke node aktif.
3. Ketuk node untuk membuka panel bawah berisi nama, deskripsi, estimasi waktu, prasyarat, jumlah materi, jenis evaluasi dan status.

| Status | Aksi dari panel |
|---|---|
| Terkunci | Jelaskan prasyarat yang belum selesai dan sediakan akses ke node tersebut. Blokir materi serta evaluasi node terkunci. |
| Tersedia | Mulai. Node awal tanpa prasyarat langsung tersedia. |
| Sedang dipelajari | Lanjutkan aktivitas yang belum selesai. |
| Selesai | Pelajari Ulang, lihat jawaban sebelumnya atau ulangi kuis sebagai latihan. |

4. Dalam node terbuka, pilih materi dalam urutan bebas. Pengguna dapat membaca teks, gambar dan cuplikan kode, menonton video atau membuka referensi. Tekan **Tandai Selesai** setelah mencapai akhir tiap materi.
5. Setelah semua materi selesai, jalankan aktivitas wajib yang tersedia sesuai UF-04. Jika tak ada evaluasi, materi terakhir menuntaskan node. Untuk kedua evaluasi, ikuti kontrol 5267 di DESIGN_SYSTEM. Setelah semua materi ditandai selesai, tampilkan Mulai Uji Pemahaman, lalu Mulai Kuis setelah jawaban valid terkirim.
6. Tampilkan konfirmasi selesai, perbarui progres dan buka setiap node yang **semua** prasyaratnya terpenuhi. Tawarkan Kembali ke Roadmap atau Lanjut Belajar. Jika beberapa cabang terbuka, biarkan pengguna memilih. Setelah node terakhir, arahkan ke UF-05.

Progres per roadmap = jumlah node kompetensi selesai dibagi total node kompetensi × 100%. Proyek, ujian dan sertifikat memiliki status terpisah. Belajar ulang mempertahankan progres, nilai kuis tertinggi dan akses yang sudah terbuka.

## UF-04 · Uji Pemahaman dan kuis — F03, F04

Ikuti urutan di bawah hanya untuk aktivitas yang ada pada node. Jika keduanya tersedia, selesaikan Uji Pemahaman sebelum kuis.

**Uji Pemahaman.** Buka pertanyaan dari materi. Tulis jawaban sendiri dan kirim. Admin mengatur panjang minimum per pertanyaan, bawaan 50 karakter. Jika kurang, tampilkan syarat dan izinkan perbaikan. Jika valid dan tersimpan, aktivitas wajib ini selesai tanpa nilai. Pengguna boleh langsung lanjut atau membaca jawaban orang lain dan berdiskusi. Pertahankan jawaban asli saat pengguna menambahkan revisi pemahaman. Akses diskusi selalu mensyaratkan jawaban sendiri, termasuk saat masuk dari notifikasi.

**Kuis.** Tampilkan satu soal per halaman, pilihan jawaban, progres, nomor soal dan penanda yang sudah dijawab. Pengguna bebas berpindah nomor, maju atau mundur sebelum mengumpulkan. Kuis tanpa batas waktu. Saat keluar, minta konfirmasi. Jika dikonfirmasi, simpan jawaban sementara agar pengguna dapat melanjutkan. Jika dibatalkan, tetap di kuis.

| Hasil percobaan | Tampilan dan tindakan |
|---|---|
| Di bawah 80 dan belum lulus | Tampilkan nilai, status dan jumlah benar/salah. Sembunyikan pembahasan, kunci jawaban dan tombol pembahasan. Tawarkan Pelajari Ulang atau Ulangi Kuis tanpa batas. |
| Minimal 80 | Tampilkan nilai dan status. Pengguna dapat meninjau jawaban benar/salah beserta pembahasan, belajar ulang, latihan lagi atau melanjutkan. |
| Latihan setelah lulus | Pertahankan nilai tertinggi. Hasil lebih rendah tidak membatalkan kelulusan sebelumnya. |

## UF-05 · Proyek dan pemeriksaan admin — F08

**Proyek** memiliki dua tab. **Tantangan** memuat kartu utama dan daftar Tantangan lainnya. **Proyek Saya** mencakup seluruh proyek yang sudah dimulai, termasuk yang disetujui.

- Sebelum seluruh kompetensi terkait selesai, tampilkan informasi dan alasan terkunci. Untuk kartu Simulasi Jaringan Lab Kampus gunakan “Selesaikan seluruh kompetensi Jaringan.”
- Setelah prasyarat terpenuhi, buka detail berisi judul, latar belakang, tingkat kesulitan, estimasi, kompetensi, persyaratan, kriteria keberhasilan dan referensi. Ketuk **Mulai Proyek** untuk masuk ke Proyek Saya.

| Status | Aksi dan transisi |
|---|---|
| Draf | Isi tautan GitHub, deskripsi dan tangkapan layar. Simpan untuk nanti atau kirim pengumpulan lengkap ke admin. |
| Menunggu pemeriksaan | Pengguna melihat pengumpulan. Admin memeriksa dan menyetujui atau meminta revisi. |
| Perlu revisi | Baca masukan, perbaiki pengumpulan dan kirim ulang. Status kembali ke Menunggu pemeriksaan. |
| Disetujui | Lihat hasil di Proyek Saya. Proyek otomatis masuk portofolio dengan penanda terverifikasi. Periksa syarat ujian di UF-06. |

## UF-06 · Ujian akhir dan kelulusan — F05, F06

**Syarat masuk** — Seluruh kompetensi selesai, proyek disetujui dan email terverifikasi. Jika ada syarat yang belum terpenuhi, arahkan pengguna ke langkah yang masih diperlukan. Ujian tidak menjadi prasyarat proyek.

1. Admin menentukan jumlah soal dan durasi. Saat ujian dimulai, acak soal pilihan ganda untuk percobaan tersebut. Pengguna bebas menavigasi nomor soal.
2. Pengguna tidak dapat menjeda ujian. Waktu tetap berjalan saat aplikasi ditinggalkan atau tertutup. Jika masih ada waktu, buka kembali sesi yang sama. Saat waktu habis, kumpulkan otomatis.
3. Setelah dikumpulkan, tampilkan nilai tanpa pembahasan. Jika di bawah 80, tampilkan kompetensi yang perlu ditinjau serta pilihan Pelajari Ulang dan Ulangi Ujian.
4. Jika nilai minimal 80, tandai roadmap lulus dan terbitkan sertifikat otomatis setelah syarat terpenuhi. Tampilkan **Lihat Sertifikat** menuju UF-08.

## UF-07 · Forum dan moderasi — F10, F04

Forum membuka **Diskusi Umum**. Uji Pemahaman tetap di materi. Dari daftar, pengguna dapat mencari judul atau isi, memfilter lima bidang, melihat diskusi belum terjawab serta mengurutkan terbaru atau terpopuler.

- **Buat** — Ketuk tombol tambah, isi judul, kategori dan isi. Gambar, cuplikan kode dan tag bersifat opsional. Terbitkan untuk membuka thread.
- **Berinteraksi** — Buka thread, beri dukungan, komentar, balas satu tingkat, simpan atau laporkan. Pemilik dapat mengedit, menghapus dan menandai jawaban sebagai solusi.
- **Moderasi** — Pada kedua jenis diskusi, admin meninjau laporan dan dapat menyembunyikan atau menghapus konten, mengunci diskusi, memberi peringatan atau menangguhkan akun.

## UF-08 · Profil, sertifikat dan portofolio — F06, F07, F09, F11

| Dari Profil | Alur pengguna |
|---|---|
| Ringkasan | Lihat foto, nama, email, jumlah roadmap diikuti, kompetensi selesai dan proyek. Buka Tes Minat Bakat, Thread Saya atau diskusi tersimpan. |
| Edit Profil | Nama lengkap wajib untuk sertifikat. Foto, bio, institusi, lokasi, GitHub, LinkedIn dan situs pribadi opsional. Simpan perubahan untuk kembali ke Profil. |
| Sertifikat Saya | Pilih sertifikat → pratinjau → unduh PDF, bagikan atau lihat detail kompetensi. Hasil ujian yang lulus membuka pratinjau yang sama. Sertifikat memuat nama lengkap, roadmap, tanggal, ID unik dan kode QR. Verifikasi publik menyusul. |
| Portofolio | Lihat proyek yang disetujui admin atau tambahkan proyek pribadi. Hanya proyek yang diverifikasi Laku mendapat penanda terverifikasi. |
| Pembuat CV | Pilih data profil, pendidikan, kompetensi selesai, sertifikat dan proyek terverifikasi atau pribadi. Tambahkan pengalaman organisasi atau kerja secara manual. Pilih informasi yang ditampilkan → pratinjau → unduh PDF. |
| Pengaturan | Ubah kata sandi, kelola notifikasi, lihat kebijakan privasi, syarat dan ketentuan atau Tentang Laku. Pengaturan tema menyusul saat tema gelap tersedia. |
| Keluar atau hapus akun | Keluar mengikuti UF-01. Hapus akun meminta konfirmasi terpisah. Jika dibatalkan, akun tetap aktif. Kebijakan penghapusan data perlu ditetapkan sebelum implementasi. |

## Acuan tampilan

- Beranda V2 menjadi acuan. Cocokkan variasi pengguna baru dan progres dengan frame yang tersedia.
- Proyek mempertahankan dua tab. Teks prasyarat di UF-05 menggantikan teks lama yang meminta ujian sebelum proyek.
- Forum 8473 berisi Diskusi Umum, pencarian, kategori, daftar, tombol tambah dan navigasi utama. Diskusi Uji Pemahaman terpisah.
- Profil 8568 menampilkan menu sesuai frame. Tunda tujuan yang belum memiliki desain terverifikasi.

## Skenario uji alur

Jalankan saat perilaku terkait tersedia. Pada 1A periksa tampilan tiap kondisi secara terpisah.

| Kondisi | Hasil yang diharapkan |
|---|---|
| Pendaftar melewati tes | Beranda terbuka dan tes masih dapat diakses dari Profil. |
| Satu dari dua prasyarat belum selesai | Node gabungan tetap terkunci. |
| Jawaban belum dikirim dan pengguna membuka tautan diskusi materi | Jawaban lain tetap tersembunyi. |
| Kuis pertama bernilai 79 lalu 80 | Pembahasan tersembunyi pada percobaan pertama dan tersedia setelah lulus. |
| Materi 100%, proyek perlu revisi | Pengguna bisa memperbaiki proyek. Ujian dan sertifikat tetap terkunci. |
| Proyek disetujui, email belum diverifikasi | Pengguna diminta memverifikasi email sebelum ujian. |
| Waktu ujian habis saat aplikasi tertutup | Jawaban dikumpulkan otomatis. Membuka aplikasi kembali tidak mengulang timer. |
| Proyek pribadi ditambahkan ke CV | Proyek dapat ditampilkan tanpa penanda verifikasi Laku. |
