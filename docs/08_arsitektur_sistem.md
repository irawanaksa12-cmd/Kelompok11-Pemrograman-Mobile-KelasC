# 08. Arsitektur Sistem

## 8.1 Diagram arsitektur

```mermaid
flowchart TB
 subgraph CLIENT[Android Client - Flutter]
  UI[UI: Screens dan Widgets]
  STATE[Provider: State Management]
  MODEL[Models / Repository-Service Layer]
  UI <--> STATE
  STATE <--> MODEL
 end
 AUTH[Firebase Authentication]
 DB[(Cloud Firestore)]
 STORAGE[(Firebase Storage)]
 FCM[Firebase Cloud Messaging]
 OSM[OpenStreetMap Tile Service]
 NOM[Nominatim Geocoding API]
 CLIENT <--> AUTH
 MODEL <--> DB
 MODEL <--> STORAGE
 FCM --> CLIENT
 MODEL <--> OSM
 MODEL <--> NOM
```

## 8.2 Penjelasan komponen

| Komponen | Tanggung jawab |
|---|---|
| Flutter | Membangun aplikasi Android dan seluruh tampilan mobile. |
| Dart | Bahasa pemrograman aplikasi. |
| Provider | Menyediakan state autentikasi, daftar laporan, filter, dan notifikasi ke widget. |
| Models | Mendefinisikan bentuk data pengguna, laporan, kategori, dan notifikasi. |
| Services | Membungkus operasi autentikasi, query Firestore, upload Storage, peta/geocoding, dan notifikasi. |
| Firebase Authentication | Registrasi, login, logout, dan identitas UID. |
| Cloud Firestore | Menyimpan profil, laporan, kategori, notifikasi, dan riwayat penanganan. |
| Firebase Storage | Menyimpan file foto kerusakan dan foto profil. |
| Firebase Cloud Messaging | Mengirim push notification ketika status laporan berubah. |
| OpenStreetMap | Menyediakan data tile peta open source untuk pemilihan titik lokasi. |
| Nominatim | Mengubah koordinat menjadi label lokasi atau pencarian lokasi menjadi koordinat. |

## 8.3 Alur data pembuatan laporan

1. Mahasiswa mengisi form melalui widget pada Flutter.
2. Provider menyimpan state form sementara dan memvalidasi input.
3. Service upload foto ke Firebase Storage dan menerima URL.
4. Service geocoding memperoleh label lokasi bila diperlukan.
5. Service menyimpan dokumen laporan ke Firestore dengan status `Menunggu`.
6. Dokumen notifikasi dibuat dan proses pengiriman FCM dijalankan melalui mekanisme server tepercaya.

## 8.4 Catatan keamanan dan implementasi

- Operasi sensitif seperti mengirim FCM sebaiknya dipicu oleh Cloud Functions atau backend tepercaya, bukan mengandalkan aplikasi klien.
- Role admin tidak boleh ditetapkan hanya dari pilihan UI. Gunakan custom claims atau data role yang ditetapkan secara aman oleh pengelola.
- Aturan Firestore dan Storage harus memeriksa UID dan role.
- Nominatim memiliki kebijakan penggunaan layanan publik; untuk aplikasi produksi, patuhi kebijakan, identifikasi aplikasi, caching, dan batas permintaan. Pertimbangkan penyedia geocoding lain jika kebutuhan trafik meningkat.
- Pada prototype saat ini, semua service memakai data lokal/dummy dan tidak membuat koneksi ke Firebase maupun API peta.
