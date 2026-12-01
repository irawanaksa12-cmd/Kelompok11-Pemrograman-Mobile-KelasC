# 05. Flowchart Sistem Keseluruhan

```mermaid
flowchart TD
 A([Mulai]) --> B[Buka aplikasi]
 B --> C[Splash Screen]
 C --> D[Login / Registrasi]
 D --> E{Autentikasi berhasil?}
 E -- Tidak --> F[Tampilkan pesan kesalahan]
 F --> D
 E -- Ya --> G[Ambil role pengguna]
 G --> H{Role?}
 H -- Mahasiswa --> I[Dashboard Mahasiswa]
 I --> J{Pilih menu}
 J -- Buat laporan --> K[Isi detail, foto, lokasi]
 K --> L{Valid?}
 L -- Tidak --> K
 L -- Ya --> M[Simpan laporan: Menunggu]
 M --> N[Notifikasi penerimaan]
 J -- Riwayat --> O[Lihat laporan sendiri]
 J -- Notifikasi --> P[Lihat notifikasi]
 J -- Profil --> Q[Profil mahasiswa]
 H -- Admin --> R[Dashboard Admin]
 R --> S{Pilih menu}
 S -- Semua laporan --> T[Pilih dan periksa laporan]
 T --> U[Update status dan catatan]
 U --> V[Simpan status + riwayat]
 V --> W[Kirim notifikasi ke mahasiswa]
 S -- Riwayat --> X[Lihat laporan ditangani]
 S -- Notifikasi --> P
 S -- Profil --> Y[Profil admin]
 N --> Z([Selesai / kembali ke dashboard])
 O --> Z
 P --> Z
 Q --> Z
 W --> Z
 X --> Z
 Y --> Z
```

## Penjelasan alur

Sistem dimulai dari autentikasi. Setelah akun dikenali, sistem mengarahkan pengguna ke dashboard sesuai role. Mahasiswa dapat membuat laporan atau memantau laporan sebelumnya. Admin memeriksa laporan yang masuk dan mencatat keputusan penanganan. Perubahan status menghasilkan notifikasi kepada mahasiswa. Alur berakhir ketika laporan berstatus Selesai atau Ditolak, tetapi data tetap dapat dilihat pada riwayat.
