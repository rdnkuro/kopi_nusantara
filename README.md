1. Gambaran Umum

Kopi Nusantara adalah aplikasi mobile berbasis Flutter yang berfungsi sebagai menu digital sebuah kedai kopi. Aplikasi ini hanya punya satu halaman utama (single screen), jadi tidak ada navigasi antarhalaman. Pelanggan bisa melihat, mencari, dan memilih menu dengan cepat dari satu layar.

2. Tujuan
Menampilkan daftar menu kedai kopi dengan tampilan yang menarik dan mudah dibaca.
Mempermudah pengguna menemukan menu lewat pencarian dan filter.
Mendemonstrasikan penerapan widget dasar Flutter, state management, dan struktur kode yang rapi.
3. Fitur Utama
Fitur	Penjelasan
Header dan keranjang	Sapaan di bagian atas dan ikon keranjang dengan badge jumlah item.
Banner promo	Banner bergradien cokelat bertuliskan "Beli 2 Gratis 1".
Pencarian	Menyaring menu secara langsung berdasarkan nama atau deskripsi saat pengguna mengetik.
Filter kategori	Chip horizontal: Semua, Kopi, Non-Kopi, dan Makanan.
Daftar menu	Grid 2 kolom berisi 14 menu dummy. Tiap kartu menampilkan foto, rating, nama, deskripsi singkat, dan harga dalam format rupiah.
Favorit	Ikon hati di tiap kartu, ditambah tombol "Favorit (n)" untuk hanya menampilkan menu favorit.
Tambah ke keranjang	Tombol "+" menampilkan notifikasi snackbar dan menaikkan angka badge keranjang.
Tampilan kosong	Pesan "Menu tidak ditemukan" muncul bila hasil pencarian atau filter kosong.
Gambar cadangan	Jika foto gagal dimuat, kartu menampilkan placeholder berikon.
4. Desain Antarmuka
Warna: espresso (cokelat tua), mocha, caramel (aksen emas), dan cream (latar), sehingga suasananya hangat dan konsisten dengan tema kopi.
Bentuk: sudut membulat, bayangan tipis, dan spacing seragam.
Animasi: transisi halus pada chip kategori dan ikon favorit.
5. Widget Flutter yang Digunakan
Layout: Container, Row, Column, Stack, Positioned, Expanded, SizedBox, Padding.
Daftar: ListView (halaman utama dan chip kategori), GridView.builder (menu).
Konten: Image.network, Card, Text, Icon.
Interaksi: TextField, GestureDetector, InkWell, SnackBar.
6. Arsitektur dan State Management

Aplikasi memakai Clean Architecture yang disederhanakan dengan tiga lapisan:

Domain: entity CoffeeItem, kontrak CoffeeRepository, dan use case GetCoffeeMenu.
Data: DummyCoffeeDataSource (data dummy) dan CoffeeRepositoryImpl.
Presentation: HomePage, widget-widget terpisah, dan MenuProvider.

Arah dependensinya presentation → domain ← data. Setiap lapisan punya tanggung jawab sendiri (separation of concerns), jadi sumber data bisa diganti, misalnya ke API, tanpa mengubah UI.

State management memakai Provider (ChangeNotifier). MenuProvider menyimpan kata kunci pencarian, kategori terpilih, daftar favorit, mode filter favorit, dan jumlah keranjang. UI hanya dibangun ulang pada bagian yang berubah (context.select/watch).

7. Teknologi
Flutter (Dart 3), Material 3
Package: provider
Data: dummy lokal tanpa API atau database
Pengujian: unit test untuk pencarian, filter kategori, favorit, dan format rupiah
8. Kesimpulan

Kopi Nusantara memenuhi seluruh ketentuan soal: satu halaman, data dummy, widget layout dan list yang diminta, serta komponen interaktif. Dua nilai bonus juga diterapkan, yaitu struktur Clean Architecture dan Provider sebagai state management.
