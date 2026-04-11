# FindFe Apps

FindFe adalah aplikasi mobile berbasis Flutter yang dirancang untuk membantu pengguna menemukan mitra kopi, mengelola data produk kopi, dan mengakses informasi seputar dunia kopi dalam satu aplikasi.

Proyek ini dibuat untuk menjawab kebutuhan pencarian mitra dan bahan baku kopi secara lebih cepat, praktis, dan terorganisasi.

![Logo FindFe](images/LOGO.png)

## Gambaran Singkat

FindFe menggabungkan beberapa kebutuhan utama dalam ekosistem kopi:

- autentikasi pengguna dengan email/password dan Google
- pengelolaan data kopi
- pengelolaan data mitra
- integrasi lokasi dan peta
- artikel dan konten edukasi seputar kopi
- profil pengguna

## Fitur Utama

- Login dan registrasi menggunakan Firebase Authentication
- Login dengan akun Google
- CRUD data kopi dengan penyimpanan gambar ke Firebase Storage
- CRUD data mitra kopi dengan informasi toko, produk, jam buka, dan lokasi
- Integrasi lokasi pengguna menggunakan `geolocator`
- Tampilan peta menggunakan `flutter_map`
- Halaman artikel dan informasi seputar kopi
- Halaman profil dan logout pengguna

## Teknologi yang Digunakan

- Flutter
- Dart
- Firebase Core
- Firebase Authentication
- Cloud Firestore
- Firebase Storage
- Google Sign-In
- Geolocator
- Flutter Map
- HTTP

## Struktur Folder

Berikut beberapa folder utama yang digunakan:

- `lib/view` untuk alur utama seperti splash, login, register, dan home
- `lib/auth` untuk service autentikasi serta service data kopi dan mitra
- `lib/crud` untuk halaman tambah, lihat, edit, dan hapus data kopi
- `lib/mitra` untuk tampilan dan pengelolaan data mitra
- `lib/admin` untuk tampilan admin terkait data mitra
- `lib/location` untuk fitur lokasi pengguna
- `lib/listartikel` dan `lib/Artikel` untuk artikel serta detail konten kopi
- `lib/profile` untuk profil pengguna
- `lib/shared` untuk widget dan helper yang dipakai bersama
- `images` untuk aset gambar aplikasi

## Tampilan Aplikasi

![UI FindFe](images/ui.png)

## Cara Menjalankan Proyek

### 1. Clone repository

```bash
git clone <url-repository>
cd AplikasiCariMitraKopi-main
```

### 2. Install dependency

```bash
flutter pub get
```

### 3. Pastikan konfigurasi Firebase tersedia

Proyek ini menggunakan Firebase. Untuk Android, file konfigurasi sudah mengacu pada:

```text
android/app/google-services.json
```

Selain itu, inisialisasi Firebase dilakukan melalui:

```text
lib/firebase_options.dart
```

Jika ingin menjalankan di environment Firebase yang berbeda, sesuaikan konfigurasi Firebase sesuai proyek Anda.

### 4. Jalankan aplikasi

```bash
flutter run
```

## Requirement

- Dart SDK `>=3.8.0 <4.0.0`
- Flutter SDK `>=3.41.0`

## Catatan

- Nama package Flutter pada proyek ini masih menggunakan identifier internal `server_coba`.
- Fokus utama aplikasi saat ini adalah pengelolaan data kopi, pencarian mitra, dan informasi seputar kopi.
- Beberapa fitur menggunakan layanan Firebase, jadi aplikasi membutuhkan konfigurasi project Firebase yang valid agar berjalan penuh.

## Dokumentasi Flutter

Jika baru mulai dengan Flutter, dokumentasi resmi bisa dilihat di:

- [Flutter Documentation](https://docs.flutter.dev/)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Useful Flutter samples](https://docs.flutter.dev/cookbook)
