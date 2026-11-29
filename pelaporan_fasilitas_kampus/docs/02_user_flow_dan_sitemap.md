# 02. User Flow dan Sitemap

## 2.1 User flow mahasiswa

```mermaid
flowchart TD
 A[Buka aplikasi] --> B[Splash Screen]
 B --> C[Login / Registrasi]
 C --> D{Autentikasi berhasil?}
 D -- Tidak --> C
 D -- Ya --> E{Role akun}
 E -- Mahasiswa --> F[Dashboard Mahasiswa]
 F --> G[Buat Laporan]
 G --> H[Isi judul, kategori, deskripsi]
 H --> I[Tambah foto]
 I --> J[Pilih lokasi pada peta]
 J --> K[Pratinjau dan kirim]
 K --> L[Status Menunggu]
 F --> M[Riwayat Laporan]
 M --> N[Detail dan Status]
 L --> O[Notifikasi status]
 O --> N
 F --> P[Profil]
```

## 2.2 User flow admin

```mermaid
flowchart TD
 A[Buka aplikasi] --> B[Login Admin]
 B --> C{Akun admin valid?}
 C -- Tidak --> B
 C -- Ya --> D[Dashboard Admin]
 D --> E[Daftar Semua Laporan]
 E --> F[Detail Laporan]
 F --> G[Periksa deskripsi, foto, lokasi]
 G --> H[Form Update Status]
 H --> I{Status baru}
 I --> J[Menunggu / Diproses / Selesai / Ditolak]
 J --> K[Isi catatan penanganan]
 K --> L[Simpan perubahan]
 L --> M[Riwayat penanganan]
 L --> N[Notifikasi ke mahasiswa]
 D --> O[Profil Admin]
```

## 2.3 Sitemap mahasiswa

```text
Splash Screen
└── Autentikasi
    ├── Login
    └── Registrasi
        └── Dashboard Mahasiswa
            ├── Buat Laporan
            │   ├── Form Laporan
            │   ├── Upload Foto
            │   └── Pilih Lokasi (Peta)
            ├── Riwayat Laporan
            │   └── Detail Laporan
            ├── Notifikasi
            └── Profil Pengguna
```

## 2.4 Sitemap admin

```text
Splash Screen
└── Login Admin
    └── Dashboard Admin
        ├── Semua Laporan
        │   └── Detail Laporan
        │       └── Update Status + Catatan
        ├── Riwayat Penanganan
        ├── Notifikasi
        └── Profil Admin
```

## 2.5 Navigasi utama

Navigasi bawah prototype terdiri dari Beranda, Laporan, Notifikasi, dan Profil. Pada mahasiswa, menu Laporan menampilkan laporan milik pengguna. Pada admin, menu Laporan menampilkan seluruh laporan. Riwayat penanganan admin dapat dibuka dari dashboard admin.
