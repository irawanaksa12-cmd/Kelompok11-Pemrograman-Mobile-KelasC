# 10. Pemenuhan Minimum Requirement Projek Akhir

## 1. Integrasi dengan Firebase

**Rencana penerapan:**
- Firebase Authentication untuk registrasi, login, dan identitas UID.
- Cloud Firestore untuk collection `users`, `reports`, `categories`, dan `notifications`.
- Firebase Storage untuk foto kerusakan.
- Firebase Cloud Messaging untuk push notification.

**Fitur terkait:** login/registrasi, kirim laporan, detail laporan, update status, notifikasi.

**Kondisi sekarang:** belum diintegrasikan. Prototype menggunakan data dummy di `ReportService` dan `AppState`.

## 2. State Management

**Rencana/penerapan prototype:** Provider dengan `ChangeNotifier`.

- `AppState` menjadi sumber state laporan, role demo, dan profil pengguna.
- `ChangeNotifierProvider` didaftarkan pada `main.dart`.
- Widget membaca perubahan menggunakan `context.watch`.
- Aksi mengubah data menggunakan `context.read`.

**File terkait:** `lib/services/app_state.dart`, `lib/main.dart`, dan screen yang menggunakan Provider.

**Kondisi sekarang:** sudah diterapkan untuk state lokal/dummy.

## 3. Advanced Dart

Konsep yang dapat diterapkan dan ditunjukkan pada implementasi:
- `async`/`await` untuk autentikasi, upload, Firestore, dan geocoding.
- Model immutable dengan `final` dan `copyWith`.
- Factory constructor `fromMap`/`fromJson` untuk parsing dokumen.
- Null safety untuk field opsional seperti `adminNote` dan `completedAt`.
- `enum` untuk role, kategori, dan status agar nilai konsisten.
- Generic repository/service dan typed result untuk penanganan respons.
- Stream untuk memantau perubahan laporan secara real-time.

**Kondisi sekarang:** model menggunakan field final, null safety, dan `copyWith`; integrasi asynchronous/stream belum diperlukan karena data masih dummy. Advanced Dart tambahan dapat diperlihatkan saat service Firebase dibuat.

## 4. Push Notifications

**Rencana penerapan:** FCM menerima push ketika laporan dibuat atau status berubah. Token perangkat disimpan pada profil pengguna. Perubahan status memicu proses server tepercaya (misalnya Cloud Functions) yang membuat notifikasi dan mengirim FCM.

**Fitur terkait:** notifikasi penerimaan laporan dan perubahan status.

**Kondisi sekarang:** layar notifikasi hanya berisi data contoh; tidak ada push nyata.

## 5. API menggunakan open source

**Rencana penerapan:** OpenStreetMap untuk peta dan Nominatim untuk geocoding/reverse geocoding.

- Mahasiswa memilih titik fasilitas pada peta.
- Aplikasi menyimpan latitude dan longitude.
- Reverse geocoding dapat menghasilkan nama jalan/area untuk membantu identifikasi lokasi.

**Fitur terkait:** pilih lokasi pada form laporan dan tampilan lokasi di detail laporan.

**Kondisi sekarang:** peta merupakan mockup visual dengan pilihan lokasi dummy; belum mengakses API. Patuhi kebijakan layanan publik OSM/Nominatim atau gunakan layanan self-hosted/penyedia alternatif sesuai skala.

## 6. Authentication dan Authorization

**Rencana penerapan:** Firebase Authentication untuk identitas. Role `student` dan `admin` menjadi dasar pembatasan akses. Admin ditetapkan oleh pengelola melalui mekanisme tepercaya.

**Aturan inti:** mahasiswa hanya membaca laporan miliknya; admin dapat membaca semua laporan dan mengubah status/catatan.

**Kondisi sekarang:** login dan role switch hanya simulasi untuk mendemonstrasikan dua pengalaman UI. Tidak boleh dipakai sebagai mekanisme keamanan produksi.

## Ringkasan pemenuhan

| Requirement | Rancangan | Status prototype |
|---|---|---|
| Firebase | Auth, Firestore, Storage | Belum terhubung |
| State Management | Provider | Sudah digunakan untuk state dummy |
| Advanced Dart | Model immutable, null safety, async/stream pada service | Sebagian konsep sudah digunakan; sisanya tahap implementasi |
| Push Notifications | FCM + proses server tepercaya | Simulasi UI |
| Open-source API | OpenStreetMap + Nominatim | Mockup lokasi |
| Authentication & Authorization | Firebase Auth + role-based access | Simulasi role, belum aman/nyata |
