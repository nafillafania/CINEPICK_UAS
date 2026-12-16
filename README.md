# CinePick

CinePick adalah aplikasi mobile berbasis Flutter yang digunakan untuk mencari, menjelajahi, dan memperoleh informasi mengenai film serta aktor. Aplikasi ini memanfaatkan TMDB API untuk mengambil dan menampilkan data kepada pengguna.

## Fitur Utama

### Fitur dari UTS

- Menampilkan daftar film populer.
- Mencari film berdasarkan judul.
- Menjelajahi film berdasarkan genre.
- Menampilkan detail film, termasuk sinopsis, rating, tanggal rilis, dan genre.
- Menampilkan daftar pemeran film.
- Menampilkan rekomendasi film serupa.
- Menyimpan dan menghapus film favorit.

### Pengembangan Fitur UAS

Pada versi UAS, CinePick dikembangkan dengan menambahkan tiga fitur baru untuk melengkapi fitur yang telah dibuat pada versi UTS.

#### 1. Aktor

Fitur ini memungkinkan pengguna melihat daftar aktor populer, membuka halaman detail aktor, membaca biografi, serta melihat daftar film dan serial yang pernah dibintangi. Data aktor diperoleh melalui TMDB API secara asynchronous dengan penanganan loading, error, dan data berhasil dimuat.

#### 2. Rating Tertinggi

Fitur ini menampilkan daftar film dengan rating tertinggi berdasarkan data dari TMDB API. Pengguna dapat menjelajahi film-film dengan penilaian tinggi dan melihat informasi detail film.

#### 3. Daftar Tontonan

Fitur ini memungkinkan pengguna mengelola daftar film yang ingin ditonton. Pengguna juga dapat mengubah status film menjadi sudah ditonton atau belum ditonton. Data daftar tontonan disimpan secara lokal menggunakan shared_preferences.


## Teknologi dan Package

- **Flutter** — framework untuk pengembangan aplikasi mobile.
- **Dart** — bahasa pemrograman aplikasi.
- **TMDB API** — sumber data informasi film dan aktor.
- **http** — mengirim permintaan HTTP ke API.
- **shared_preferences** — menyimpan data favorit dan daftar tontonan secara lokal.
- **cupertino_icons** — menyediakan ikon bergaya iOS.

## Persyaratan

- Flutter SDK dan Dart SDK.
- Visual Studio Code atau editor lain yang mendukung Flutter.
- Koneksi internet.
- TMDB API Read Access Token.

## Cara Menjalankan Aplikasi

1. Clone repository ini melalui terminal:

   ```bash
   git clone https://github.com/nafillafania/CINEPICK_UAS.git
   ```

2. Masuk ke folder project:

   ```bash
   cd CINEPICK_UAS
   ```

3. Unduh package yang dibutuhkan:

   ```bash
   flutter pub get
   ```

4. Buat file `secrets.json` di folder utama project dengan format:

   ```json
   {
     "TMDB_ACCESS_TOKEN": "YOUR_TMDB_ACCESS_TOKEN"
   }
   ```

5. Jalankan aplikasi menggunakan emulator atau perangkat yang terhubung:

   ```bash
   flutter run --dart-define-from-file=secrets.json
   ```

**Catatan:** File `secrets.json` tidak disertakan dalam repository untuk menjaga keamanan API token. Pengguna perlu menggunakan TMDB Access Token milik sendiri.

## Sumber Data

Data film dan aktor diperoleh melalui [The Movie Database (TMDB) API](https://developer.themoviedb.org/docs).
