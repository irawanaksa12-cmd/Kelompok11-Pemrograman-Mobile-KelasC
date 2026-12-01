# 09. Role dan Authorization

## 9.1 Role

| Role | Identitas | Akses utama |
|---|---|---|
| `student` | Mahasiswa | Membuat laporan dan membaca laporan miliknya. |
| `admin` | Petugas/pengelola fasilitas | Membaca seluruh laporan dan memperbarui status/catatan. |

## 9.2 Matriks hak akses

| Aksi | Mahasiswa | Admin |
|---|:---:|:---:|
| Registrasi akun mahasiswa | Ya | Tidak melalui registrasi publik |
| Login/logout | Ya | Ya |
| Melihat dashboard sesuai role | Ya | Ya |
| Membuat laporan | Ya | Tidak diperlukan pada kebutuhan inti |
| Melihat semua laporan | Tidak | Ya |
| Melihat laporan sendiri | Ya | Ya |
| Mengubah laporan yang sudah dikirim | Tidak pada ruang lingkup awal | Tidak langsung; admin memperbarui status/catatan |
| Melihat foto dan lokasi laporan | Milik sendiri | Semua laporan |
| Mengubah status | Tidak | Ya |
| Menambah catatan penanganan | Tidak | Ya |
| Melihat riwayat penanganan | Laporan milik sendiri (read-only) | Semua laporan |
| Menerima notifikasi | Ya | Dapat menerima notifikasi sistem bila dibutuhkan |

## 9.3 Prinsip authorization

1. Authentication membuktikan identitas pengguna melalui Firebase Authentication.
2. Authorization menentukan izin berdasarkan role dan kepemilikan data.
3. Mahasiswa hanya dapat membuat laporan dengan `reporterId` sama dengan UID yang sedang login.
4. Mahasiswa hanya dapat membaca dokumen laporan dengan `reporterId` miliknya.
5. Admin dapat membaca seluruh laporan dan mengubah field status/catatan yang diizinkan.
6. Role admin harus diberikan oleh pengelola tepercaya, bukan dipilih oleh pengguna saat registrasi.
7. Validasi dilakukan di UI untuk pengalaman pengguna, tetapi aturan keamanan wajib ditegakkan di Firestore/Storage Rules atau server.

## 9.4 Contoh konseptual aturan akses

```text
users:
  read: pemilik dokumen atau admin
  create: akun terautentikasi; role default student
  update: pemilik hanya field profil terbatas; admin sesuai kebijakan

reports:
  create: authenticated dan reporterId == request.auth.uid
  read: reporter pemilik atau admin
  update: admin untuk status, adminNote, assignedAdminId, updatedAt
  delete: tidak tersedia dari aplikasi biasa

handlingHistories:
  read: pemilik laporan atau admin
  create: admin saja
  update/delete: tidak tersedia

notifications:
  read/update isRead: pemilik notifikasi
  create: server tepercaya/admin sesuai desain
```

Aturan di atas adalah deskripsi kebijakan, bukan file Firebase Security Rules siap produksi. Implementasi final perlu diuji dengan Firebase Emulator Suite.
