# 03. Use Case Diagram

```mermaid
flowchart LR
 M[Mahasiswa]
 A[Admin]
 subgraph S[Sistem Pelaporan Fasilitas Kampus]
  UC1((Registrasi))
  UC2((Login))
  UC3((Lihat Dashboard))
  UC4((Buat Laporan))
  UC5((Unggah Foto))
  UC6((Pilih Lokasi))
  UC7((Lihat Riwayat Laporan))
  UC8((Lihat Detail dan Status))
  UC9((Terima Notifikasi))
  UC10((Lihat Semua Laporan))
  UC11((Periksa Detail Laporan))
  UC12((Ubah Status))
  UC13((Tambah Catatan))
  UC14((Lihat Riwayat Penanganan))
  UC15((Kelola Profil))
  UC16((Logout))
 end
 M --- UC1
 M --- UC2
 M --- UC3
 M --- UC4
 M --- UC5
 M --- UC6
 M --- UC7
 M --- UC8
 M --- UC9
 M --- UC15
 M --- UC16
 A --- UC2
 A --- UC3
 A --- UC10
 A --- UC11
 A --- UC12
 A --- UC13
 A --- UC14
 A --- UC15
 A --- UC16
 UC4 -.->|include| UC5
 UC4 -.->|include| UC6
 UC12 -.->|include| UC13
```

## Ringkasan use case

| Aktor | Use case | Hasil |
|---|---|---|
| Mahasiswa | Registrasi/Login | Pengguna terautentikasi dan role dikenali. |
| Mahasiswa | Buat laporan | Laporan baru tersimpan dengan status Menunggu. |
| Mahasiswa | Unggah foto dan pilih lokasi | Bukti dan lokasi terlampir pada laporan. |
| Mahasiswa | Lihat riwayat/detail | Mahasiswa melihat laporan miliknya dan status terkini. |
| Mahasiswa | Terima notifikasi | Mahasiswa mengetahui perubahan status. |
| Admin | Login | Admin masuk ke area pengelolaan. |
| Admin | Lihat semua laporan | Admin memperoleh daftar laporan seluruh mahasiswa. |
| Admin | Periksa detail | Admin melihat bukti, lokasi, dan deskripsi. |
| Admin | Ubah status dan catatan | Penanganan diperbarui dan tercatat. |
| Admin | Riwayat penanganan | Admin melihat laporan yang telah ditangani. |
