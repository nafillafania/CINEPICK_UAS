# CinePick

CinePick adalah aplikasi mobile berbasis Flutter untuk mencari, menjelajahi, dan memperoleh informasi film serta aktor. Aplikasi ini menggunakan TMDB API sebagai sumber data.

## Fitur Utama

- Menampilkan daftar film populer.
- Menampilkan film dengan rating tertinggi.
- Mencari film berdasarkan judul.
- Menjelajahi film berdasarkan genre.
- Menampilkan detail film, sinopsis, rating, tanggal rilis, dan genre.
- Menyimpan dan menghapus film favorit.
- Mengelola daftar tontonan.
- **Menampilkan daftar aktor populer.**
- **Menampilkan detail aktor, biografi, dan daftar film atau serial yang pernah dibintangi.**

## Teknologi dan Package

- Flutter
- Dart
- TMDB API
- http
- shared_preferences
- cupertino_icons

## Fitur Baru UAS

Fitur baru yang ditambahkan adalah halaman **Aktor**. Pengguna dapat melihat daftar aktor populer, membuka detail aktor, membaca biografi, serta melihat daftar film dan serial yang pernah dibintangi.

Data aktor diperoleh melalui TMDB API secara asynchronous menggunakan FutureBuilder dengan penanganan loading, error, dan data berhasil dimuat.

## Persyaratan

- Flutter SDK dan Dart SDK.
- Visual Studio Code atau editor lain yang mendukung Flutter.
- Koneksi internet.
- TMDB API Read Access Token.

## Cara Menjalankan Aplikasi

1. Clone repository ini.
2. Masuk ke folder project.
3. Unduh package:

   ```bash
   flutter pub get
   ```

4. Buat file `secrets.json` di folder utama project dengan format:

   ```json
   {
     "TMDB_ACCESS_TOKEN": "YOUR_TMDB_ACCESS_TOKEN"
   }
   ```

5. Jalankan aplikasi:

   ```bash
   flutter run --dart-define-from-file=secrets.json
   ```

**Catatan:** File `secrets.json`