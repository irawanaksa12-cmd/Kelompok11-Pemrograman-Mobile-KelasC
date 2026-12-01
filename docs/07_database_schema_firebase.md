# 07. Rancangan Database Firebase Cloud Firestore

Firestore merupakan database NoSQL berbasis dokumen. ERD konseptual pada dokumen sebelumnya diterapkan sebagai collection dan subcollection/dokumen.

## 7.1 Collection `users`

Document ID menggunakan UID dari Firebase Authentication.

| Field | Tipe Firestore | Wajib | Keterangan |
|---|---|---:|---|
| uid | string | Ya | UID Firebase Authentication. |
| fullName | string | Ya | Nama lengkap pengguna. |
| email | string | Ya | Email akun. |
| nim | string | Mahasiswa | Nomor induk mahasiswa; kosong/null untuk admin bila tidak relevan. |
| role | string | Ya | `student` atau `admin`. |
| faculty | string | Tidak | Fakultas pengguna. |
| photoUrl | string | Tidak | URL foto profil. |
| fcmTokens | array<string> | Tidak | Token perangkat untuk push notification. |
| createdAt | timestamp | Ya | Waktu pembuatan akun. |
| updatedAt | timestamp | Ya | Waktu perubahan profil. |

Contoh konseptual:

```json
{
  "uid": "firebase-auth-uid",
  "fullName": "Andi Pratama",
  "email": "andi@student.ac.id",
  "nim": "D121241000",
  "role": "student",
  "faculty": "Teknik",
  "fcmTokens": [],
  "createdAt": "serverTimestamp",
  "updatedAt": "serverTimestamp"
}
```

## 7.2 Collection `reports`

Document ID dibuat otomatis oleh Firestore.

| Field | Tipe Firestore | Wajib | Keterangan |
|---|---|---:|---|
| reportId | string | Ya | ID laporan yang ditampilkan, misalnya `LAP-0001`. |
| reporterId | string | Ya | UID mahasiswa pembuat laporan. |
| reporterName | string | Ya | Snapshot nama pelapor untuk kemudahan tampilan. |
| categoryId | string | Ya | Referensi kategori. |
| categoryName | string | Ya | Nama kategori saat laporan dibuat. |
| title | string | Ya | Judul kerusakan. |
| description | string | Ya | Deskripsi detail. |
| photoUrls | array<string> | Ya | URL foto pada Firebase Storage. Dapat kosong jika kebijakan mengizinkan. |
| locationName | string | Ya | Nama gedung/ruang atau alamat hasil geocoding. |
| latitude | number | Ya | Koordinat lintang. |
| longitude | number | Ya | Koordinat bujur. |
| status | string | Ya | `Menunggu`, `Diproses`, `Selesai`, atau `Ditolak`. |
| adminNote | string | Tidak | Catatan penanganan terbaru. |
| assignedAdminId | string | Tidak | UID admin yang menangani. |
| createdAt | timestamp | Ya | Waktu laporan dibuat. |
| updatedAt | timestamp | Ya | Waktu pembaruan terakhir. |
| completedAt | timestamp | Tidak | Waktu laporan dinyatakan selesai. |

## 7.3 Collection `notifications`

| Field | Tipe Firestore | Wajib | Keterangan |
|---|---|---:|---|
| userId | string | Ya | UID penerima notifikasi. |
| reportId | string | Ya | ID laporan terkait. |
| title | string | Ya | Judul notifikasi. |
| message | string | Ya | Isi notifikasi. |
| type | string | Ya | Misalnya `report_created` atau `status_changed`. |
| isRead | boolean | Ya | Penanda sudah dibaca. |
| createdAt | timestamp | Ya | Waktu notifikasi dibuat. |

## 7.4 Collection pendukung

### `categories`

| Field | Tipe | Keterangan |
|---|---|---|
| name | string | Nama kategori: AC, Lampu, Meja/Kursi, Proyektor, Toilet, Lainnya. |
| description | string | Deskripsi kategori. |
| isActive | boolean | Apakah kategori dapat dipilih. |

### Riwayat penanganan

Direkomendasikan sebagai subcollection `reports/{reportId}/handlingHistories/{historyId}` agar riwayat mengikuti satu laporan.

| Field | Tipe | Keterangan |
|---|---|---|
| adminId | string | UID admin yang melakukan perubahan. |
| adminName | string | Nama admin saat perubahan dilakukan. |
| oldStatus | string | Status sebelumnya. |
| newStatus | string | Status baru. |
| note | string | Catatan penanganan. |
| createdAt | timestamp | Waktu perubahan. |

## 7.5 Struktur collection

```text
users/{uid}
categories/{categoryId}
reports/{reportId}
  └── handlingHistories/{historyId}
notifications/{notificationId}
```

## 7.6 Indeks yang diperkirakan

- `reports`: `reporterId + createdAt desc` untuk riwayat mahasiswa.
- `reports`: `status + createdAt desc` untuk filter laporan admin.
- `notifications`: `userId + createdAt desc` untuk notifikasi pengguna.
- `handlingHistories`: `createdAt desc` bila riwayat ditampilkan berurutan.

Indeks final ditentukan dari query yang benar-benar digunakan pada implementasi.
