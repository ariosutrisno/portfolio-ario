# Portofolio Ario Sutrisno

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
