# 11. Daftar Halaman Prototype UI/UX

| No. | Halaman | Role | Elemen utama | Interaksi prototype |
|---:|---|---|---|---|
| 1 | Splash Screen | Umum | Identitas aplikasi dan tombol Mulai | Masuk ke login |
| 2 | Login | Umum | Email, password, tombol mahasiswa/admin demo | Masuk ke dashboard sesuai role demo |
| 3 | Registrasi | Mahasiswa | Nama, NIM, email, password | Simulasi daftar dan kembali ke login |
| 4 | Dashboard Mahasiswa | Mahasiswa | Sapaan, CTA buat laporan, ringkasan, laporan terbaru | Buka form, riwayat, notifikasi |
| 5 | Form Tambah Laporan | Mahasiswa | Judul, kategori, lokasi, foto, deskripsi | Validasi dan tambah laporan dummy |
| 6 | Pilih Lokasi pada Peta | Mahasiswa | Area mockup peta dan pilihan titik | Mengembalikan label lokasi ke form |
| 7 | Upload Foto | Mahasiswa | Area tambah foto | Simulasi foto terpasang melalui toggle |
| 8 | Riwayat Laporan | Mahasiswa | Daftar laporan milik pengguna dan badge status | Buka detail |
| 9 | Detail Laporan | Mahasiswa/Admin | Informasi laporan, foto dummy, lokasi, status, catatan | Admin dapat membuka update status |
| 10 | Profil Pengguna | Mahasiswa | Nama, email, NIM, institusi, versi | Keluar |
| 11 | Notifikasi | Mahasiswa/Admin | Daftar notifikasi contoh | Melihat informasi status |
| 12 | Login Admin | Admin | Menggunakan halaman login dengan pilihan Admin Demo | Masuk dashboard admin |
| 13 | Dashboard Admin | Admin | Statistik semua laporan dan daftar terbaru | Buka laporan dan riwayat penanganan |
| 14 | Daftar Semua Laporan | Admin | Semua laporan dan status | Buka detail laporan |
| 15 | Form Update Status | Admin | Dropdown status dan catatan | Simpan perubahan pada state lokal |
| 16 | Riwayat Penanganan | Admin | Daftar laporan Selesai/Ditolak | Buka detail |
| 17 | Profil Admin | Admin | Identitas admin dan role | Keluar |

## Catatan desain

- Warna utama navy `#173B66` dan biru `#2878C8`.
- Latar halaman abu-abu sangat terang `#F5F7FA`, dengan card putih.
- Sudut card dan field membulat, dengan jarak antarbagian konsisten.
- Status dibedakan dengan warna: Menunggu (amber), Diproses (biru), Selesai (hijau), Ditolak (merah).
- Navigasi bawah memiliki Beranda, Laporan, Notifikasi, dan Profil. Isi menu Laporan mengikuti role.
- Prototype menggunakan data dummy dan tidak mengakses akun kampus.
