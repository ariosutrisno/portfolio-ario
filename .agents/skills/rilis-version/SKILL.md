---
name: rilis-version
description: Siapkan rilis Flutter lokal khusus ariosutrisno/portfolio-ario ketika pengguna memerintahkan Rilis Version. Pilih versi dari Git, sinkronkan README, uji aplikasi dan Docker. Mendukung preview tanpa perubahan. Lewati percakapan tentang cara pakai, pembuatan skill dan perbaikan biasa.
---

# Rilis Version

Gunakan hanya di repo `ariosutrisno/portfolio-ario`. Jawab dalam bahasa Indonesia. Jalankan dari root hasil `git rev-parse --show-toplevel`. Cocokkan pemilik dan nama repo pada URL origin HTTPS atau SSH serta lokasi `Docker/portfolio/pubspec.yaml`. Jika repo berbeda, berhenti tanpa mengubah file.

**Batas lokal.** `Rilis Version` menyiapkan perubahan di working tree dan menjalankan pratinjau lokal. Jangan stage, commit, tag, push, membuat GitHub Release atau menjalankan deployment. Push ke `main` memicu Pages. Lakukan hanya atas permintaan eksplisit terpisah. Jangan menaikkan versi saat sekadar menerbitkan hasil yang sudah disiapkan.

## Tentukan versi dari Git

1. Baca branch aktif, `git status -sb -uall`, riwayat dan tag yang relevan. Temukan commit terakhir yang benar-benar mengubah versi aplikasi dengan `git log --follow -p -G "^version:" -- Docker/portfolio/pubspec.yaml`. Cocokkan dengan `git show HEAD:Docker/portfolio/pubspec.yaml`, pubspec lokal, dan tabel riwayat di README utama. Pertimbangkan perpindahan folder lama. Periksa branch tanpa berpindah branch.
2. Tinjau commit setelah perubahan versi terakhir, `git diff HEAD`, `git diff --cached`, serta isi file baru yang relevan. Hitung dampak gabungan perubahan produk sejak versi tersebut. Pisahkan perubahan alat, catatan rilis, dan pekerjaan lain. Pertahankan semua perubahan pengguna dan isi staging. Jangan memasukkan kredensial, data internal, atau keluaran build ke catatan publik.
3. Pilih satu kenaikan tertinggi yang didukung diff. **Patch** untuk perbaikan bug, teks, biodata, aset, tata letak, atau tampilan nomor versi di footer. **Minor** untuk fitur baru yang kompatibel, misalnya halaman baru atau galeri interaktif. **Major** untuk perubahan yang memutus kompatibilitas pengguna. Reset angka di kanan komponen yang naik. Naikkan nomor build setelah `+` satu kali. Contoh dari `1.1.0+2` adalah `1.1.1+3`, `1.2.0+3`, atau `2.0.0+3`. Hormati versi eksplisit pengguna.
4. Jika versi lokal sudah lebih tinggi dari HEAD, lanjutkan kandidat itu. Jika dampaknya meningkat, hitung ulang dari basis yang sama tanpa menambah nomor build lagi. Bila hanya ada catatan rilis, perubahan skill, atau tidak ada perubahan produk, jangan membuat versi baru. Untuk rilis yang terputus, selesaikan pemeriksaan yang tersisa. Jangan menurunkan versi atau menimpa konflik. Tanyakan hanya bila basis atau cakupan benar-benar ambigu.
5. Untuk `Rilis Version preview` atau permintaan simulasi, laporkan bukti Git, versi usulan dan alasannya lalu berhenti sebelum menulis file, menjalankan build, atau mengubah Docker.

## Siapkan dan periksa

- Ubah hanya nilai `version` di pubspec aplikasi. Footer membaca `appBuildName` dan `appBuildNumber` dari Flutter. Jangan menyalin angka versi ke kode Dart.
- Temukan semua README terlacak melalui `git ls-files`, termasuk panduan Docker, Flutter dan aset iOS. Perbarui versi aktif dan tambahkan satu baris riwayat per versi dengan tanggal lokal, ringkasan faktual, bahasa dan format masing-masing file. Pertahankan riwayat lama dan tautannya. Gunakan teks `Lokal` di kolom commit README utama sampai tersedia hash rilis nyata. Saat melanjutkan kandidat, perbarui baris yang sama. Jangan mengarang hash atau status produksi.
- Dari `Docker/portfolio` jalankan `flutter pub get --enforce-lockfile`, `dart format --output=none --set-exit-if-changed lib test`, `flutter analyze --no-pub --fatal-infos`, `dart analyze --fatal-infos`, dan `flutter test --no-pub`. Untuk perubahan UI gunakan `flutter test --no-pub --dart-define=PREVIEW=true` dan periksa pratinjau yang relevan. Pastikan footer menampilkan `vx.y.z` di samping hak cipta dan tooltip `Versi x.y.z+n` saat diarahkan atau ditekan lama.
- Dari root di Windows jalankan `Docker\run.cmd`, `docker compose -f Docker/compose.yaml ps` dan `docker compose -f Docker/compose.yaml exec -T app nginx -t`. Gunakan port dari Compose, biasanya `http://localhost:8080`. Periksa respons beranda dan cocokkan `version` serta `build_number` dari `/version.json` dengan pubspec dan footer. Batasi operasi Docker ke project ini.
- Periksa `git diff --check`, status, tautan README dan konsistensi versi. Jika gagal, tangani penyebab dalam cakupan dan uji ulang. Pertahankan kandidat yang sama. Laporkan kendala yang tersisa tanpa mengklaim keberhasilan.
- Ringkas branch, versi awal dan hasil, alasan pemilihan, perubahan, README, hasil analisis, tes, Docker dan URL lokal. Nyatakan status commit, push dan produksi yang sebenarnya.
