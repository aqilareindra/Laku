# Laku — Sistem desain Android

**Versi 1.0 · 27 Desember 2026**  
Lokasi `docs/DESIGN_SYSTEM.md` · Flutter Material 3 · Bahasa Indonesia · Potret · Tema terang

> **Phase 1A** — Reproduksi visual 32 frame dengan data statis dan gallery debug. Terapkan aturan tampilan F/J/K/L, termasuk L1 dan L7. Tunda navigasi produk, gestur peta dan validasi hingga 1B. Progres, aturan akses, timer dan hasil dinamis masuk 1C. Lihat [TODO.md](../TODO.md) untuk tugas dan persetujuan.

## Panduan baca

Mulai dari ID layar di [SCREEN_SPEC.md](SCREEN_SPEC.md). Baca aturan UF terkait di [USER_FLOW.md](USER_FLOW.md) dan cek batas demo UI-01–UI-05 di [PRD.md](PRD.md). Pilih bagian di bawah sesuai tugas. Cari ID keputusan atau ID komponen untuk langsung menuju detailnya.

| Tugas | Bagian yang dibaca | Referensi FigCraft |
|---|---|---|
| Menyiapkan tema dan font | [Warna](#warna), [Tipografi](#tipografi) | 4, 11, 3476 |
| Menentukan jarak dan bentuk | [Ukuran dan bentuk](#ukuran-dan-bentuk), [Bayangan](#bayangan) | 18, 25 |
| Memilih widget dan ikon | [Komponen](#komponen), [Katalog](#katalog) | 8803 |
| Menyusun halaman | [Tata letak](#tata-letak), [Pola layar](#pola-layar) | 88 dan frame tujuan |
| Meninjau hasil | [Validasi](#validasi), [Batas bukti](#batas-bukti) | 2, kartu 3535 |

**Sumber.** Empat laporan audit OpenCode 4.4.1–4.4.4 melalui FigCraft MCP, dokumen `tes Laku design system.figcraft`, halaman `Laku / Android • Material 3` (1), section Design System (8802) dan Component Library (8803). ID menunjuk objek desain. Jangan gunakan ID sebagai nama rute.

**Cara membaca bukti.** Tabel sumber mencatat hasil inspeksi yang dilaporkan. Baris ber-ID F/J/K/L menetapkan keputusan implementasi, termasuk penyesuaian terhadap prototipe. Contoh dan kandidat widget menjelaskan pilihan teknis yang masih dapat berubah. Skenario uji belum dijalankan. Bila desain lama bertentangan dengan aturan bisnis, ikuti alur yang disetujui dan catat perbedaannya.

## Warna

### Pemetaan Flutter

Aktifkan Material 3 dan tema terang pada `ThemeData`. Gunakan tabel Theme sebagai acuan nilai akhir. Contohnya, `primaryContainer` terang memakai `#A1F3CD` meskipun Green/90 berbeda. Jangan mengganti keseluruhan palet dengan hasil generator warna otomatis.

| ID | Keputusan |
|---|---|
| F1 | Untuk Light, isi `onError` dengan `#FFFFFF`, `onErrorContainer` dengan `#B3261E` dan `inversePrimary` dengan `#A1F3CD`. Ketiganya tambahan Flutter. Kontras terhadap error, errorSoft dan inverse masing-masing 6,54:1, 5,42:1 dan 9,83:1. |
| F2 | Gunakan `ThemeExtension` untuk accent/onAccent dan pasangan success, warning, info, review beserta versi Soft. Petakan error dan errorSoft ke error dan errorContainer. |
| F3 | Petakan primary, secondary, tertiary dan pasangan on/container ke peran senama. Gunakan background untuk `scaffoldBackgroundColor`, surface untuk `surface`, ink untuk `onSurface`, muted untuk `onSurfaceVariant`. Petakan surfaceLow/High/Highest ke surfaceContainerLow/High/Highest, outline/line ke outline/outlineVariant, inverse/onInverse ke inverseSurface/onInverseSurface. Periksa nilai bawaan slot lain saat digunakan. |
| F8 | Widget mengambil warna berdasarkan peran dari tema. Pertahankan nama peran meski nilai HEX sama. Hindari HEX langsung di layar. Gunakan focus dan disabled pada tema atau state komponen sesuai kebutuhan. |
| F10 | Dokumentasikan semua variabel di sini, termasuk 18 yang belum tampil di papan. Gunakan nilai variabel ketika label HEX manual berbeda. Tidak perlu mengubah papan FigCraft. |

### Sumber Theme

Frame 4, mode 296 dan 359. Seluruh warna opak kecuali transparent. Panah menunjukkan alias, tanda — menunjukkan nilai langsung. Dark disimpan sebagai referensi pengembangan berikutnya.

| ID | Token | Light | Dark | Alias Light · Dark |
| --- | --- | --- | --- | --- |
| 1 | primary | #006B4D | #77DBAF | → Green/40 · → Green/80 |
| 2 | onPrimary | #FFFFFF | #003827 | — · → Green/20 |
| 3 | primaryContainer | #A1F3CD | #00513B | — · — |
| 4 | onPrimaryContainer | #003826 | #B0FBD7 | — · — |
| 5 | secondary | #415F68 | #AACBD5 | → Slate/40 · → Slate/80 |
| 6 | onSecondary | #FFFFFF | #12343C | — · → Slate/20 |
| 7 | secondaryContainer | #D1E9EF | #294952 | — · → Slate/30 |
| 8 | onSecondaryContainer | #173840 | #D1E9EF | — · — |
| 9 | tertiary | #585D90 | #C0C4FF | → Iris/40 · → Iris/80 |
| 10 | onTertiary | #FFFFFF | #282D5C | — · → Iris/20 |
| 11 | tertiaryContainer | #E1E3FF | #404573 | → Iris/90 · → Iris/30 |
| 12 | onTertiaryContainer | #323863 | #E6E6FF | — · — |
| 13 | accent | #FFC65A | #FFC65A | → Gold/80 · → Gold/80 |
| 14 | onAccent | #1F351F | #1F351F | — · — |
| 15 | background | #F6FBF7 | #101512 | → Neutral/99 · — |
| 16 | surface | #FFFFFF | #161D19 | — · — |
| 17 | surfaceLow | #EFF5F1 | #1B241F | → Neutral/95 · — |
| 18 | surfaceHigh | #E3EBE6 | #26312C | — · — |
| 19 | surfaceHighest | #D9E4DD | #323E37 | — · — |
| 20 | ink | #17211C | #DFE9E1 | → Neutral/10 · → Neutral/90 |
| 21 | muted | #475B52 | #B9CBC0 | — · — |
| 22 | outline | #6B7E74 | #8D9F94 | — · — |
| 23 | line | #CBDAD1 | #45544C | — · — |
| 24 | inverse | #21372E | #DFE9E1 | — · → Neutral/90 |
| 25 | onInverse | #F6FBF7 | #17211C | → Neutral/99 · → Neutral/10 |
| 26 | success | #246B3F | #8BDB9D | — · — |
| 27 | successSoft | #D0F5D8 | #143E24 | — · — |
| 28 | warning | #815100 | #FFC46C | → Gold/40 · — |
| 29 | warningSoft | #FFF0CD | #422B02 | — · → Gold/20 |
| 30 | error | #B3261E | #FFB4AB | → Red/40 · → Red/80 |
| 31 | errorSoft | #FFE4E0 | #541F1A | — · — |
| 32 | info | #155799 | #9BCAFF | — · — |
| 33 | infoSoft | #E0EFFF | #113656 | — · — |
| 34 | review | #704395 | #DDB9FF | — · — |
| 35 | reviewSoft | #F2E6FF | #402456 | — · — |
| 36 | focus | #005BAD | #B5D6FF | — · — |
| 37 | disabled | #596960 | #A1B4AA | — · — |
| 38 | transparent | #000000 · α 0% | #000000 · α 0% | — · — |

Pasangan status memakai teks dan ikon di atas warna Soft yang sesuai. Contohnya, gunakan review di atas reviewSoft untuk Menunggu pemeriksaan. Gunakan line untuk pemisah dekoratif. Pada surface terang, outline hanya mencapai sekitar 4,32:1 sehingga tidak cocok untuk teks biasa.

## Tipografi

**Sumber** — Frame 11, contoh 528–612. Nama slot mengikuti `TextTheme`. Semua memakai Figtree. Ukuran, tinggi baris dan spasi huruf mengikuti angka sumber. Warna dipilih menurut latar dan peran teks.

| Style | Slot Flutter | Ukuran / baris | Bobot | Spasi huruf |
| --- | --- | --- | --- | --- |
| S:1 | displayLarge | 57 / 64 | 700 | -1 px |
| S:2 | displayMedium | 45 / 52 | 700 | -0.8 px |
| S:3 | displaySmall | 36 / 44 | 700 | -0.5 px |
| S:4 | headlineLarge | 32 / 40 | 700 | -0.4 px |
| S:5 | headlineMedium | 28 / 36 | 700 | -0.3 px |
| S:6 | headlineSmall | 24 / 32 | 700 | -0.2 px |
| S:7 | titleLarge | 22 / 28 | 700 | 0 px |
| S:8 | titleMedium | 16 / 24 | 600 | 0.15 px |
| S:9 | titleSmall | 14 / 20 | 600 | 0.1 px |
| S:10 | bodyLarge | 16 / 24 | 400 | 0.3 px |
| S:11 | bodyMedium | 14 / 20 | 400 | 0.2 px |
| S:12 | bodySmall | 12 / 16 | 400 | 0.3 px |
| S:13 | labelLarge | 14 / 20 | 600 | 0.1 px |
| S:14 | labelMedium | 12 / 16 | 600 | 0.5 px |
| S:15 | labelSmall | 11 / 16 | 600 | 0.5 px |

- **F4** — Pertahankan titleSmall untuk judul dan labelLarge untuk label tombol. Keduanya dapat berkembang terpisah meski nilainya identik.
- **F5** — Shared style mencatat px dan papan menulis sp untuk ukuran serta tinggi. Gunakan angka pada skala dasar sebagai logical pixels Flutter. Hitung `height = tinggi baris / ukuran font`. Contoh bodyLarge memakai 16, tinggi 1,5 dan spasi huruf 0,3. Ikuti skala teks sistem tanpa menggandakan faktor skala.
- **F9** — Bundel Figtree 400, 600 dan 700 secara lokal setelah memeriksa berkas dan lisensi. Gunakan font sistem sebagai cadangan. Wordmark sampul S:22 (3478) memakai 160/176, bobot 800 dan spasi −3. Bobot ini opsional dan terpisah dari 15 gaya UI.

## Ukuran dan bentuk

**Sumber** — 41 variabel Laku • Scale, mode 1. Angka variabel tidak bersatuan. Panduan 18 dan 25 memberi konteks dp. Gunakan logical pixels Flutter untuk geometri. Pola kelipatan empat pada spacing merupakan hasil pengamatan.

| Kelompok | Awalan | Nilai tersedia |
| --- | --- | --- |
| Spacing | space/ | 0, 4, 8, 12, 16, 20, 24, 32, 40, 48, 64, 80, 96 |
| Radius | radius/ | 0, 4, 8, 12, 16, 20, 24, 28, 32, 999 |
| Icon | icon/ | 16, 20, 24, 32, 40, 48 |
| Touch | touch/ | 48, 56 |
| Border | border/ | 1, 2, 3, 4 |
| Elevation | elevation/ | 0, 1, 3, 6, 8, 12 |

Gunakan 4 untuk detail kecil, 8 untuk elemen terkait, 12 untuk jarak internal, 16 untuk margin compact, 24 antarkelompok dan 32 antarbagian. Pilih token sesuai peran. Ukuran ikon 24 dan radius 24 memiliki tujuan berbeda.

- **J1** — Fokus input, checkbox, filter chip dan tujuan navigasi memakai garis 2 dp. Tombol, tombol ikon dan Learning Card memakai 3 dp. Pertahankan ukuran luar saat fokus berpindah.
- **J2** — Status chip bersifat informasional. Jika diberi aksi, pertahankan tinggi visual 40 dp dan perluas area sentuh hingga minimal 48 × 48 dp tanpa bertumpang tindih.
- **J3** — Gunakan space/20 sebagai token resmi untuk padding Learning Card.
- **J5** — radius/32 dan border/4 tersedia tanpa kewajiban pemakaian. Audit belum menemukan contoh state yang memerlukannya.

### Ukuran sampel

Sesuaikan lebar terhadap ruang dan tinggi terhadap konten. Ukuran pada tabel menggambarkan sampel. Radius 999 menyatakan bentuk kapsul atau lingkaran sesuai proporsi.

| Komponen dan ID | Ukuran visual | Jarak dan bentuk | Efek pada sampel |
| --- | --- | --- | --- |
| Filled button 763–771 | 184 × 48, fixed | padding H 16, gap 8, pill 999 | Tidak ada di sampel |
| Input 859–902 | outer 352 × 88, field 352 × 64 | padding 8/16, radius 12 | Tidak ada |
| Icon button 819–833 | 48 × 48, icon 24 × 24 | circular, radius 999 | Tidak ada |
| Checkbox 1108–1122 | 48 × 48, box 20 × 20 | box radius 4 | Tidak ada |
| Filter chip 1219–1233 | 152 × 48 | radius 12, focused 2 dp, selected 1 dp | Tidak ada |
| Status chip 1239–1269 | 204 × 40 | radius 8, status/icon + label | Tidak ada |
| Bottom navigation 1462–1487 | 390 × 80, 5 destination × 78 × 80 | selected indicator 64 × 32, radius 16, gap 4 | Tidak ada |
| Learning card 1822–1842 | 358 × 144 | padding 20, gap 12, radius 20, stroke 1/default, 3/focused | Tidak ada |
| Alert dialog 1735–1742 | 358 × 240, buttons 48 high | padding 24, gap 16, radius 28, action gap 8 | S:19, elevation level 3/6 dp |
| Bottom sheet 1745–1762 | 390 × 264, list items 358 × 72 | padding [12,16,16,16] (T,R,B,L), top radius 28 | Tidak ada pada node |

## Bayangan

**J4** — Reproduksi kedua lapisan `BoxShadow` untuk style eksplisit. Matikan bayangan bawaan pada permukaan yang sama. Cocokkan secara visual karena mesin render dapat menghasilkan tepi blur berbeda. **F7** — Untuk shadow, scrim dan overlay tanpa definisi, gunakan bawaan Material 3 sementara. Transparent 0% tidak memberi efek redup.

**Sumber** — Frame 25. Level 0 tanpa bayangan. Semua lapisan hitam dengan spread 0 dan offset X 0. Warna sumber memakai format RRGGBBAA, yaitu #0000001F dan #00000014. Pada Flutter dengan format AARRGGBB, gunakan 0x1F000000 untuk lapisan pertama dan 0x14000000 untuk kedua. Jangan menukar indeks style dan nilai dp.

| Style | Level | Token dp | Y / blur pertama | Y / blur kedua |
| --- | --- | --- | --- | --- |
| S:17 | 1 | elevation/1 | 1 / 2 | 2 / 4 |
| S:18 | 2 | elevation/3 | 2 / 4 | 2 / 4 |
| S:19 | 3 | elevation/6 | 4 / 7 | 2 / 4 |
| S:20 | 4 | elevation/8 | 6 / 9 | 2 / 4 |
| S:21 | 5 | elevation/12 | 8 / 13 | 2 / 4 |

FAB 838/841/844 dan dialog 1735 memakai S:19, yaitu level 3 atau 6 dp. Learning Card 1822 memakai garis 1 dp. Bottom sheet 1745 memakai surfaceHigh dan radius atas 28. Keduanya tidak menunjukkan efek bayangan pada sampel.

## Komponen

### Pemilihan widget

| ID | Keputusan dan penerapan |
|---|---|
| K1 | Periksa widget yang ada terlebih dahulu. Pilih kontrol Material 3 bertema untuk checkbox, radio, switch dan slider. Bungkus kontrol untuk pola berulang seperti tombol dengan loading, input dan navigasi. Susun komposit untuk kartu, skeleton serta kondisi kosong/gagal. Pisahkan komponen khusus fitur seperti peta, konektor dan pilihan kuis. Buat hanya saat layar memerlukannya. |
| K2 | Pisahkan status bisnis, pilihan pengguna, validasi dan interaksi. Node Locked tetap membuka informasi prasyarat. Blokir materi dan evaluasi sampai semua prasyarat selesai. Status pemeriksaan hanya berlaku pada aktivitas yang membutuhkan pemeriksaan. |
| K3 | Beri parameter untuk teks, ikon, nilai, visibilitas dan aksi yang berubah. Misalnya kondisi gagal menerima pesan serta aksi coba lagi. Pertahankan lima tujuan navigasi. Opsi konfigurasi Flutter dapat lebih luas dari properti master. |
| K4 | Pada 1A ikuti angka contoh pada frame. Pada 1C tampilkan progres aktual dari jumlah kompetensi selesai dibagi total kompetensi × 100%. Contoh 3 dari 10 menghasilkan 30%. Gunakan data lokal dalam demo. Pisahkan status proyek, ujian dan sertifikat. Angka 0/25/50/75/100 pada master hanya sampel. |
| K5 | Periksa sumber dan lisensi sebelum mengekspor atau memakai ikon asli. Jika aset tidak tersedia, gunakan Material Icons yang sesuai dan catat selisih visual. Tunda pilihan paket ikon. Sampel bookmark 820 mengacu ke master 140 dengan Glyph VECTOR 141, ukuran 24, warna primary. Asal seluruh katalog belum diketahui. |
| K6 | Gunakan sembilan template sebagai acuan struktur bersama. Pilih komposisi sesuai kebutuhan layar. Tidak wajib membuat sembilan kelas. |
| K7 | Batasi demo pada 30 frame layar dan dua panel pemulihan sandi. XP dan streak yang terlihat memakai data contoh. Keberadaan Drawer, Achievement atau Notification di pustaka tidak menambah fitur baru. |

### Interaksi dan umpan balik

**F6** — Ikuti state yang tersedia. Pertahankan warna disabled opak dan lebar fokus J1. Hover belum diprioritaskan. Periksa warna akhir termasuk overlay bawaan Material agar efek pressed tidak berlapis.

| Sumber | Aturan visual dan isi |
|---|---|
| Filled 763–771 | Default primary/onPrimary, pressed onPrimaryContainer/onPrimary, focused garis focus 3, disabled surfaceHigh/disabled, loading indikator dan label onPrimary. Gunakan labelLarge. |
| Input 903 | Outline 1 saat awal, focus 2 saat aktif, error atau success 2 dengan pesan bodySmall senada. Disabled memakai surfaceHigh dan line 1. |
| Status 1274 | Completed dan Approved memakai success, In Progress memakai info, Under Review memakai review, Revision Required memakai warning. Pasangkan dengan latar Soft. Available memakai onPrimaryContainer di atas primaryContainer. Locked memakai muted di atas surfaceHigh. Sertakan ikon dan label Indonesia. |
| Destination 1431 | Selected memakai indikator primaryContainer dan label onPrimaryContainer. Unselected memakai label muted. Ikon keduanya primary. Pressed memakai surfaceHigh, disabled memakai disabled, fokus memakai garis focus. |
| Dialog 1735 dan sheet 1745 | Dialog memakai surfaceLow, tombol Text dan Filled. Sheet menggunakan daftar List item. Hormati J4 dan L5. |
| Empty 1777 dan Error 1787 | Susun simbol, judul, isi dan tombol Filled. Tampilkan pemulihan sesuai konteks tanpa mengarahkan ke layar yang belum tersedia. |

### Varian sumber

Matriks berikut merangkum opsi pada master. State yang tidak tercatat belum terverifikasi. Ikuti semantik aksesibilitas bawaan saat mengadaptasi kontrol.

| Keluarga | Varian FigCraft | Properti yang terlihat |
| --- | --- | --- |
| Button 774, 788, 802, 816 | State=Default, Pressed, Focused, Disabled, Loading | Label text |
| Icon button 835, FAB 854 | 5 state button yang sama | Icon instance swap |
| Text field 903, Password field 952, Search bar 1001, Text area 1050, Dropdown 1099 | State=Default, Focused, Disabled, Filled, Error, Success | Text field: Label, Value, Error message, Success message, Icon instance swap. Empat keluarga lain: empat properti teks tersebut tanpa Icon swap terdefinisi pada set. |
| Checkbox 1123, Radio 1141, Switch 1162 | State=Unselected, Selected, Pressed, Focused, Disabled, Error | Tidak ada properti exposed pada variant set yang diperiksa |
| Slider 1189 | State=Default, Selected, Pressed, Focused, Disabled, Error | Tidak ada properti exposed pada set |
| Back 1398 | State=Default, Pressed, Focused, Disabled | Tidak ada properti exposed |
| Destination 1431 | State=Unselected, Selected, Pressed, Focused, Disabled | Icon instance swap, Label text |
| Top app bar 1459 | Leading=Back, Menu, Close | Title text, Show action boolean |
| Bottom navigation 1592 | Destination=Beranda, Roadmap, Forum, Proyek, Profil | Variasi terstruktur sebagai pilihan destination, bukan property teks/icon exposed pada set |
| Tabs 1670 | Tab=Materi, Kuis, Diskusi | Tab 1, Tab 2, Tab 3 text |
| 10 card sets 1852, 1885, 1927, 1963, 2017, 2062, 2116, 2149, 2182, 2239 | Semua: State=Default, Pressed, Focused | Semua: Title, Subtitle text. Icon instance swap ada pada Learning, Category, Continue learning, Quiz, Project, Certificate, Achievement, tidak diekspos pada Progress, Forum discussion, Profile. |
| Progress 1696, 1716 | Progress=0, 25, 50, 75, 100 | Nilai progress dibuat sebagai variant tetap, property variable tidak tampak |
| Snackbar 1732 | State=Default, Success, Error | Message, Action text, Show action boolean |
| Skeleton 1774 | Type=Card, List | Tidak ada properti exposed |
| Avatar 1204 | Size=32, 40, 48, 64 | Initials text |
| Badge 1216 | Kind=Baru, Aktif, Perlu revisi | Tidak ada properti exposed |
| Filter chip 1236 | State=Default, Pressed, Focused, Selected, Disabled | Label text |
| Status chip 1274 | Status=Completed, In Progress, Available, Locked, Under Review, Revision Required, Approved | Tidak ada property label exposed |
| Divider 1279 | Style=Full, Inset | Tidak ada properti exposed |
| List item 1327 | State=Default, Pressed, Focused, Selected, Disabled | Title, Subtitle text, Icon instance swap |
| Tooltip 1337 | Type=Plain, Rich | Label text |
| Notification 1349 | State=Unread, Read | Tidak ada properti exposed |
| XP 1362, Streak 1375 | XP: State=Default, Earned, Streak: State=Active, Paused | Value text |
| Roadmap node 2326,2399,2472,2545,2618,2691,2764 | Status=Completed, In Progress, Available, Locked, Under Review, Revision Required, Approved | Title text, Icon instance swap |
| Roadmap connectors 2781,2798 | Status 7 nilai yang sama | Status variant, tidak ada property teks/icon |
| Fork 2807 | Direction=Split, Merge | Tidak ada properti exposed |
| Compact node 3615 | Status 7 nilai roadmap | Title text, Icon instance swap |
| Choice 3735 | State=Unselected, Selected, Pressed, Focused, Disabled, Error, Success | Label text |
| Standalone dialog 1735 | Bukan set varian | Title, Body text |
| Standalone bottom sheet 1745 | Bukan set varian | Title text |
| Empty/Error state 1777,1787 | Bukan set varian | Masing-masing Title, Body text |
| Template 2994,3028,3089,3194,3224,3271,3302,3352,3420 | Bukan set varian | Content slot, tiap template menentukan daftar komponen preferred |
| Drawer 1595, Loading 1719, Placeholder 2980, System inset 2982 | Bukan set varian | Placeholder mengekspos Label, tiga lainnya tanpa property exposed yang terlihat |

## Tata letak

**Sumber** — Frame 18 dan 88. Gunakan lebar ruang yang tersedia. Referensi 390 × 844 memuat area konten selebar 358 setelah margin kiri dan kanan 16. Pada 360 dan 412 dp, lebarnya menjadi 328 dan 380 dp. Jangan mengunci posisi anak pada koordinat tangkapan layar.

| Rentang lebar | Grid sumber | Aturan navigasi utama |
|---|---|---|
| Compact, kurang dari 600 dp | 4 kolom, margin dan gutter 16 dp | NavigationBar bawah, tinggi desain 80 dp |
| Medium, 600–839 dp | 8 kolom, margin 24 dp | NavigationRail |
| Expanded, mulai 840 dp | 12 kolom | NavigationRail sementara |

- **L2** — Pertahankan urutan Beranda, Roadmap, Forum, Proyek, Profil ketika berpindah bentuk navigasi. Gunakan satu kontrol navigasi utama pada satu waktu. Ukur lebar jendela untuk breakpoint dan sisa ruang setelah rail untuk isi. Rail pada expanded adalah keputusan sementara.
- **L3** — Tunda batas lebar maksimum dan tampilan daftar/detail terpisah pada expanded. Jaga keterbacaan, pembungkusan teks dan akses ke semua aksi. Utamakan ponsel Android.
- **L6** — Bagikan fondasi `Scaffold`, latar, insets, header, padding, perilaku gulir serta kondisi memuat/kosong/gagal. Gunakan `AppBar` bila sesuai dengan header sumber. Pertahankan variasi Forum, Proyek, Profil, peta dan evaluasi. Template sering memakai app bar 64, padding dan gap 16, lalu konten mengisi sisa ruang. Gunakan constraints untuk anak dan izinkan teks serta filter pindah baris.

### Inset dan keyboard

Status bar 3869, gesture bar 3870 dan placeholder 2982 setinggi 24 pada desain adalah simulasi. Biarkan sistem menampilkan jam, baterai dan pegangan gestur. Terapkan inset perangkat satu kali di setiap sisi dengan memperhitungkan ruang yang sudah ditangani Scaffold, AppBar, NavigationBar dan SafeArea.

**L5** — Saat keyboard muncul, gunakan perubahan ruang tampilan dan `viewInsets` sesuai kebutuhan. Jangan menambahkan tinggi keyboard lagi bila body sudah menyusut. Pastikan kolom aktif, pesan validasi dan tombol kirim dapat dijangkau dengan menggulir. Batasi dialog dan sheet mengikuti ruang tersedia, izinkan isi panjang digulir, pertahankan aksi serta tombol tutup. Saat modal terbuka, cegah fokus atau ketukan pada latar. Kembalikan fokus ke pemicu ketika modal ditutup.

## Pola layar

**Navigasi bersama** — Ikuti UF-02. Simpan posisi gulir tiap tab. Ketuk ulang tab aktif untuk kembali ke atas. Tombol kembali Android menutup modal lalu detail ke asal. Dari tab utama lain kembali ke Beranda. Di Beranda ikuti sistem. Sembunyikan navigasi utama pada autentikasi, overview, materi, Uji Pemahaman, kuis dan ujian. L7 menetapkan pengecualian untuk peta.

Pada 1A, tampilkan kondisi visual setiap frame. Aksi, gestur peta dan perubahan status berikut berlaku bertahap mulai 1B dan 1C.

| Layar | Perilaku yang dituju |
|---|---|
| Login 7916 dan Register 7945 | Terapkan L5. Pastikan field terakhir dan aksi dapat dijangkau pada layar pendek. Panel pemulihan 8442 dan 8450 mengikuti aturan modal. |
| Beranda V2 7974 | Gunakan header, konten fleksibel yang dapat digulir dan navigasi utama. Kartu lanjutan mengikuti progres roadmap utama. |
| **L1** · Explore 3849 | Tambahkan navigasi bersama dengan tab Roadmap aktif. Susun pencarian, filter, daftar kategori lalu tombol Tes Minat Bakat dalam alur gulir. Pastikan tombol terakhir bisa terlihat utuh. Tempatkan snackbar 5546 di atas navigasi bawah tanpa menutupi aksi. Posisi tombol lama y=736–804 akan bertabrakan dengan bilah y=740–820. Tujuan tes yang belum didesain tetap ditunda. |
| **L7** · Interactive Roadmap 3855 | Pertahankan navigasi utama dengan Roadmap aktif. Peta mengelola geser, zoom, reset dan fokus ke node aktif dalam satu viewport. Hindari perebutan gestur dengan gulir induk. Gunakan garis penuh untuk urutan dan garis putus untuk prasyarat. |
| Node Detail 3858 | Buka panel modal di atas peta. Hormati inset bawah sekali dan blokir interaksi dengan navigasi di belakang. Tampilkan prasyarat yang belum selesai dan akses ke node tersebut. |
| **L4** · Materi 3861/3864 | Artikel dan aksi Sebelumnya/Berikutnya ikut bergulir. Tampilkan Tandai Selesai setelah mencapai akhir. Jangan mengunci tinggi artikel pada 700. Terapkan aturan 5267 di bawah. |
| Kuis 3867 dan ujian 6677 | Sesuai L4, gulir soal dan pilihan. Pertahankan navigasi soal di bawah bila ruang cukup. Saat ruang sempit atau teks besar, pindahkan aksi ke alur gulir. Jaga timer ujian terlihat. Hindari jawaban aktif saling menumpuk. |
| Forum 8473 | Filter enam kategori dapat membungkus mengikuti ruang. Pertahankan dua baris pada referensi bila muat. Beri jarak gulir akhir untuk FAB dan bilah. Uji hasil kosong dan kembali ke Semua. |
| Proyek 8522/8814 dan Profil 8568 | Gunakan daftar yang dapat digulir hingga item terakhir. Pilih varian proyek sesuai progres meski pengguna berpindah tab. |

### Batas perilaku pembelajaran

- **Kontrol 5267** — Pada node dengan kedua evaluasi, nonaktif sampai semua materi ditandai selesai. Persentase baca saja tidak memenuhi syarat. Gunakan **Mulai Uji Pemahaman** menuju 6289, lalu **Mulai Kuis** menuju 5878 setelah jawaban valid terkirim. Jika aktivitas tidak ditugaskan, lewati sesuai UF-03/04.
- **Uji Pemahaman** — Tampilkan hitungan karakter dan minimum per pertanyaan, bawaan 50. Sembunyikan jawaban lain sampai pengguna mengirim jawaban valid. Pertahankan jawaban asli saat revisi. Diskusi opsional dan terpisah dari Forum.
- **Kuis dan ujian** — Ambang lulus 80. Sembunyikan pembahasan kuis sebelum lulus. Ujian tidak menyediakan pembahasan. Tampilkan syarat ujian sesuai UF-06, yaitu seluruh kompetensi selesai, proyek disetujui dan email terverifikasi. Gunakan simulasi untuk demo. Jangan menyimpulkan kelulusan dari progres 100%.

## Validasi

**Rencana uji setelah izin implementasi.** Tandai hasil aktual per layar, ukuran, kondisi, selisih terhadap frame dan tindakan perbaikan. Prioritaskan POCO M7 Pro dan minimal satu lebar lain sesuai UI-05. Jalankan variasi berikut untuk bagian yang terdampak.

| Kondisi | Kriteria lulus |
|---|---|
| 360, 390, 412 dp potret | Konten tidak melewati tepi. Kartu dan filter muat, FAB tidak menghalangi baris terakhir, tombol Explore dan snackbar tidak bertabrakan dengan bilah. |
| 599 → 600 dan 839 → 840 dp | Grid 4 → 8 → 12. Rail muncul mulai 600. Tab aktif, posisi gulir dan isi tetap benar. Tidak muncul dua navigasi. |
| Teks default, 1,3×, 1,5× dan 2× | Uji judul, helper, pilihan kuis, tombol, dialog dan artikel panjang. Teks dapat membungkus tanpa kehilangan aksi. |
| Keyboard tertutup/terbuka | Fokus kolom pertama, tengah dan terakhir. Keyboard tidak menutupi field aktif. Aksi dapat dijangkau tanpa ruang bawah ganda. |
| Cutout, gestur dan navigasi tiga tombol | Tidak ada tiruan bilah sistem atau inset ganda. Panel dan aksi tetap dalam area aman. |
| TalkBack dan sentuhan | Target interaktif minimal 48 × 48 dp. Periksa area ketuk aktual, nama kontrol, urutan fokus, status terpilih, pesan kesalahan dan fokus modal. Status memiliki label dan petunjuk nonwarna. Kontras teks biasa minimal 4,5:1. |
| Perubahan state | Periksa pressed, fokus, disabled, loading, selected, error, success, hasil kosong dan coba lagi. Pastikan dialog dan FAB tidak memiliki bayangan ganda. |
| Alur belajar 1B–1C | Coba node terkunci, 5267 sebelum/sesudah kirim, nilai 79/80, soal pertama/terakhir serta proyek menunggu review. Cocokkan delapan skenario SCREEN_SPEC. |

## Batas bukti

Audit memeriksa properti dan konfigurasi prototipe. Hanya peta menunjukkan aksi scrollTo eksplisit pada sampel. Nama LoginScrollView, clipping dan ukuran visual tidak membuktikan scrolling, hit-test, persistensi, timer, keyboard atau aksesibilitas runtime. Pengujian klik menyeluruh belum dilakukan.

Gunakan frame aplikasi untuk isi tiap layar dan master untuk gaya bersama. Jika ada selisih baru yang memengaruhi alur, dokumentasikan dan minta keputusan sebelum mengubah tujuan.

## Katalog

**Sumber** — Section 8803. Delapan frame referensi mencakup 56 set varian dan 17 master mandiri. Instance berulang tidak dihitung. Nama di bawah memakai awalan `Laku/`. Cari master berdasarkan ID saat membutuhkan detail.

| Frame | Nama | ID master | Jenis |
| --- | --- | --- | --- |
| Buttons · 39 | Button/Filled | 774 | Set |
| Buttons · 39 | Button/Tonal | 788 | Set |
| Buttons · 39 | Button/Outlined | 802 | Set |
| Buttons · 39 | Button/Text | 816 | Set |
| Buttons · 39 | Button/Icon | 835 | Set |
| Buttons · 39 | Button/FAB | 854 | Set |
| Inputs · 46 | Input/Text field | 903 | Set |
| Inputs · 46 | Input/Password field | 952 | Set |
| Inputs · 46 | Input/Search bar | 1001 | Set |
| Inputs · 46 | Input/Text area | 1050 | Set |
| Inputs · 46 | Input/Dropdown | 1099 | Set |
| Inputs · 46 | Input/Checkbox | 1123 | Set |
| Inputs · 46 | Input/Radio | 1141 | Set |
| Inputs · 46 | Input/Switch | 1162 | Set |
| Inputs · 46 | Input/Slider | 1189 | Set |
| Navigation · 53 | Nav/Back | 1398 | Set |
| Navigation · 53 | Nav/Destination | 1431 | Set |
| Navigation · 53 | Nav/Top app bar | 1459 | Set |
| Navigation · 53 | Nav/Bottom navigation | 1592 | Set |
| Navigation · 53 | Nav/Drawer | 1595 | Mandiri |
| Navigation · 53 | Nav/Tabs | 1670 | Set |
| Cards · 60 | Card/Learning | 1852 | Set |
| Cards · 60 | Card/Category | 1885 | Set |
| Cards · 60 | Card/Continue learning | 1927 | Set |
| Cards · 60 | Card/Progress | 1963 | Set |
| Cards · 60 | Card/Quiz | 2017 | Set |
| Cards · 60 | Card/Forum discussion | 2062 | Set |
| Cards · 60 | Card/Project | 2116 | Set |
| Cards · 60 | Card/Certificate | 2149 | Set |
| Cards · 60 | Card/Achievement | 2182 | Set |
| Cards · 60 | Card/Profile | 2239 | Set |
| Feedback · 67 | Feedback/Linear progress | 1696 | Set |
| Feedback · 67 | Feedback/Circular progress | 1716 | Set |
| Feedback · 67 | Feedback/Loading | 1719 | Mandiri |
| Feedback · 67 | Feedback/Snackbar | 1732 | Set |
| Feedback · 67 | Feedback/Alert dialog | 1735 | Mandiri |
| Feedback · 67 | Feedback/Bottom sheet | 1745 | Mandiri |
| Feedback · 67 | Feedback/Skeleton | 1774 | Set |
| Feedback · 67 | Feedback/Empty state | 1777 | Mandiri |
| Feedback · 67 | Feedback/Error state | 1787 | Mandiri |
| Supporting Components · 74 | Support/Avatar | 1204 | Set |
| Supporting Components · 74 | Support/Badge | 1216 | Set |
| Supporting Components · 74 | Support/Filter chip | 1236 | Set |
| Supporting Components · 74 | Support/Status chip | 1274 | Set |
| Supporting Components · 74 | Support/Divider | 1279 | Set |
| Supporting Components · 74 | Support/List item | 1327 | Set |
| Supporting Components · 74 | Support/Tooltip | 1337 | Set |
| Supporting Components · 74 | Support/Notification | 1349 | Set |
| Supporting Components · 74 | Support/XP | 1362 | Set |
| Supporting Components · 74 | Support/Streak | 1375 | Set |
| Roadmap · 81 | Roadmap/Starting | 2326 | Set |
| Roadmap · 81 | Roadmap/Competency | 2399 | Set |
| Roadmap · 81 | Roadmap/Branching | 2472 | Set |
| Roadmap · 81 | Roadmap/Quiz | 2545 | Set |
| Roadmap · 81 | Roadmap/Examination | 2618 | Set |
| Roadmap · 81 | Roadmap/Project challenge | 2691 | Set |
| Roadmap · 81 | Roadmap/Certificate | 2764 | Set |
| Roadmap · 81 | Roadmap/Connecting line | 2781 | Set |
| Roadmap · 81 | Roadmap/Prerequisite connector | 2798 | Set |
| Roadmap · 81 | Roadmap/Fork | 2807 | Set |
| Roadmap · 81 | Roadmap/Compact | 3615 | Set |
| Screen Templates · 88 | Template/Placeholder | 2980 | Mandiri |
| Screen Templates · 88 | Template/System inset | 2982 | Mandiri |
| Screen Templates · 88 | Template/Choice | 3735 | Set |
| Screen Templates · 88 | Template/Authentication | 2994 | Mandiri |
| Screen Templates · 88 | Template/Dashboard | 3028 | Mandiri |
| Screen Templates · 88 | Template/List | 3089 | Mandiri |
| Screen Templates · 88 | Template/Detail | 3194 | Mandiri |
| Screen Templates · 88 | Template/Form | 3224 | Mandiri |
| Screen Templates · 88 | Template/Learning | 3271 | Mandiri |
| Screen Templates · 88 | Template/Quiz | 3302 | Mandiri |
| Screen Templates · 88 | Template/Forum | 3352 | Mandiri |
| Screen Templates · 88 | Template/Profile | 3420 | Mandiri |

### Referensi palet tonal

Sumber Laku • Palette. Gunakan tabel Theme untuk pemilihan warna UI. Enam ramp berikut berisi 78 nilai. Sepuluh warna Cover terpisah dari tema aplikasi.

| Tone | Green | Slate | Iris | Gold | Neutral | Red |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | #000000 | #000000 | #000000 | #000000 | #000000 | #000000 |
| 10 | #002116 | #001F26 | #121742 | #271900 | #17211C | #410002 |
| 20 | #003827 | #12343C | #282D5C | #422B02 | #2A352F | #690005 |
| 30 | #00513A | #294952 | #404573 | #604000 | #404B45 | #93000A |
| 40 | #006B4D | #415F68 | #585D90 | #815100 | #58635D | #B3261E |
| 50 | #008760 | #597882 | #7176AB | #A96B00 | #707C75 | #D54234 |
| 60 | #1CA377 | #73939D | #8A90C6 | #C9860B | #89958E | #F26152 |
| 70 | #4ABF92 | #8DAEB8 | #A5AAE3 | #ECA52F | #A4B0A8 | #FF897D |
| 80 | #77DBAF | #AACBD5 | #C0C4FF | #FFC65A | #BFCBC3 | #FFB4AB |
| 90 | #98F8CA | #C5E7F1 | #E1E3FF | #FFDFAB | #DFE9E1 | #FFDAD6 |
| 95 | #B8FFDC | #E0F5FB | #F1EFFF | #FFEFD7 | #EFF5F1 | #FFEDEA |
| 99 | #E8FFF2 | #F4FCFF | #FCFBFF | #FFFBF4 | #F6FBF7 | #FFFBFA |
| 100 | #FFFFFF | #FFFFFF | #FFFFFF | #FFFFFF | #FFFFFF | #FFFFFF |

| Token | HEX | Token | HEX |
| --- | --- | --- | --- |
| Cover/Pine | #063E30 | Cover/Junction | #C1F8DD |
| Cover/Mint | #A1F3CD | Cover/Route | #63CBA1 |
| Cover/Wordmark | #B2F9D8 | Cover/Branch | #58947E |
| Cover/Body | #D2EDE1 | Cover/Stem | #93E8B8 |
| Cover/Node | #D6FAE5 | Cover/Prerequisite | #377B63 |
