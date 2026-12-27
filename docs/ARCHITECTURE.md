# Laku — Arsitektur aplikasi Android

**Versi 1.0 · 27 Desember 2026**  
Lokasi `docs/ARCHITECTURE.md` · Flutter · Material 3 · Tema terang · Bahasa Indonesia

Keputusan teknis 4.5.1–4.5.8 telah disetujui. Kandidat teknologi backend masih sementara. Dokumen ini menjelaskan target arsitektur. Implementasi Flutter menunggu persetujuan terpisah setelah seluruh dokumentasi selesai.

## Panduan penggunaan

| Pertanyaan | Acuan |
|---|---|
| Apa yang masuk demo dan bagaimana produk menentukan kelulusan? | [PRD.md](PRD.md), khususnya UI-01–UI-05 dan aturan lintas fitur |
| Apa yang terjadi ketika pengguna memilih suatu aksi? | [USER_FLOW.md](USER_FLOW.md), UF-01–UF-08 |
| Frame mana yang tersedia dan bagaimana mengujinya? | [SCREEN_SPEC.md](SCREEN_SPEC.md), inventaris dan uji penerimaan |
| Bagaimana layar harus tampil dan beradaptasi? | [DESIGN_SYSTEM.md](DESIGN_SYSTEM.md), termasuk pengecualian L7 |
| Di mana kode ditempatkan, siapa yang mengelola data, dan apa yang diuji? | Dokumen ini, §1–§8 |

Gunakan ID keputusan saat meninjau perubahan. Jika ada konflik yang memengaruhi perilaku, catat ID terkait dan minta keputusan sebelum mengubah aturan. Angka frame hanya untuk penelusuran desain.

**Penerapan bertahap.** Ikuti [TODO.md](../TODO.md) dan [AGENTS.md](../AGENTS.md). Setiap fase memerlukan persetujuan Rei. Tabel berikut membatasi kapan aturan arsitektur di bawah mulai berlaku.

| Fase | Implementasi |
|---|---|
| 1A · M01–M09 | Material 3 terang, widget statis per fitur, nilai presentasi dari parameter, aset dan gallery debug. Terapkan A6. Tunda ViewModel, repository, state aplikasi, routing dan paket tambahan. Uji tampilan, aksesibilitas, kedua build dan perangkat. |
| 1B · M10–M13 | Aktifkan go_router, kontrol interaktif, validasi lokal dan gestur. Tambahkan Riverpod saat dibutuhkan. |
| 1C · M14–M18 | Terapkan kontrak repository, fixtures melalui fake repository, sesi dalam memori, aturan akses, penilaian simulasi dan IT-01–IT-08. |
| 2–4 | Lakukan uji konsep sebelum menetapkan kandidat backend. Integrasikan layanan dan persistensi sesuai izin berikutnya. |

## 1. Alur aplikasi

| ID | Keputusan |
|---|---|
| A1 | MVVM. View menampilkan state dan meneruskan aksi. ViewModel mengoordinasikan interaksi. Model merepresentasikan data. |
| A2 | Kelompokkan kode berdasarkan fitur agar perubahan satu alur dapat ditinjau secara lokal. |
| A3 | Akses data melalui kontrak repository. Widget tidak membaca fixtures atau respons HTTP secara langsung. |
| A4 | Tambahkan lapisan logika bersama jika aturan dipakai berulang atau cukup kompleks. Hindari satu kelas use case untuk setiap klik. |
| A5 | Pertahankan kontrak yang bisa dipakai implementasi lokal dan API. Phase 1 hanya memakai implementasi lokal. |
| A6 | Buat file saat digunakan. Layar statis dapat memakai widget sederhana tanpa ViewModel tersendiri. |

**Contoh pengiriman Uji Pemahaman.** View meneruskan teks ke ViewModel. ViewModel memeriksa batas karakter dari aktivitas, lalu meminta repository menyimpan jawaban. Setelah berhasil, perbarui sumber progres dan beri tahu pengamat Riverpod. View menampilkan konfirmasi dan router mengizinkan kuis jika semua syarat terpenuhi. Saat gagal, pertahankan draf dan akses sebelumnya. Aturan yang sama berlaku bila pengguna masuk lewat tautan langsung.

## 2. Struktur dan kepemilikan kode

