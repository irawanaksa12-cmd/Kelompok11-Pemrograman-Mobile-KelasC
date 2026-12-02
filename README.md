# Pelaporan Fasilitas Kampus

Prototype aplikasi Android berbasis Flutter untuk pelaporan kerusakan fasilitas kampus oleh mahasiswa dan pengelolaan laporan oleh admin.

## Status proyek

**Tahap: Integrasi Firebase.** Autentikasi (Firebase Auth), data (Cloud Firestore), dan foto (Firebase Storage) sudah nyata. Notifikasi berupa notifikasi dalam aplikasi (Firestore real-time); push notification FCM belum diimplementasikan. Lihat `firestore.rules` dan `storage.rules`. Wajib menaruh `google-services.json` di `android/app/`.

## Teknologi rancangan

- Flutter dan Dart
- Provider untuk state management prototype
- Firebase Authentication, Cloud Firestore, Firebase Storage, Firebase Cloud Messaging (rencana integrasi)
- OpenStreetMap dan Nominatim (rencana integrasi peta dan geocoding)
- Target implementasi: Android

## Struktur folder

```text
pelaporan_fasilitas_kampus/
├── android/                         # Konfigurasi build Android
├── docs/
│   ├── 01_deskripsi_dan_kebutuhan.md
│   ├── 02_user_flow_dan_sitemap.md
│   ├── 03_use_case_diagram.md
│   ├── 04_activity_diagram.md
│   ├── 05_flowchart_sistem.md
│   ├── 06_erd.md
│   ├── 07_database_schema_firebase.md
│   ├── 08_arsitektur_sistem.md
│   ├── 09_role_authorization.md
│   ├── 10_minimum_requirements.md
│   └── 11_daftar_halaman_prototype.md
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── report_model.dart
│   ├── services/
│   │   ├── app_state.dart
│   │   └── report_service.dart
│   └── ui/
│       ├── screens/
│       └── widgets/
├── test/
│   └── widget_test.dart
├── analysis_options.yaml
└── pubspec.yaml
```

Struktur `models/`, `services/`, `ui/screens/`, `ui/widgets/`, dan `main.dart` mengikuti pola proyek referensi `pemrograman_mobile-main.zip`. Folder platform Android dibuat oleh Flutter saat proyek disiapkan.

## Menjalankan prototype

1. Pastikan Flutter SDK dan Android Studio sudah terpasang.
2. Ekstrak ZIP proyek.
3. Buka terminal pada folder proyek.
4. Jalankan:

```bash
flutter pub get
flutter run
```

## Cara mencoba

- Tekan **Mulai** pada splash screen.
- Pilih **Masuk sebagai Mahasiswa** untuk mencoba alur mahasiswa.
- Pilih **Masuk sebagai Admin (Demo)** untuk mencoba dashboard dan pengelolaan laporan admin.
- Pada form laporan, pilih lokasi dari daftar titik contoh. Area peta masih berupa mockup.
- Tombol foto menyimulasikan penambahan foto; belum membuka galeri/kamera.
- Perubahan status dan pembuatan laporan hanya tersimpan selama aplikasi berjalan (state lokal), bukan ke server.

## Dokumen rancangan

Semua diagram dan spesifikasi teknis berada di folder `docs/`. Diagram ditulis dalam Mermaid agar mudah dirender pada GitHub, VS Code dengan ekstensi Mermaid, atau editor Markdown yang mendukung Mermaid.

## Batasan prototype

- Login dan registrasi hanya simulasi navigasi; tidak memverifikasi kredensial.
- Pemilihan role demo tersedia untuk memudahkan pengujian UI. Pada aplikasi nyata, role harus dibaca dari data akun yang tervalidasi dan tidak boleh dipilih bebas oleh pengguna.
- Foto, peta, geocoding, notifikasi, dan penyimpanan cloud belum aktif.
- Data contoh bukan data fasilitas kampus yang sebenarnya.
