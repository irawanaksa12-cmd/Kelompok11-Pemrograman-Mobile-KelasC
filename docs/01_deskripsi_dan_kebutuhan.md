# 01. Deskripsi Sistem dan Kebutuhan

## 1.1 Deskripsi

Pelaporan Fasilitas Kampus adalah aplikasi mobile Android untuk membantu mahasiswa menyampaikan laporan kerusakan fasilitas kampus secara terstruktur. Laporan berisi judul, kategori, deskripsi, foto, dan lokasi. Admin memeriksa laporan, mengubah status penanganan, dan menambahkan catatan.

## 1.2 Tujuan

1. Menyediakan kanal pelaporan fasilitas yang mudah diakses mahasiswa.
2. Membantu admin mengelola laporan dalam satu daftar terpusat.
3. Memberikan informasi perkembangan laporan kepada mahasiswa.
4. Menyediakan riwayat penanganan sebagai dokumentasi tindak lanjut.

## 1.3 Ruang lingkup

Termasuk: autentikasi (rancangan), dashboard mahasiswa/admin, pembuatan laporan, lampiran foto, penentuan lokasi, daftar dan detail laporan, perubahan status, catatan admin, notifikasi, profil, database, dan arsitektur.

Tidak termasuk pada tahap ini: backend aktif, konfigurasi Firebase, deployment, integrasi kamera/galeri, peta online aktif, serta pengiriman push notification nyata.

## 1.4 Aktor

| Aktor | Deskripsi |
|---|---|
| Mahasiswa | Membuat laporan, melihat laporan miliknya, memantau status, dan menerima notifikasi. |
| Admin | Melihat semua laporan, memeriksa bukti/lokasi, mengubah status, memberi catatan, dan melihat riwayat penanganan. |

## 1.5 Kebutuhan fungsional

| ID | Kebutuhan |
|---|---|
| FR-01 | Sistem menyediakan registrasi dan login mahasiswa. |
| FR-02 | Sistem mengidentifikasi role akun setelah autentikasi. |
| FR-03 | Mahasiswa dapat melihat dashboard dan ringkasan laporannya. |
| FR-04 | Mahasiswa dapat membuat laporan berisi judul, kategori, deskripsi, foto, dan lokasi. |
| FR-05 | Mahasiswa dapat memilih titik lokasi fasilitas melalui peta. |
| FR-06 | Mahasiswa dapat melihat daftar dan detail laporan miliknya. |
| FR-07 | Mahasiswa dapat memantau status Menunggu, Diproses, Selesai, atau Ditolak. |
| FR-08 | Sistem menampilkan notifikasi perubahan status. |
| FR-09 | Admin dapat melihat dashboard dan seluruh laporan. |
| FR-10 | Admin dapat melihat detail, foto, dan lokasi laporan. |
| FR-11 | Admin dapat mengubah status dan menambahkan catatan penanganan. |
| FR-12 | Admin dapat melihat laporan selesai/ditolak pada riwayat penanganan. |
| FR-13 | Pengguna dapat melihat profil dan keluar dari aplikasi. |

## 1.6 Kebutuhan nonfungsional

| ID | Kebutuhan |
|---|---|
| NFR-01 | Antarmuka mengutamakan tampilan mobile Android, sederhana, konsisten, dan mudah dipahami. |
| NFR-02 | Hak akses data harus dibatasi berdasarkan role dan kepemilikan laporan. |
| NFR-03 | Foto harus divalidasi jenis dan ukurannya sebelum diunggah pada implementasi. |
| NFR-04 | Komunikasi dengan layanan cloud harus menggunakan koneksi aman. |
| NFR-05 | Status dan catatan penanganan harus memiliki waktu pembaruan. |
| NFR-06 | Aplikasi perlu menampilkan kondisi loading, kosong, berhasil, dan gagal. |
| NFR-07 | Komponen UI dibuat reusable agar konsisten dan mudah dipelihara. |
| NFR-08 | Data lokasi disimpan sebagai koordinat dan label alamat/lokasi. |

## 1.7 Aturan bisnis

1. Satu laporan dibuat oleh satu mahasiswa.
2. Satu laporan memiliki satu kategori utama.
3. Status awal laporan adalah `Menunggu`.
4. Admin yang berwenang dapat mengubah status menjadi `Diproses`, `Selesai`, atau `Ditolak`.
5. Setiap perubahan status dicatat dalam riwayat penanganan.
6. Mahasiswa hanya dapat membaca laporan miliknya; admin dapat membaca seluruh laporan.
7. Notifikasi dibuat ketika laporan berhasil dikirim dan ketika status berubah.
8. Status `Selesai` menandakan penanganan dinyatakan selesai oleh admin.