**B1** - Pada 1A, `lib/main.dart` memulai aplikasi Material sederhana. Jalankan gallery terpisah melalui `lib/main_preview.dart` dan simpan registry di `lib/dev/preview/`. Entry point utama tidak mengimpor gallery. Pasang `ProviderScope` saat Riverpod digunakan. Empat direktori utama aplikasi berikut dibuat sesuai kebutuhan.

| Lokasi | Tanggung jawab |
|---|---|
| `lib/app/` | `app.dart`, konfigurasi router, penjaga akses dan kerangka navigasi adaptif |
| `lib/core/` | Tema, konstanta teknis, utilitas umum dan representasi error |
| `lib/shared/` | Widget, model, kontrak repository dan data yang benar-benar digunakan lintas fitur |
| `lib/features/` | Layar, interaksi dan akses data khusus tiap fitur |

**B2** — Pusatkan token di `core/theme/`. Gunakan ThemeData, ColorScheme, TextTheme dan ThemeExtension untuk warna khusus. Ikuti token jarak, radius, ukuran dan dua lapisan bayangan pada referensi yang menetapkannya. Ikuti F9 untuk lisensi, pendaftaran Figtree lokal 400/600/700 di pubspec dan cadangan font sistem. Verifikasi aset dan lisensi ikon. Simpan aset sesuai kebutuhan di `assets/fonts/`, `icons/`, `images/` dan `illustrations/` di bawah `assets/`.

**B3** — Sepuluh modul mencakup 30 layar dan dua panel autentikasi.

| Fitur | Frame | Cakupan |
|---|---:|---|
| `auth` | 4 | Masuk, daftar, dua panel pemulihan |
| `home` | 1 | Beranda V2 |
| `roadmap` | 5 | Explore, overview, peta, detail node, seluruh kompetensi selesai |
| `learning` | 3 | Dua kondisi materi dan penyelesaian kompetensi |
| `understanding` | 4 | Jawaban, konfirmasi, diskusi dan revisi |
| `quiz` | 6 | Pengantar hingga pembahasan |
| `exam` | 5 | Pengantar hingga hasil |
| `forum` | 1 | Forum umum |
| `project` | 2 | Terkunci dan tersedia |
| `profile` | 1 | Profil |
| **Total** | **32** | **Frame produk** |

| ID | Aturan |
|---|---|
| B4 | Di bawah `features/<fitur>/`, gunakan `views/`, `viewmodels/`, `models/`, `repositories/`, `data/` dan `widgets/` sesuai kebutuhan. Contoh penempatan hasil kuis di `features/quiz/views/quiz_result_screen.dart`. |
| B5 | Pertahankan widget khusus di fitur asal. Pindahkan komponen bersama dan kontrak progres lintas fitur ke `shared/`. |
| B6 | Pakai satu layar dinamis untuk masing-masing pasangan materi 60/80%, hasil kuis, hasil ujian dan kondisi proyek. Pisahkan aturan kuis dan ujian. |
| B7 | `app` menyatukan modul. Fitur boleh mengakses `shared` dan `core`. `shared` boleh mengakses `core`. Hindari impor internal fitur lain, terutama ViewModel. `core` bebas dari fitur. |
| B8 | Bahasa Inggris untuk kode, Indonesia untuk UI. Gunakan snake_case pada berkas dan folder, PascalCase pada kelas, lowerCamelCase pada variabel, fungsi dan konstanta. Gunakan akhiran Screen, ViewModel, Repository dan awalan Fake sesuai peran. |
| B9 | Tambahkan folder ketika ada implementasi. Tunda modul masa depan dan pemecahan file yang belum perlu. |
| B10 | Cerminkan struktur `lib/` di `test/` dengan akhiran `_test.dart`. Tempatkan uji alur lintas fitur di `integration_test/`. |

## 3. State dan siklus hidup

