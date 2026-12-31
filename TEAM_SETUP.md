# Panduan setup tim Laku

Panduan pendamping per 28 Desember 2026. Acuan tim adalah panduan resmi [AGENTS.md](AGENTS.md) yang berlaku, [pubspec.yaml](https://github.com/aqilareindra/Laku/blob/febd49f/pubspec.yaml) dan Rulesets Laku. Panduan ini melengkapi tujuh dokumen inti. Implementasi Flutter memerlukan persetujuan eksplisit.

## Pilih sesuai peran

- PM cukup menggunakan GitHub untuk memantau tugas dan PR. Buka [TODO.md](TODO.md), baca Current Focus, lalu cek status dan bukti di setiap entri tugas. Rei masih menjadi koordinator sampai ada penunjukan resmi. Hanya koordinator yang membagi tugas dan mengubah Current Focus.
- Developer mengikuti setup Windows di bawah. Pengguna OpenCode juga mengikuti bagian konfigurasi AI. Anggota yang sudah punya dua worktree cukup memeriksa hasil setup.
- Repo bersifat publik, termasuk branch `docs`. Jangan unggah token, konfigurasi pribadi atau data peserta. File desain memerlukan persetujuan sebelum diunggah. Akses tulis perlu diberikan sebelum anggota bisa push ke repo tim.

## Developer · Setup pertama di Windows

Siapkan Git versi 2.31 atau lebih baru, Android Studio dengan Flutter dan Dart, Android SDK, serta Flutter yang menyertakan Dart sesuai `^3.13.5`. Jalankan di PowerShell dari folder induk proyek. Pastikan nama folder Laku dan Laku-Docs belum dipakai. Hentikan jika ada perintah gagal.

```powershell
git --version
flutter --version
flutter doctor -v
```

Setelah semua prasyarat Flutter untuk Android siap, jalankan seluruh blok berikut sekaligus di PowerShell.

```powershell
& {
    git clone https://github.com/aqilareindra/Laku.git Laku
    if ($LASTEXITCODE -ne 0) { throw "Clone gagal." }
    Set-Location Laku -ErrorAction Stop
    git switch --track origin/develop
    if ($LASTEXITCODE -ne 0) { throw "Periksa branch develop." }
    git worktree add --track -b docs ../Laku-Docs origin/docs
    if ($LASTEXITCODE -ne 0) { throw "Periksa worktree docs." }
    git worktree list
    git status --short --branch
    git -C ../Laku-Docs status --short --branch
}
```

Buka Laku di Android Studio. Laku harus berada di develop dan Laku-Docs di docs. Hasil status yang diharapkan adalah `## develop...origin/develop` dan `## docs...origin/docs`, tanpa daftar perubahan di bawahnya. Pastikan `AGENTS.md`, `TODO.md` dan lima spesifikasi ada di Laku-Docs. Simpan `TEAM_SETUP.md` hanya di branch dokumentasi. Guard otomatis memeriksa tujuh path inti dan belum mencakup panduan ini. Jangan salin dokumen ke Laku. Jika folder sudah ada atau branch berbeda, periksa git worktree list dan minta bantuan sebelum menghapus atau menimpa apa pun.

## Opsional · OpenCode

Di folder Laku, jalankan seluruh blok berikut sekaligus hanya pada setup baru. Periksa dulu apakah ada konfigurasi lokal atau konfigurasi yang dilacak Git. Jika ada, minta bantuan untuk menggabungkan pengaturan.

```powershell
& {
    $root = git rev-parse --show-toplevel
    if ($LASTEXITCODE -ne 0 -or (Get-Location).Path -ne (Resolve-Path $root).Path -or -not (Test-Path pubspec.yaml)) {
        throw "Jalankan dari root aplikasi Laku."
    }
    if ((Test-Path opencode.json) -or (Test-Path opencode.jsonc) -or (git ls-files -- opencode.json opencode.jsonc)) {
        throw "Konfigurasi sudah ada. Jangan timpa."
    }
    $source = (Resolve-Path ../Laku-Docs/AGENTS.md -ErrorAction Stop).Path.Replace('\','/')
    $exclude = git rev-parse --path-format=absolute --git-path info/exclude
    if ($LASTEXITCODE -ne 0) { throw "Cek folder Git." }
    $utf8 = [System.Text.UTF8Encoding]::new($false)
    if (-not (Select-String -LiteralPath $exclude -Pattern '^/opencode\.json$' -Quiet -ErrorAction SilentlyContinue)) {
        [System.IO.File]::AppendAllText($exclude, "`n/opencode.json`n", $utf8)
    }
    git check-ignore -v opencode.json
    if ($LASTEXITCODE -ne 0) { throw "File belum diabaikan Git." }
    $config = @{ '$schema' = 'https://opencode.ai/config.json'; instructions = @($source) }
    [System.IO.File]::WriteAllText((Join-Path $PWD 'opencode.json'), ($config | ConvertTo-Json), $utf8)
    git status --short --branch
}
```

Buka sesi baru OpenCode dari Laku dalam Plan mode. Kirim pesan berikut.

> Sebelum memakai tools, sebutkan versi instruksi awal dan ringkas AG7 serta AG56. Tandai UNKNOWN jika tidak tersedia. Setelah itu cek lokasi worktree docs lewat git worktree list, cocokkan sumber di opencode.json dan baca hanya Current Focus dari `TODO.md` di worktree docs. Laporkan hasil dalam Bahasa Indonesia. Jangan edit, menjalankan Flutter, atau memulai tugas.

Pastikan versi instruksi yang dimuat sesuai dengan versi panduan resmi `AGENTS.md` di Documentation Root (Laku-Docs) yang sudah tersinkronisasi. Jika sumber awal berbeda, cek konfigurasi dan worktree sebelum lanjut. Jangan arahkan ke draft. Uji akses FigCraft MCP di mesin masing-masing sebelum tugas visual. Jangan commit konfigurasi MCP.

## Alur kerja saat tugas disetujui

1. Cek penugasan, izin fase dan tugas, serta bukti dependensi DONE. Periksa status, git diff dan git diff --cached di kedua folder. Jika bersih, sinkronkan docs dan develop saat masing-masing aktif dengan git pull --ff-only. Hentikan jika terjadi konflik atau branch menyimpang.
2. Buat feat/\* atau fix/\* dari develop dengan nama singkat berbahasa Inggris. Contoh setelah mendapat izin untuk tugas terkait, gunakan `git switch -c feat/login-ui`. Ikuti spesifikasi dan frame FigCraft yang disetujui. Untuk Phase 1A fokus pada UI statis.
3. Setelah pemeriksaan wajib lulus, stage file terpilih, cek git diff --cached dan rahasia, lalu commit dengan Conventional Commits berbahasa Inggris. Periksa status lagi. Push, pembuatan PR dan merge masing-masing butuh izin eksplisit.
4. PR fitur menuju develop. Rilis melalui PR develop ke main. Keduanya wajib lulus Laku Documentation Guard dan main juga wajib up-to-date. Saat ini keduanya 0 approval. Tinjau kembali main setelah reviewer tersedia.
5. Catat progres rutin yang diizinkan di entri tugas sendiri pada `TODO.md` di docs. Sertakan bukti, pemeriksaan tertunda, blocker dan langkah berikutnya. Sinkronkan sebelum edit dan commit dokumentasi terpisah. Jika push ditolak karena ada pembaruan tim, jangan force push. Koordinasikan perubahan agar catatan anggota lain terjaga.
6. Perubahan spesifikasi atau aturan perlu persetujuan dan worktree sementara docs-update/\* dari docs, lalu PR ke docs. Jangan pernah menggabungkan branch dokumentasi dengan branch aplikasi ke arah mana pun.

## Pemeriksaan onboarding

PM dapat menemukan penanggung jawab dan bukti tugas. Developer dapat menunjukkan dua worktree yang bersih dan target PR yang benar. Pengguna AI dapat menunjukkan instruksi aktif serta sumber `TODO.md` yang benar. Laporkan kendala setup ke koordinator tanpa menyertakan kredensial.
