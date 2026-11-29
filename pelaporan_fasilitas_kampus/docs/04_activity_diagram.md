# 04. Activity Diagram

## 4.1 Proses login dan identifikasi role

```mermaid
flowchart TD
 A([Mulai]) --> B[Masukkan email dan password]
 B --> C[Validasi autentikasi]
 C --> D{Kredensial valid?}
 D -- Tidak --> E[Tampilkan pesan gagal]
 E --> B
 D -- Ya --> F[Ambil data profil dan role]
 F --> G{Role pengguna}
 G -- Mahasiswa --> H[Dashboard Mahasiswa]
 G -- Admin --> I[Dashboard Admin]
 H --> J([Selesai])
 I --> J
```

## 4.2 Proses mahasiswa membuat laporan

```mermaid
flowchart TD
 A([Mulai]) --> B[Buka form laporan]
 B --> C[Isi judul, kategori, deskripsi]
 C --> D[Pilih/tambah foto]
 D --> E[Pilih lokasi pada peta]
 E --> F[Validasi form]
 F --> G{Data lengkap?}
 G -- Tidak --> H[Tampilkan validasi]
 H --> C
 G -- Ya --> I[Simpan laporan dengan status Menunggu]
 I --> J[Buat notifikasi laporan diterima]
 J --> K[Tampilkan konfirmasi]
 K --> L([Selesai])
```

## 4.3 Proses admin memproses laporan

```mermaid
flowchart TD
 A([Mulai]) --> B[Admin membuka daftar laporan]
 B --> C[Pilih laporan]
 C --> D[Periksa deskripsi, foto, lokasi]
 D --> E[Masukkan status dan catatan]
 E --> F{Data perubahan valid?}
 F -- Tidak --> E
 F -- Ya --> G[Simpan status terbaru]
 G --> H[Simpan riwayat penanganan]
 H --> I[Kirim notifikasi kepada pelapor]
 I --> J([Selesai])
```

## 4.4 Perubahan status dan notifikasi

```mermaid
flowchart TD
 A[Admin mengubah status] --> B[Validasi role admin]
 B --> C{Admin berwenang?}
 C -- Tidak --> D[Tolak perubahan]
 C -- Ya --> E[Update dokumen laporan]
 E --> F[Tambah dokumen riwayat]
 F --> G[Buat dokumen notifikasi]
 G --> H[FCM mengirim push notification]
 H --> I[Mahasiswa membuka notifikasi]
 I --> J[Lihat status terbaru]
```

Catatan: penyimpanan dan pengiriman FCM pada diagram merupakan rancangan implementasi; prototype sekarang hanya mengubah state lokal dan menampilkan contoh notifikasi.
