# Wisata Sumatera Utara

Tugas Rutin 6 - Pemrograman Mobile

## Identitas

- **Nama:** Andly Sofian Hasugian
- **NIM:** 4243250044
- **Kelas:** PSIK24C

## Tentang Aplikasi

Aplikasi panduan wisata Sumatera Utara yang menampilkan informasi destinasi alam, sejarah, religi, dan budaya. Pengguna dapat melihat daftar destinasi, membuka halaman detail berisi lokasi, informasi tiket, dan deskripsi, serta melihat halaman Tentang.

Destinasi yang tersedia: Danau Toba, Bukit Lawang, Berastagi, Istana Maimun, Air Terjun Sipiso-piso, Masjid Raya Al-Mashun, dan Desa Tomok. Harga tiket yang ditampilkan merupakan data contoh.

Aplikasi dibuat dengan Flutter, `material_ui`, dan `go_router`.

Rute:

- `/` - daftar destinasi
- `/destinasi/:id` - detail destinasi
- `/tentang` - informasi aplikasi

## Tangkapan Layar

### Ponsel

| Daftar destinasi | Detail destinasi |
|---|---|
| ![Daftar destinasi pada ponsel](screenshots/ponsel-daftar.png) | ![Detail destinasi pada ponsel](screenshots/ponsel-detail.png) |

### Layar lebar

| Daftar destinasi | Detail destinasi |
|---|---|
| ![Daftar destinasi pada layar lebar](screenshots/layar-lebar-daftar.png) | ![Detail destinasi pada layar lebar](screenshots/layar-lebar-detail.png) |

## Tampilan Responsif

Navigasi menggunakan `NavigationBar` pada layar dengan lebar di bawah 840 dp dan beralih ke `NavigationRail` mulai dari 840 dp. Ukuran jendela dibaca dengan `MediaQuery.sizeOf` karena pilihan navigasi berlaku untuk keseluruhan aplikasi.

Jumlah kolom daftar destinasi menyesuaikan lebar ruang yang tersedia melalui `LayoutBuilder`: 2 kolom jika lebarnya di bawah 600 dp, 3 kolom di bawah 900 dp, 4 kolom di bawah 1200 dp, dan 5 kolom mulai dari 1200 dp. Pengukuran mengikuti ruang grid yang tersedia, termasuk setelah ruang untuk rail navigasi diperhitungkan.

Pada halaman detail, gambar dan informasi ditampilkan bertumpuk jika lebarnya di bawah 700 dp, dan berdampingan jika lebarnya 700 dp atau lebih. Konten yang dapat melebihi tinggi layar dapat digulir; teks panjang dibatasi agar tidak menyebabkan overflow.

## Menjalankan Aplikasi

Pastikan Flutter SDK sudah terpasang, lalu jalankan:

```bash
flutter pub get
flutter run
```

Jalankan pengujian dengan:

```bash
flutter test
```