| ID | Keputusan |
|---|---|
| C1 | Riverpod mengelola state aplikasi. |
| C2 | Gunakan `flutter_riverpod`. |
| C3 | Deklarasikan provider secara manual selama Phase 1. |
| C4 | Gunakan setState atau controller untuk interaksi lokal seperti visibilitas sandi, gulir dan zoom. Lepaskan controller ketika pemiliknya ditutup. |
| C5 | Pisahkan state fitur seperti nomor soal dari state lintas fitur seperti pengguna, roadmap utama dan progres. |
| C6 | Gunakan Notifier untuk perubahan sinkron dan AsyncNotifier untuk operasi asinkron yang dikendalikan ViewModel. Provider biasa cukup untuk dependency dan nilai turunan. |
| C7 | Utamakan state terstruktur yang immutable. Terbitkan nilai baru ketika isi berubah. |
| C8 | Gunakan AsyncValue untuk memuat, berhasil dan gagal. Bedakan hasil kosong dari kegagalan. |
| C9 | Gunakan satu framework state management. Hindari menambahkan BLoC, GetX atau package Provider secara paralel. |
| C10 | Pisahkan umur state dari penyimpanan permanen. State yang bertahan saat pindah tab tetap dapat hilang saat proses berhenti. |

Repository progres harus bertahan selama sesi demo meskipun suatu ViewModel dilepas. Gunakan identitas pengguna dan aktivitas untuk membedakan percobaan. Saat berganti akun, pastikan data pengguna sebelumnya tidak muncul. Setelah perubahan berhasil, perbarui atau muat ulang provider terkait agar tab dan penjaga akses membaca progres yang sama.

## 4. Routing dan navigasi

| ID | Keputusan |
|---|---|
| D1 | GoRouter mengatur rute aplikasi. |
| D2 | Gunakan `go_router` tanpa generator. |
| D3 | StatefulShellRoute.indexedStack menyediakan lima cabang Beranda, Roadmap, Forum, Proyek dan Profil. |
| D4 | Muat cabang saat dibuka. Pertahankan riwayat dan posisi gulir masing-masing. Ketuk ulang tab aktif untuk kembali ke atas. Peta menggunakan kontrol fokus dan reset sendiri. |
| D5 | Pusatkan nama dan pola path di `app/routing/`. Ambil model berdasarkan ID. Tangani ID tidak ditemukan. |
| D6 | Router memeriksa sesi dan progres melalui Riverpod. Tunggu data siap sebelum memutuskan akses. Hindari redirect berulang. |
| D7 | Gunakan root navigator untuk halaman penuh tanpa navigasi utama. Autentikasi, overview, materi, Uji Pemahaman, kuis dan ujian menyembunyikan navigasi. Peta 3855 tetap di cabang Roadmap sesuai L7. |
| D8 | Gunakan PopScope untuk perilaku kembali khusus. Uji tombol dan gestur kembali Android. |
| D9 | Gunakan satu indeks cabang untuk NavigationBar di bawah 600 dp dan NavigationRail mulai 600 dp. Pertahankan tab saat lebar berubah. |
| D10 | ViewModel tidak menyimpan BuildContext. View atau router menavigasi berdasarkan hasil tindakan. |
| D11 | Gunakan dialog untuk konfirmasi dan bottom sheet untuk panel sementara. Rute detail node dapat menampilkan panel di atas peta. |
| D12 | Siapkan parameter yang dapat direkonstruksi. Tunda integrasi deep link eksternal. |
| D13 | Ikuti tabel path dan operasi di bawah. Pecah konfigurasi per kelompok saat bertambah besar. |

### Kontrak rute D13

| Tujuan | Pola dasar | Akhiran yang tersedia |
|---|---|---|
| Akun | `/login`, `/register` | Pemulihan sandi melalui panel |
| Tab | `/home`, `/roadmap`, `/forum`, `/project`, `/profile` | Foto pengguna membuka cabang Profil yang sama |
| Overview | `/roadmap/:roadmapId` | `/map`, `/node/:nodeId`, `/completed` |
| Belajar | `/learning/:nodeId` | `/material/:materialId`, `/completed` |
| Uji Pemahaman | `/understanding/:activityId` | `/submitted`, `/discussion`, `/revision` |
| Kuis | `/quiz/:quizId` | `/questions`, `/review`, `/result`, `/explanation` |
| Ujian | `/exam/:examId` | `/questions`, `/review`, `/result` |

Gunakan goBranch untuk tab, goNamed untuk tujuan utama, pushNamed untuk detail yang perlu kembali ke asal, pop untuk menutup layar dan replaceNamed saat mengganti layar aktif. Gunakan showDialog dan showModalBottomSheet untuk interaksi sementara. Logout membersihkan akses ke halaman privat.

