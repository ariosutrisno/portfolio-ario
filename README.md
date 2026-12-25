# Portofolio Ario Sutrisno

**Versi aplikasi [`1.1.3+5`](Docker/portfolio/pubspec.yaml)**

Aplikasi Flutter Web satu halaman tentang pengembangan aplikasi dan analisis data penerbangan. Data disimpan dalam Dart. Tidak ada server aplikasi, akun, formulir, atau database. Docker hanya menyajikan hasil build statis.

## Menjalankan di Windows

Buka CMD di root repo. Gunakan Flutter stable 3.50.3 dan Dart 3.14.3 yang menyertainya, Git, dan Chrome. Sesuaikan lokasi repo jika berbeda.

```cmd
cd /d C:\xampp\htdocs\portfolio-ario
cd Docker\portfolio
flutter doctor -v
flutter pub get --enforce-lockfile
flutter run -d chrome
```

Untuk meninjau build release di [localhost](http://localhost:8080), aktifkan Docker Desktop dengan Linux containers lalu jalankan dari **root repo**.

```cmd
Docker\run.cmd
```

Ulangi setelah mengubah aplikasi. Perintah untuk menghentikan pratinjau hanya berlaku untuk project ini.

```cmd
docker compose -f Docker\compose.yaml down
```

Lihat [panduan aplikasi](Docker/portfolio/README.md) untuk mengubah profil, aset, proyek, dan tema. Lihat [panduan Docker](Docker/README.md) untuk mengganti port dan memeriksa Nginx.

## Pemeriksaan dan build

Jalankan dari `Docker\portfolio`.

```cmd
flutter pub outdated
flutter pub deps
dart format --output=none --set-exit-if-changed lib test
flutter analyze --fatal-infos
dart analyze --fatal-infos
flutter test
flutter build web --release --no-web-resources-cdn --base-href "/portfolio-ario/"
```

Output Pages ada di `Docker/portfolio/build/web`. Untuk server yang menggunakan root domain, ganti base href dengan `/`. Pada Android, gunakan SDK dan lisensi yang lolos `flutter doctor` lalu jalankan `flutter build apk --debug`. APK debug hanya untuk pengujian lokal.

## GitHub Pages

[Alamat produksi](https://ariosutrisno.github.io/portfolio-ario/) menggunakan branch `main`. Pastikan Settings → Pages → Source di GitHub memakai GitHub Actions. [Workflow](.github/workflows/deploy.yml) memeriksa lockfile, analyzer dan tes lalu membangun serta mengunggah website. Base href mengikuti konfigurasi Pages. Perubahan di `Docker/portfolio/**` atau workflow yang masuk ke `main` memicu publikasi otomatis. Jalankan workflow manual hanya sesudah mendapat persetujuan rilis.

Tinjau diff, termasuk file baru yang belum dilacak. Jika repo baru dipindahkan dari `portfolio/` ke `Docker/portfolio/`, pastikan kedua sisi perpindahan ikut dalam rilis. Jangan mengunggah `dist`, `build`, kredensial atau dokumentasi internal.

## Jika ada kendala

- Jika versi SDK berbeda, cocokkan dengan workflow sebelum memperbarui lockfile.
- Jika gambar atau CV tidak muncul, periksa huruf besar, ekstensi dan deklarasi aset, lalu build ulang. Periksa base href jika hanya gagal di Pages.
- Jika browser masih menampilkan versi lama, muat ulang tanpa cache. Jika tema tidak tersimpan, periksa izin penyimpanan situs.
- Build Windows desktop memerlukan Visual Studio dengan Desktop development with C++. Flutter Web dapat dijalankan melalui Chrome.

## Riwayat versi

Branch `main` dimulai pada 17 Agustus 2026. Sembilan commit pertama memakai `1.0.0+1`. Angka setelah tanda `+` menunjukkan nomor build Flutter.

| Tanggal | Versi | Commit | Perubahan |
| --- | --- | --- | --- |
| 2026-08-17 | `1.0.0+1` | [`b428369`](https://github.com/ariosutrisno/portfolio-ario/commit/b428369e7c48ce571b3baf17fbf8ee7dcdbfbb66) | Membuat aplikasi Flutter untuk portofolio Ario Sutrisno. |
| 2026-08-17 | `1.0.0+1` | [`f6d06bd`](https://github.com/ariosutrisno/portfolio-ario/commit/f6d06bdcfaed9a5b3af0d40545fc334395a4c15e) | Menata footer, menambahkan ikon aplikasi, dan merapikan kode. |
| 2026-08-17 | `1.0.0+1` | [`ffd784c`](https://github.com/ariosutrisno/portfolio-ario/commit/ffd784c1c59d4cd86b20c3bdc8e0f55efbf8ec35) | Memindahkan aplikasi ke folder `portfolio/` dan menyiapkan GitHub Pages. |
| 2026-08-17 | `1.0.0+1` | [`9b9f0df`](https://github.com/ariosutrisno/portfolio-ario/commit/9b9f0df666029b8095212c101fa1588e6bf4e06c) | Menyederhanakan alur publikasi GitHub Pages. |
| 2026-08-19 | `1.0.0+1` | [`14530dd`](https://github.com/ariosutrisno/portfolio-ario/commit/14530dd98880de80ca603c0608458704dac22d6d) | Memperbarui tata letak halaman portofolio. |
| 2026-08-19 | `1.0.0+1` | [`9a98c05`](https://github.com/ariosutrisno/portfolio-ario/commit/9a98c05b38d3744f0b50371f47629d60e40d1be5) | Merapikan tampilan dan meringkas teks di halaman utama. |
| 2026-08-19 | `1.0.0+1` | [`b5496ba`](https://github.com/ariosutrisno/portfolio-ario/commit/b5496ba738371d42d21f81adfcab28bf2ef7915c) | Memperbaiki proses build untuk publikasi web. |
| 2026-12-21 | `1.0.0+1` | [`a71d7ed`](https://github.com/ariosutrisno/portfolio-ario/commit/a71d7ed4728e58f827c0b0fd86c5d049695af3b6) | Memindahkan aplikasi ke `Docker/portfolio/` dan memperbarui tema penerbangan. |
| 2026-12-21 | `1.0.0+1` | [`647709e`](https://github.com/ariosutrisno/portfolio-ario/commit/647709eb7601c94397a714cf68cec0eb1acf23dc) | Menambahkan halaman Resume dan CV dengan navigasi terpisah. |
| 2026-12-21 | `1.1.0+2` | [`0580703`](https://github.com/ariosutrisno/portfolio-ario/commit/0580703da6e3268d75971313989440ad0e993492) | Memperbarui profil, Resume, dan CV, menambahkan galeri FSMS dan Digital Ramp Checklist dengan fitur perbesar, serta merapikan beranda dan footer. |
| 2026-12-22 | `1.1.1+3` | [`01f2825`](https://github.com/ariosutrisno/portfolio-ario/commit/01f28253e366ae521baa6231f51e72ebecda7ae1) | Memperbarui banner GA_FLY, galeri, dan profil. Menyempurnakan desain Resume dan CV dengan logo perusahaan dan 18 keahlian berlevel Menengah. Menghapus Bun.js dan memperjelas unit kerja OCC, Line Station Management, serta Performance Station Control Center. Menampilkan versi pada footer. |
| 2026-12-25 | `1.1.2+4` | [`cc86cb5`](https://github.com/ariosutrisno/portfolio-ario/commit/cc86cb5d549e7c5643e3258705af6a2d82178a0d) | Memperbarui judul beranda dan profil serta menyelaraskan jabatan dan unit kerja di website, Resume, dan CV. |
| 2026-12-25 | `1.1.3+5` | [`760831b`](https://github.com/ariosutrisno/portfolio-ario/commit/760831bffb5dadf34c823b60fc7e130e1e738498) | Memperbarui deskripsi beranda tentang transformasi digital dan efisiensi operasional. Menambahkan gambar sayap pesawat di atas awan pada header Resume dan CV. |
