# Panduan konten portfolio

Lihat [panduan di root](../../README.md) untuk instalasi, pemeriksaan, build, dan publikasi.

## Mengubah konten

Semua path Dart di bawah relatif terhadap `lib/portofolio/`.

| Kebutuhan | Lokasi dan tindakan |
| --- | --- |
| Nama, email, lokasi, inisial | Edit `core/bio_config.dart`. Inisial mengikuti kata pertama dan terakhir. |
| Judul, deskripsi, pendidikan | Edit `core/app_config.dart` dan narasi di `features/portfolio/profile_sections.dart`. Samakan metadata di `web/index.html` dan `web/manifest.json`. |
| Pengalaman | Edit `AppConfig.positions`, pekerjaan terkini di awal. Isi tahun dan bulan mulai. Gunakan `until` untuk pekerjaan yang berakhir. Durasi menggunakan selisih bulan kalender. |
| Keahlian | Edit `AppConfig.skills`. Masukkan hanya kemampuan yang bisa dijelaskan. |
| GitHub dan LinkedIn | Isi `githubUrl` dan `linkedInUrl` dengan URL HTTPS profil. Cocokkan dengan `sameAs` pada JSON-LD. |
| WhatsApp | Isi `whatsapp` dengan kode negara dan nomor tanpa +, spasi, atau tanda baca. Biarkan kosong untuk menyembunyikan. |
| Proyek | Tambahkan `CaseStudyData` ke `features/case_study/case_study_data.dart` lalu daftarkan dalam `CaseStudies.selected`. Pakai slug unik, kategori yang konsisten, tujuan dan peran. Isi proses dan hasil hanya jika diketahui. Filter dan résumé mengikuti koleksi ini. |
| Warna dan tema | Edit `core/theme/app_colors.dart` dan `app_theme.dart`. Periksa kontras di kedua tema. Tema pertama terang. Web menyimpan pilihan dalam `ario.theme`. |
| Typography | Ubah `core/theme/app_typography.dart` dan `app_theme.dart`. Jika mengganti font, sesuaikan file, lisensi, `pubspec.yaml` dan pemuatan font tes. |
| Layout | Gunakan komponen dan ukuran di `core/responsive` serta `core/widgets`. Uji teks hingga 200%. |

Dua konsep lama mengenai kualitas data dan arsitektur integrasi tersedia pada riwayat Git sebelum migrasi di `portfolio/lib/portofolio/features/case_study/case_study_data.dart`, commit `9b9f0df`. Keduanya di luar daftar pengalaman yang ditampilkan.

## Menambahkan foto dan CV

Letakkan file langsung di `Docker/portfolio/assets/`. Folder sudah dideklarasikan di pubspec. Semua file yang terdaftar akan ikut dipublikasikan. Gunakan hanya materi yang sudah diizinkan dan disamarkan. Jangan menaruh dokumen internal, data awak, detail penerbangan sensitif, atau identitas penumpang di sini.

| Nama | Rekomendasi |
| --- | --- |
| `hero.webp` | Foto profesional 1120 × 980 px dengan ruang aman di sekitar wajah. |
| `about.webp` | Foto saat bekerja, 1280 × 800 px. |
| `garuda.webp` | Logo berizin dengan latar transparan, sekitar 256 × 256 px. |
| `fsms-01.webp` | Sampul FSMS, 1440 × 900 px. Tambahkan `fsms-02.webp` dan seterusnya untuk galeri. |
| `CV-Ario-Sutrisno.pdf` | CV publik tanpa informasi pribadi yang tidak perlu. Sesuaikan `AppConfig.cv` bila namanya berubah. |

Gunakan pola `<slug>-01.webp` untuk proyek lain. Slug saat ini adalah `fsms`, `digital-ramp-checklist`, `produksi`, `cockpit`, dan `reporting`. Galeri diurutkan berdasarkan nama file. Pertahankan keterbacaan teks dan kompres gambar seperlunya. Jangan membuat file kosong. Jika aset belum ada, aplikasi memakai ilustrasi dan menyembunyikan aksi unduh.

Jalankan `flutter pub get` dan mulai ulang aplikasi atau build ulang setelah menambah file. Periksa foto, galeri, dan unduhan pada host yang benar. Tautan CV native mengarah ke versi publik di GitHub Pages, sehingga file perlu tersedia di sana saat rilis.

## Resume dan CV

Tombol **Resume** dan **CV** membuka dua halaman Flutter. Keduanya tersedia di navigasi, menu ponsel dan footer. Jika PDF sudah ditambahkan, ikon **Unduh CV** muncul di halaman CV.

- Ubah ringkasan proyek di `features/resume/resume_page.dart` dan rincian CV di `features/resume/cv_page.dart`. Data magang ada di `AppConfig.internship`.
- Foto bagian atas menggunakan `assets/resume.png` dan `assets/cv.png` dengan lebar acuan 1055 px. Tampilan memakai 355 px teratas untuk Resume dan 343 px teratas untuk CV. Teks dan tata letak dibuat di Flutter.
- File PNG utuh ikut dalam build. Gunakan hanya gambar yang seluruh isinya boleh dipublikasikan. Foto pengganti boleh berupa potongan horizontal dengan rasio sesuai ukuran di atas.

## Meninjau tampilan

Untuk menghasilkan pratinjau PNG dari widget Flutter di folder sementara Windows, jalankan dari direktori ini.

```cmd
flutter test --dart-define=PREVIEW=true test/preview_test.dart
flutter test --dart-define=PREVIEW=true test/document_test.dart
```

Periksa file `%TEMP%\ario-*.png`. Uji juga di browser dengan keyboard, zoom, perubahan ukuran, tema, serta pembaca layar. Pratinjau widget hanya memeriksa hasil rendering Flutter.