### Pemeriksaan akses dan kembali

- UF-01–02. Gunakan sesi simulasi. Tutup panel sebelum detail. Dari detail kembali ke asal, dari tab utama lain ke Beranda, lalu ikuti perilaku sistem Android. Pertahankan akses navigasi di Explore 3849.
- UF-03–04. Node terkunci tetap menampilkan prasyarat. Cegah akses langsung ke materi dan evaluasi yang terkunci. Terapkan pemeriksaan yang sama pada tombol mulai, lanjut, ulangi dan rute langsung. Diskusi Uji Pemahaman memerlukan jawaban sendiri. Forum umum tidak memiliki syarat tersebut.
- UF-04. Saat keluar dari kuis, minta konfirmasi. Jika disetujui, simpan jawaban sementara di sesi demo. Jika dibatalkan, tetap di soal.
- UF-05–06. Tab Proyek selalu dapat dibuka. Pilih 8522 atau 8814 berdasarkan progres. Untuk ujian, periksa kompetensi, persetujuan proyek dan verifikasi email. Gunakan skenario yang memenuhi syarat bila transisi belum didesain. Konfirmasi keluar dari 6677 menuju 3855 tanpa menetapkan hasil. Timer tetap berjalan. Jangan menyediakan rute pembahasan ujian.

## 5. Model, fixtures dan repository

| ID | Keputusan |
|---|---|
| E1 | Gunakan kelas Dart manual tanpa generator. |
| E2 | Gunakan field final, koleksi terlindungi dari mutasi dan copyWith saat dibutuhkan. |
| E3 | Pisahkan konten, keikutsertaan pengguna dan aktivitas. Contoh pasangan ialah Competency dengan CompetencyProgress, serta Quiz dengan QuizAttempt. |
| E4 | Gunakan ID String stabil dan konsisten antarfitur. Bedakan ID konten, pengguna dan percobaan. |
| E5 | Letakkan Dart fixtures di `features/<fitur>/data/` atau `shared/data/` untuk data lintas fitur. Gunakan konten Indonesia sesuai desain. |
| E6 | Widget menerima state. Hindari data contoh dan kredensial asli di widget. |
| E7 | Jaringan dengan materi Alamat IP menjadi jalur demo utama. Troubleshooting, Keamanan Siber, IoT dan Robotika mengisi katalog awal. |
| E8 | Sediakan kondisi awal terkontrol untuk pengguna baru, belajar aktif, kuis gagal/lulus, kompetensi lengkap, layak ujian dan roadmap lulus. Pilih lewat konfigurasi pengembangan atau tes. |
| E9 | Gunakan kontrak seperti RoadmapRepository dan implementasi FakeRoadmapRepository. Pisahkan fixtures awal dari perubahan selama sesi. |
| E10 | Gunakan Future untuk operasi calon API. Aktifkan simulasi latensi dan kegagalan hanya untuk skenario yang memerlukannya. |
| E11 | Setiap kelompok data memiliki satu sumber acuan. Hitung nilai turunan secara terpusat agar layar dan router konsisten. |
| E12 | Perubahan Phase 1 ada di memori. Keluar dari layar tidak menghapus percobaan yang perlu dilanjutkan. Penghentian proses dapat menghapusnya. |
| E13 | Pilihan penyimpanan permanen menunggu kebutuhan integrasi. Pemulihan sesi, draf dan timer lintas proses tetap target produk. |
| E14 | Tunda DTO, serialisasi JSON dan implementasi API repository hingga integrasi. |

### Aturan konsistensi E11

