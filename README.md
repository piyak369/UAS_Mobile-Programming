# 🛍️ Katalog Produk Flutter – Toko ThreeA

Aplikasi katalog produk berbasis Flutter untuk toko **ThreeA** yang mengambil data dari [DummyJSON API](https://dummyjson.com/products?limit=100). Proyek ini dibuat untuk memenuhi tugas Ujian Akhir Semester (UAS) mata kuliah Mobile Programming, sebagai pengembangan dari aplikasi pada tugas Ujian Tengah Semester (UTS).

## 📖 Deskripsi Proyek

Katalog produk adalah daftar produk yang memuat informasi penting seperti nama, gambar, harga, kategori, rating, dan deskripsi, sehingga calon pembeli dapat mengenali dan membandingkan produk sebelum membeli. Aplikasi ini merupakan katalog produk digital untuk toko ThreeA yang dapat diakses melalui perangkat mobile.

Pada **UTS**, aplikasi hanya berfungsi sebagai katalog yang dapat dibaca: pengguna dapat melihat daftar produk, mencari, mengurutkan harga, dan membuka detail produk. Pada **UAS**, aplikasi dikembangkan menjadi alur belanja yang utuh: pengguna dapat menandai produk favorit, memasukkan produk ke keranjang, mengisi profil, melakukan checkout, menerima struk pembelian yang dapat disimpan sebagai JPG atau PDF, serta membuka kembali riwayat pesanan.

## ✨ Fitur Aplikasi

### Fitur dari UTS (tetap dipertahankan)

- **Daftar Produk** — menampilkan produk dari API dalam grid dua kolom berisi gambar, judul, harga, dan rating.
- **Pencarian Produk** — menyaring produk berdasarkan kata kunci pada judul.
- **Pengurutan Harga** — mengurutkan produk dari harga terendah atau tertinggi.
- **Detail Produk** — menampilkan gambar, harga, kategori, rating, dan deskripsi lengkap.
- **Memuat Ulang Data** — mengambil kembali data produk melalui tombol refresh.
- **Penanganan Loading dan Error** — menampilkan indikator loading, pesan error beserta tombol Try Again.
- **Penanganan Hasil Pencarian Kosong** — menampilkan pesan *No products found*.

### Fitur dan halaman baru pada UAS

| No | Fitur | Halaman | Keterangan |
| --- | --- | --- | --- |
| 1 | Filter kategori | Halaman utama | Chip kategori dibuat otomatis dari data API |
| 2 | Favorit | Halaman utama, Detail, Favorites | Ikon hati menandai produk, tersimpan di perangkat |
| 3 | Keranjang belanja | Detail, Cart | Tambah, kurangi, hapus item, dan hitung total harga |
| 4 | Profil pengguna | Profile | Nama, email, telepon, alamat. Nama wajib diisi karena dicetak pada struk |
| 5 | Checkout | Cart | Dialog konfirmasi. Jika profil kosong, pengguna diarahkan ke halaman Profile |
| 6 | Struk pembelian | Receipt | Nomor invoice `INV-yyyyMMdd-0001`, tanggal, nama pembeli, daftar barang, total |
| 7 | Simpan dan bagikan struk | Receipt | Simpan sebagai JPG (galeri) atau PDF, dan bagikan lewat menu Share |
| 8 | Riwayat pesanan | My Orders | Struk lama dapat dibuka dan disimpan kembali |
| 9 | Menu samping (drawer) | Halaman utama | Header akun, menu My Profile dan My Orders |
| 10 | Notifikasi lokal | Seluruh aplikasi | Muncul saat produk masuk favorit, masuk keranjang, dan pesanan dibuat. Dapat dinyalakan atau dimatikan |
| 11 | Badge jumlah | Halaman utama | Jumlah favorit dan isi keranjang tampil pada ikon |
| 12 | Penyimpanan lokal | Seluruh aplikasi | Favorit, keranjang, profil, riwayat pesanan, dan pengaturan notifikasi tidak hilang saat aplikasi ditutup |

## 🛠️ Teknologi yang Digunakan

| Teknologi | Kegunaan |
| --- | --- |
| Flutter | Framework pengembangan aplikasi mobile |
| Dart | Bahasa pemrograman aplikasi |
| Material Design 3 | Desain antarmuka (warna aksen indigo) |
| `http` | Mengirim permintaan HTTP ke API |
| `dart:convert` | Mengolah data JSON |
| `shared_preferences` | Menyimpan favorit, keranjang, profil, pesanan, dan pengaturan |
| `flutter_local_notifications` | Menampilkan notifikasi lokal |
| `intl` | Format tanggal dan nomor invoice |
| `pdf` | Membuat berkas PDF dari struk |
| `image` (versi 4.5.4) | Mengubah gambar struk menjadi JPG |
| `gal` | Menyimpan JPG ke galeri perangkat |
| `path_provider` | Mendapatkan folder sementara dan Downloads |
| `share_plus` (versi 10.1.4) | Membuka menu bagikan sistem |
| `ChangeNotifier` + `ListenableBuilder` | Pengelolaan state bersama (`AppState`) |
| DummyJSON API | Menyediakan data produk |
| Android Studio | Editor kode dan menjalankan aplikasi |

> Versi package `image` dan `share_plus` dikunci pada `pubspec.yaml`. Versi `image` terbaru menyebabkan galat kompilasi `decodeLazy isn't defined for the type 'ZLibDecoder'`, sehingga dipakai versi 4.5.4.

## 🌐 Sumber Data API

Aplikasi menggunakan endpoint berikut untuk mengambil data produk:

```
https://dummyjson.com/products?limit=100
```

API menyediakan data produk dalam format JSON. Atribut yang dipakai: `id`, `title`, `description`, `category`, `price`, `rating`, dan `thumbnail`. Pengembangan UAS tidak menambah endpoint baru.

Data milik pengguna (favorit, keranjang, profil, riwayat pesanan, dan pengaturan notifikasi) disimpan di perangkat dengan `shared_preferences` dalam bentuk teks JSON. Aplikasi tidak memakai database server.

## 📂 Struktur Proyek

```
UAS_Mobile-Programming/
├── android/
├── lib/
│   ├── main.dart                        # titik masuk, tema, halaman utama (katalog)
│   ├── models/
│   │   ├── product.dart                 # model produk (fromJson, toJson)
│   │   ├── cart_item.dart               # item keranjang
│   │   ├── user_profile.dart            # data profil pembeli
│   │   └── order.dart                   # pesanan dan dasar struk
│   ├── services/
│   │   ├── product_service.dart         # request HTTP ke DummyJSON API
│   │   ├── app_state.dart               # state favorit, keranjang, profil, pesanan
│   │   ├── notification_service.dart    # notifikasi lokal
│   │   └── receipt_export_service.dart  # simpan struk JPG dan PDF
│   └── pages/
│       ├── product_detail_page.dart     # detail produk
│       ├── favorites_page.dart          # daftar favorit
│       ├── cart_page.dart               # keranjang dan checkout
│       ├── profile_page.dart            # profil pembeli
│       ├── orders_page.dart             # riwayat pesanan
│       ├── receipt_page.dart            # struk pembelian
│       ├── app_drawer.dart              # menu samping
│       ├── main_shell.dart              # percobaan navigasi bawah (tidak dipakai)
│       └── product_page.dart            # percobaan halaman utama navigasi bawah (tidak dipakai)
├── test/
├── README.md
├── pubspec.yaml
└── pubspec.lock
```

Keterangan:

- `android/` — konfigurasi dan berkas pendukung platform Android.
- `lib/` — kode sumber utama aplikasi Flutter, dikelompokkan menjadi `models`, `services`, dan `pages`.
- `lib/pages/main_shell.dart` dan `lib/pages/product_page.dart` — sisa percobaan antarmuka dengan navigasi bawah. Keduanya tidak dipanggil dari `main.dart`; halaman utama yang aktif adalah `ProductPage` di `main.dart`.
- `test/` — berkas pengujian aplikasi.
- `README.md` — dokumentasi proyek.
- `pubspec.yaml` — konfigurasi proyek dan dependensi.
- `pubspec.lock` — catatan versi dependensi yang digunakan.

## ⚙️ Persyaratan

Sebelum menjalankan aplikasi, pastikan perangkat pengembangan sudah memiliki:

- Flutter SDK (Dart SDK ^3.13 atau sesuai versi Flutter).
- Android Studio atau editor Flutter lainnya.
- Android Emulator atau perangkat Android (Android 13 ke atas untuk izin notifikasi).
- Koneksi internet untuk mengambil data dari API.

## 🚀 Cara Menjalankan Aplikasi

1. Clone repository:

   ```bash
   git clone https://github.com/piyak369/UAS_Mobile-Programming.git
   ```

2. Masuk ke direktori proyek:

   ```bash
   cd UAS_Mobile-Programming
   ```

3. Unduh dependensi:

   ```bash
   flutter pub get
   ```

4. Periksa konfigurasi Flutter:

   ```bash
   flutter doctor
   ```

5. Jalankan aplikasi pada emulator atau perangkat yang terhubung:

   ```bash
   flutter run
   ```

6. (Opsional) Buat berkas APK:

   ```bash
   flutter build apk --release
   ```

   Hasilnya ada di `build/app/outputs/flutter-apk/app-release.apk`.

Pastikan perangkat memiliki akses internet agar aplikasi dapat mengambil data produk dari API. Saat pertama kali dibuka, aplikasi meminta izin untuk mengirim notifikasi.

### 🔐 Izin Android

| Izin | Kegunaan |
| --- | --- |
| `INTERNET` | Memuat data dan gambar produk |
| `POST_NOTIFICATIONS` | Menampilkan notifikasi pada Android 13 ke atas |
| `WRITE_EXTERNAL_STORAGE` (maks. SDK 28) | Menyimpan gambar struk pada Android 9 ke bawah |

## 🧭 Alur Penggunaan

1. Pengguna melihat katalog, lalu mencari, menyaring kategori, atau mengurutkan harga.
2. Pengguna membuka detail produk, menandai favorit, atau menekan **Add to Cart**.
3. Pengguna membuka **Cart**, mengatur jumlah item, lalu menekan **Checkout**.
4. Jika nama profil belum diisi, muncul dialog **Profile Required** dan pengguna mengisi halaman **Profile**.
5. Setelah konfirmasi, pesanan dibuat dan halaman **Receipt** terbuka.
6. Struk disimpan sebagai JPG atau PDF, atau dibagikan, dan pesanan tersimpan di **My Orders**.

## 🧪 Pengujian Aplikasi

Pengujian dilakukan langsung pada perangkat HP Samsung A15 dengan metode black box.

### Pengujian fungsi UTS

| No. | Skenario Pengujian | Hasil yang Diharapkan |
| --- | --- | --- |
| 1 | Membuka aplikasi | Daftar produk ditampilkan |
| 2 | Mencari produk | Produk sesuai kata kunci ditampilkan |
| 3 | Mengurutkan harga terendah | Produk diurutkan dari harga terendah |
| 4 | Mengurutkan harga tertinggi | Produk diurutkan dari harga tertinggi |
| 5 | Memilih produk | Halaman detail produk terbuka |
| 6 | Memuat ulang data | Aplikasi mengambil data kembali |
| 7 | Mencari produk yang tidak tersedia | Pesan *No products found* ditampilkan |
| 8 | Koneksi internet bermasalah | Pesan error dan tombol Try Again ditampilkan |

### Pengujian fitur UAS (ringkasan)

| No. | Skenario Pengujian | Hasil yang Diharapkan |
| --- | --- | --- |
| 1 | Filter kategori | Grid hanya berisi produk kategori terpilih |
| 2 | Tambah dan hapus favorit | Ikon hati dan badge berubah, daftar Favorites diperbarui |
| 3 | Add to Cart dan ubah jumlah | Badge keranjang, jumlah, dan total harga ikut berubah |
| 4 | Simpan profil | Profil tersimpan dan tampil pada header drawer |
| 5 | Checkout tanpa profil | Dialog Profile Required muncul dan mengarah ke halaman Profile |
| 6 | Checkout berhasil | Halaman Receipt terbuka, keranjang kosong, notifikasi muncul |
| 7 | Simpan struk JPG dan PDF | Gambar tersimpan di galeri, PDF tersimpan dan dapat dibagikan |
| 8 | Riwayat pesanan | Struk lama dapat dibuka dari My Orders |
| 9 | Izin dan saklar notifikasi | Izin diminta saat pertama dibuka, notifikasi dapat dimatikan dan dinyalakan |
| 10 | Data tersimpan permanen | Data tetap ada setelah aplikasi ditutup dan dibuka kembali |

Daftar lengkap skenario beserta hasilnya ada pada laporan.

## 🖼️ Tangkapan Layar

Tangkapan layar halaman utama, detail produk, Favorites, Cart, Profile, Receipt, My Orders, dan notifikasi tersedia pada laporan UAS (Bab II, subbab 2.2.4).

## 🎯 Tujuan Pembelajaran

Proyek ini bertujuan untuk menerapkan konsep pengembangan aplikasi mobile menggunakan Flutter, meliputi:

- Pembuatan antarmuka aplikasi dengan Material Design 3.
- Pengambilan data dari REST API dan pengolahan respons JSON.
- Asynchronous programming dengan `async`, `await`, dan `FutureBuilder`.
- Navigasi antarhalaman dengan `Navigator.push` dan `Navigator.pop`.
- Pengelolaan state bersama dengan `ChangeNotifier` dan `ListenableBuilder`.
- Penyimpanan data lokal dengan `shared_preferences`.
- Pemanfaatan notifikasi lokal.
- Pembuatan dan penyimpanan berkas JPG dan PDF.
- Penanganan kondisi loading, error, dan data kosong.
- Pengujian fungsi aplikasi.

## 👩‍💻 Identitas Pengembang

- **Nama:** Tria Nur Hidayah
- **NIM:** 240605110250
- **Kelas:** Mobile Programming Praktikum A / Kelas C
- **Program Studi:** Teknik Informatika
- **Fakultas:** Sains dan Teknologi
- **Perguruan Tinggi:** UIN Maulana Malik Ibrahim Malang
- **Mata Kuliah:** Mobile Programming
- **Dosen Pengampu:** A'la Syauqi, M.Kom
- **Jenis Tugas:** Ujian Akhir Semester (UAS)

## 📝 Penutup

Proyek Katalog Produk Flutter untuk toko ThreeA merupakan implementasi pembelajaran pengembangan aplikasi mobile yang mengintegrasikan antarmuka Flutter dengan data dari API, pengelolaan state, penyimpanan lokal, notifikasi, dan pembuatan struk. Diharapkan proyek ini dapat membantu memahami proses pengembangan aplikasi yang mampu menampilkan, menyimpan, dan mengelola data secara dinamis.
