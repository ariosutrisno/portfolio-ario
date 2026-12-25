# Panduan konten portfolio

**Versi aplikasi [`1.1.3+5`](pubspec.yaml)**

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
| Proyek | Tambahkan `CaseStudyData` ke `features/case_study/case_study_data.dart` lalu daftarkan dalam `CaseStudies.selected`. Pakai slug unik, kategori yang konsisten, tujuan dan peran. Isi `steps` sesuai pekerjaan yang dilakukan. Kolom `tools` dan `platforms` bersifat opsional. Filter, Resume, dan CV mengikuti koleksi ini. |
| Warna dan tema | Edit `core/theme/app_colors.dart` dan `app_theme.dart`. Periksa kontras di kedua tema. Tema pertama terang. Web menyimpan pilihan dalam `ario.theme`. |
| Typography | Ubah `core/theme/app_typography.dart` dan `app_theme.dart`. Jika mengganti font, sesuaikan file, lisensi, `pubspec.yaml` dan pemuatan font tes. |
| Layout | Gunakan komponen dan ukuran di `core/responsive` serta `core/widgets`. Uji teks hingga 200%. |

Dua konsep lama mengenai kualitas data dan arsitektur integrasi tersedia pada riwayat Git sebelum migrasi di `portfolio/lib/portofolio/features/case_study/case_study_data.dart`, commit `9b9f0df`. Keduanya di luar daftar pengalaman yang ditampilkan.

## Menambahkan foto dan CV

Letakkan file langsung di `Docker/portfolio/assets/`. Folder sudah dideklarasikan di pubspec. Semua file yang terdaftar akan ikut dipublikasikan. Gunakan hanya materi yang sudah diizinkan dan disamarkan. Jangan menaruh dokumen internal, data awak, detail penerbangan sensitif, atau identitas penumpang di sini.

| Nama | Rekomendasi |
| --- | --- |
| `gallery/ga-flight.png` | Ilustrasi AI berdasarkan referensi GA_FLY.jpg dengan corak Tahilalats dan latar landasan saat senja. Banner 5:2 menempatkan pesawat di sisi kanan. |
| `hero.webp` | Foto pribadi opsional 1120 × 980 px dengan ruang aman di sekitar wajah. |
| `about.webp` | Foto saat bekerja, 1280 × 800 px. |
| `garuda.webp` | Logo berizin dengan latar transparan, sekitar 256 × 256 px. |
| `gallery/fsms.png` | Halaman masuk FSMS dengan kolom akun kosong. |
| `gallery/digital-ramp-checklist.png` | Halaman masuk Digital Ramp Checklist. |
| `gallery/produksi.png` | Ilustrasi laporan produksi penerbangan dari Data Prod.png. |
| `gallery/cockpit.png` | Ilustrasi produktivitas pilot dan awak kabin dari Data Cockpit.png. |
| `CV-Ario-Sutrisno.pdf` | CV publik tanpa informasi pribadi yang tidak perlu. Sesuaikan `AppConfig.cv` bila namanya berubah. |

Simpan sampul di `gallery/<slug>.png`. Gambar tambahan mengikuti pola `<slug>-01.webp`, `<slug>-02.webp` di folder `assets/`. Slug saat ini adalah `fsms`, `digital-ramp-checklist`, `produksi`, dan `cockpit`. Sampul ditampilkan lebih dulu, diikuti gambar tambahan sesuai urutan nama file. Pertahankan keterbacaan teks dan kompres gambar seperlunya. Jangan membuat file kosong. Jika aset belum ada, aplikasi memakai ilustrasi dan menyembunyikan aksi unduh.

Jalankan `flutter pub get` dan mulai ulang aplikasi atau build ulang setelah menambah file. Periksa foto, galeri, dan unduhan pada host yang benar. Tautan CV native mengarah ke versi publik di GitHub Pages, sehingga file perlu tersedia di sana saat rilis.

## Resume dan CV

Tombol **Resume** dan **CV** membuka dua halaman Flutter. Keduanya tersedia di navigasi utama dan menu ponsel. Jika PDF sudah ditambahkan, ikon **Unduh CV** muncul di halaman CV.

- Ubah ringkasan dan rincian proyek di `features/case_study/case_study_data.dart`. Data magang, organisasi, bahasa, dan keterampilan ada di `core/app_config.dart`. Resume menyajikan ringkasan. CV menambahkan rincian proyek, pendidikan SMA, dan pengalaman organisasi.
- Ornamen header, footer, dan ikon keahlian berada di `assets/documents/`. Logo perusahaan memakai `assets/garuda-logo.png` dan `assets/alan-logo.png`. Teks, timeline pengalaman, tata letak responsif, dan grid 18 keahlian berlevel Menengah dibuat di Flutter. Ikon tambahan berasal dari Devicon (lisensi ada di `assets/documents/DEVICON-LICENSE.txt`).
- File PNG utuh ikut dalam build. Gunakan hanya gambar yang seluruh isinya boleh dipublikasikan. Foto pengganti boleh berupa potongan horizontal dengan rasio sesuai ukuran di atas.

## Meninjau tampilan

Untuk menghasilkan pratinjau PNG dari widget Flutter di folder sementara Windows, jalankan dari direktori ini.

```cmd
flutter test --dart-define=PREVIEW=true test/preview_test.dart
flutter test --dart-define=PREVIEW=true test/document_test.dart
```

Periksa file `%TEMP%\ario-*.png`. Uji juga di browser dengan keyboard, zoom, perubahan ukuran, tema, serta pembaca layar. Pratinjau widget hanya memeriksa hasil rendering Flutter.

## Riwayat versi aplikasi

| Tanggal | Versi | Perubahan di `main` |
| --- | --- | --- |
| 17 Agustus 2026 | `1.0.0+1` | Versi awal portofolio Flutter, dipakai hingga commit kesembilan. |
| 21 Desember 2026 | `1.1.0+2` | Pembaruan profil, Resume, CV, dan beranda. Galeri FSMS dan Digital Ramp Checklist mendukung perbesaran gambar. |
| 22 Desember 2026 | `1.1.1+3` | Memperbarui banner GA_FLY, galeri, dan profil. Menyempurnakan desain Resume dan CV dengan logo perusahaan dan 18 keahlian berlevel Menengah. Menghapus Bun.js dan memperjelas unit kerja OCC, Line Station Management, serta Performance Station Control Center. Menampilkan versi pada footer. |
| 25 Desember 2026 | `1.1.2+4` | Memperbarui judul beranda dan profil serta menyelaraskan jabatan dan unit kerja di website, Resume, dan CV. |
| 25 Desember 2026 | `1.1.3+5` | Memperbarui deskripsi beranda tentang transformasi digital dan efisiensi operasional. Menambahkan gambar sayap pesawat di atas awan pada header Resume dan CV. |

[Lihat rincian perubahan per commit](../../README.md#riwayat-versi).