| Data yang menjadi acuan | Hasil yang dihitung atau divalidasi |
|---|---|
| Keikutsertaan per pengguna dan roadmap | Beberapa roadmap dapat diikuti dengan satu prioritas. |
| Prasyarat dan ID kompetensi selesai | Node awal tersedia. Semua prasyarat wajib selesai untuk membuka node lain. Penyelesaian berulang tidak menambah hitungan. |
| Materi selesai dan aktivitas wajib per node | Persentase membaca mengatur tampilan. Setelah semua materi selesai, jalankan Uji Pemahaman lalu kuis jika tersedia. Tanpa evaluasi, materi terakhir menuntaskan node. |
| Jawaban tersimpan dan revisi terpisah | Minimum bawaan 50 karakter dapat dikonfigurasi. Jawaban valid menyelesaikan aktivitas tanpa nilai. Revisi mempertahankan jawaban asli. |
| Riwayat kuis | Lulus mulai 80, ulang tanpa batas. Pertahankan nilai tertinggi dan akses pembahasan setelah lulus. |
| Kompetensi selesai dalam satu roadmap | Progres = jumlah kompetensi unik selesai ÷ total kompetensi × 100%. Jangan menghitung proyek, ujian atau sertifikat sebagai node. |
| Status proyek, email dan percobaan ujian | Progres 100% saja belum menerbitkan sertifikat. Ujian acak per percobaan, lulus mulai 80, tanpa pembahasan. |

**Contoh lintas fitur.** Pada kondisi 5 dari 10 kompetensi selesai, selesaikan node keenam melalui kuis. Beranda dan Roadmap harus menunjukkan 60%. Proyek tetap terkunci. Ulangi kuis pada node tersebut dan pastikan jumlah tetap enam.

## 6. Dependency injection dan paket

| ID | Keputusan |
|---|---|
| DEP1 | Sediakan repository melalui provider Riverpod. ViewModel meminta kontrak. Ganti implementasi di konfigurasi provider atau lewat override pada pengujian. |
| DEP2 | Hindari framework DI tambahan seperti GetIt. |
| DEP3 | Dua paket eksternal utama ialah `flutter_riverpod` dan `go_router`. |
| DEP4 | Tambahkan paket bertahap. SVG, format tanggal, Markdown, video dan tautan eksternal masih perlu evaluasi sesuai kebutuhan. |
| DEP5 | Prioritaskan Flutter SDK bila memadai. Gunakan flutter_test dan integration_test dari SDK. |
| DEP6 | Peta awal memakai InteractiveViewer, TransformationController, Stack, Positioned, CustomPainter dan interaksi node bawaan Flutter. |
| DEP7 | Pisahkan koordinat dan jalur garis dari data kompetensi serta prasyarat. Satu viewport menangani geser, zoom, reset dan fokus. Garis penuh untuk urutan, putus-putus untuk prasyarat. |
| DEP8 | Pilih versi stabil setelah memeriksa SDK aktual. Acuan handover Windows ialah Flutter 3.47.7, Dart 3.13.5 dan NDK 28.2.13676358. Belum ada versi paket yang dikunci dalam dokumen ini. |
| DEP9 | Sertakan pubspec.lock dalam Git aplikasi. Periksa perubahan lockfile. |
| DEP10 | Minta persetujuan sebelum upgrade mayor. Diagnosis konflik sebelum mengubah versi. |
| DEP11 | Minta persetujuan untuk paket di luar kesepakatan maupun dependency_overrides. Jelaskan manfaat dan konsekuensi platform. |
| DEP12 | Periksa sumber resmi, keamanan, dukungan Android, kompatibilitas SDK, lisensi, pemeliharaan, izin dan dampak build. |
| DEP13 | Setelah perubahan jalankan flutter pub get dan pemeriksaan §8. Verifikasi build bila integrasi platform berubah. |
| DEP14 | Tunda paket backend, persistence dan generator. |

## 7. Integrasi backend mendatang

### Prinsip yang disetujui

| ID | Keputusan |
|---|---|
| BE1 | Flutter tetap menjadi client terpisah dari backend. |
| BE2 | Gunakan REST API untuk layanan aplikasi mandiri. |
| BE3 | Mulai versioning saat integrasi, misalnya `/api/v1/roadmaps`. Path aplikasi §4 dan endpoint API memiliki fungsi berbeda. |
| BE4 | Migrasikan repository per fitur. Pertahankan pemetaan identitas dan sumber progres yang konsisten ketika sumber data bercampur. |
| BE5 | Server menjadi acuan resmi progres, penilaian, kelulusan dan penerbitan sertifikat. |
| BE6 | Server memeriksa identitas, izin, prasyarat dan batas waktu ujian. Flutter menampilkan hitung mundur. Setelah dibuka kembali, pulihkan percobaan yang sama atau kumpulkan otomatis jika waktu habis. |
| BE7 | Petakan DTO layanan ke model aplikasi melalui implementasi repository saat diperlukan. Jaga detail transport di luar ViewModel. |
| BE8 | Pisahkan konfigurasi lingkungan. Rahasia layanan hanya di server. Simpan token sensitif dengan penyimpanan aman ketika integrasi dimulai. |
| BE9 | Gabungkan modul bisnis dalam satu aplikasi backend modular. Layanan autentikasi terpisah menangani identitas dan sesi. Backend aplikasi tetap memeriksa izin setiap operasi. |
| BE10 | Pisahkan repo Flutter dan backend mandiri. Koordinasikan perubahan melalui kontrak API. |
| BE11 | Tunda pembuatan layanan, repo backend dan integrasi sampai fase tersebut disetujui. |

