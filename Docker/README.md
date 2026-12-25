# Pratinjau Docker

**Versi aplikasi [`1.1.3+5`](portfolio/pubspec.yaml)**

Jalankan dari root repository di CMD. Gunakan Flutter lokal dan Docker Desktop yang sudah aktif.

```cmd
docker compose -f Docker\compose.yaml config -q
Docker\run.cmd
docker compose -f Docker\compose.yaml ps
docker compose -f Docker\compose.yaml exec -T app nginx -t
curl.exe -I http://localhost:8080/
```

Skrip membangun Flutter dari `Docker/portfolio` dengan base href `/`. Hasil di `Docker/dist` disalin ke image Nginx stable. Docker tidak menerima source Dart dalam build context. Tidak ada database atau volume yang diperlukan. Akses dibatasi ke komputer lokal. Gunakan `set PORT=8081` sebelum menjalankan skrip bila port 8080 terpakai.

Setelah mengedit konten atau aset, ulangi `Docker\run.cmd`. Untuk build image tanpa cache setelah hasil Flutter siap, jalankan perintah berikut.

```cmd
docker compose -f Docker\compose.yaml build --no-cache
docker compose -f Docker\compose.yaml up -d --wait
```

Untuk menghentikannya, jalankan `docker compose -f Docker\compose.yaml down`. Jika container tidak sehat, periksa `docker compose -f Docker\compose.yaml logs app` dan keberadaan `Docker/dist/index.html`.

## Riwayat versi aplikasi

| Tanggal | Versi | Perubahan di `main` |
| --- | --- | --- |
| 17 Agustus 2026 | `1.0.0+1` | Versi awal portofolio Flutter, dipakai hingga commit kesembilan. |
| 21 Desember 2026 | `1.1.0+2` | Pembaruan profil, Resume, CV, dan beranda. Galeri FSMS dan Digital Ramp Checklist mendukung perbesaran gambar. |
| 22 Desember 2026 | `1.1.1+3` | Memperbarui banner GA_FLY, galeri, dan profil. Menyempurnakan desain Resume dan CV dengan logo perusahaan dan 18 keahlian berlevel Menengah. Menghapus Bun.js dan memperjelas unit kerja OCC, Line Station Management, serta Performance Station Control Center. Menampilkan versi pada footer. |
| 25 Desember 2026 | `1.1.2+4` | Memperbarui judul beranda dan profil serta menyelaraskan jabatan dan unit kerja di website, Resume, dan CV. |
| 25 Desember 2026 | `1.1.3+5` | Memperbarui deskripsi beranda tentang transformasi digital dan efisiensi operasional. Menambahkan gambar sayap pesawat di atas awan pada header Resume dan CV. |

[Lihat rincian perubahan per commit](../README.md#riwayat-versi).