### Kandidat sementara dan syarat evaluasi

| ID | Komponen | Kandidat atau status |
|---|---|---|
| BE12 | Backend aplikasi | [Laravel for Rust](https://github.com/laravel/rust) |
| BE13 | Database | PostgreSQL |
| BE14 | Identitas dan sesi | [Better Auth](https://www.better-auth.com/) dalam runtime JavaScript/TypeScript terpisah |
| BE15 | Dashboard admin | Belum dipilih. Platform masih menunggu keputusan tim. |
| BE16 | Push notification | Firebase Cloud Messaging |
| BE17 | Dokumentasi kontrak | OpenAPI |

**Sebelum keputusan final**, lakukan uji konsep di Windows. Ukur waktu kompilasi awal dan ulang serta RAM saat build dan ketika kedua layanan berjalan. Verifikasi koneksi PostgreSQL, registrasi, login Flutter, pemeriksaan identitas oleh API Rust, penolakan sesi tidak valid, logout dan Google Sign-In. Catat cara pertukaran serta validasi sesi yang terbukti berfungsi. Efisiensi dan kompatibilitas belum teruji. Sanctum dan Filament tidak masuk usulan aktif.

## 8. Penanganan kegagalan dan pengujian

### Respons aplikasi

| ID | Aturan |
|---|---|
| QA1 | Bedakan validasi, sesi, izin, jaringan, data tidak ditemukan, server dan kegagalan tak terduga. Pilih tindakan pemulihan sesuai penyebab. |
| QA2 | Gunakan AsyncValue untuk operasi asinkron. Jangan menampilkan hasil lama sebagai keberhasilan baru. |
| QA3 | Sediakan kondisi memuat, berhasil, kosong dan gagal sesuai kebutuhan. Kategori Forum kosong dapat dipulihkan dengan memilih Semua. |
| QA4 | Gunakan widget bersama di `shared/widgets/feedback/` untuk pola berulang, pesan dekat kolom untuk validasi, SnackBar untuk pemberitahuan sementara dan dialog untuk konfirmasi. |
| QA5 | Berikan pesan Indonesia yang dapat ditindaklanjuti, misalnya “Roadmap belum bisa dimuat. Coba lagi.” Tampilkan minimum karakter aktual di formulir. |
| QA6 | Pertahankan input yang aman saat gagal, cegah kirim ganda, jangan tampilkan stack trace dan jangan catat sandi, token atau data sensitif dalam log. |

Sesi kedaluwarsa mengarah ke Masuk dengan pemberitahuan. Jika prasyarat belum terpenuhi, jelaskan apa yang harus diselesaikan. Untuk ID yang tidak ditemukan, berikan jalan kembali. Saat layanan gagal, sediakan coba lagi jika aman. Pada demo, simulasikan kegagalan melalui fake repository.

### Cakupan uji ketika fitur tersedia

| ID | Pengujian dan bukti |
|---|---|
| QA7 | Unit untuk aturan §5. Uji 49/50 karakter pada minimum bawaan, nilai 79/80, latihan 90 lalu 70, semua prasyarat versus satu yang belum selesai, proyek belum disetujui dan email belum terverifikasi. |
| QA8 | Widget untuk validasi akun, tab, node terkunci, label dinamis 5267, tombol nonaktif 5265, pilihan soal, akses pembahasan dan status proyek. |
| QA9 | Integration test bertahap mengikuti IT-01–IT-08. Tandai bagian yang belum tersedia. |
| QA10 | Ganti provider dengan fake repository terisolasi per tes. Mulai dari fixtures yang diketahui dan uji juga kegagalan simpan. |
| QA11 | Cocokkan tampilan dengan frame FigCraft, catat ID dan deviasi. Periksa token, ikon, radius, bayangan, urutan konten dan posisi aksi. |
| QA12 | Periksa lebar 320, 360, 390, 412, 600 dan 840 dp sesuai risiko. Gunakan 390 × 844 sebagai referensi. Uji batas 600 dp, skala teks besar, keyboard, inset sistem, kontras, informasi selain warna dan target sentuh minimal 48 × 48 dp. |
| QA13 | Utamakan POCO M7 Pro untuk uji manual. Untuk demo, periksa juga sedikitnya satu lebar lain sesuai UI-05. Mulai 1B, uji gestur peta serta kembali Android. |
| QA14 | Tunda golden test otomatis sampai tampilan stabil. Tetap lakukan pemeriksaan visual manual. |

| ID | Skenario | Hasil minimum |
|---|---|---|
| IT-01 | Login simulasi → Beranda | Form tidak valid ditolak. Akun contoh membuka 7974. |
| IT-02 | Beranda → Explore → Peta | Roadmap aktif pada 3855. Node terkunci menjelaskan prasyarat tanpa membuka materi. |
| IT-03 | Materi → Uji Pemahaman → Kuis | 3864 → 6289 → 6430. Masuk dari 5878 sebelum menjawab kembali ke 6289. Setelah menjawab, diskusi dan revisi opsional. |
| IT-04 | Gagal → ulangi → lulus | 79 pada percobaan awal menuju 6118 tanpa 6174. Nilai 80 menuju 6072 dengan akses pembahasan. |
| IT-05 | Selesaikan kompetensi | 6553 menambah progres sekali. Beranda, peta dan status akses selaras. |
| IT-06 | Semua kompetensi selesai → Proyek | 8522 sebelum lengkap, 7560 menuju 8814 setelah lengkap. Tidak ada sertifikat otomatis pada tahap ini. |
| IT-07 | Ujian simulasi | Mulai dari kondisi yang layak. Keluar dari 6677 ke 3855 tanpa hasil. Uji hasil lulus dan gagal tanpa pembahasan. Pemulihan setelah proses berhenti ditunda. |
| IT-08 | Lima tab dan kembali | Periksa riwayat, gulir, ketuk ulang, panel, kembali ke Beranda dan pemulihan kategori Forum kosong. |

### Verifikasi perubahan

**QA15** — Setelah izin implementasi, jalankan pemeriksaan dari root proyek sesuai lingkup perubahan. Pada M01 dan M09 periksa kedua entry point. Simpan hasil build utama sebelum menjalankan `flutter build apk --debug -t lib/main_preview.dart` agar keluaran tidak tertimpa. Gunakan APK preview untuk demo internal.

| Kapan | Pemeriksaan |
|---|---|
| Dependency berubah | `flutter pub get` dan tinjau pubspec.lock |
| Kode Dart berubah | Jalankan `dart format` pada file terkait saja, lalu `flutter analyze` dan `flutter test` |
| Integrasi tersedia | `flutter test integration_test` pada target yang sesuai atau pilih berkas skenario terkait |
| Perubahan besar, platform atau milestone | `flutter build apk --debug` |
| Perubahan UI | Uji manual dan bandingkan dengan referensi sesuai QA11–QA13 |

Targetnya tidak ada masalah analyzer baru, tes terkait lulus, build berhasil saat diwajibkan, serta tidak ada crash atau overflow dalam skenario yang diperiksa. Bedakan masalah lama dari regresi.

**QA16** — OpenCode melaporkan dalam bahasa Indonesia. Sertakan ringkasan, berkas dan tujuan perubahan, hasil format/analyzer/tes/build, perangkat atau viewport, ID frame dan deviasi, keterbatasan serta status selesai, sebagian atau terblokir.

**QA17** — Untuk tiap pemeriksaan, tulis lulus, gagal atau belum dijalankan beserta alasan. Pisahkan hasil simulasi dari verifikasi perangkat dan layanan nyata. Build yang berhasil tidak membuktikan kesesuaian visual atau kelulusan alur pengguna.
