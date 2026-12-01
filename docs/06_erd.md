# 06. Entity Relationship Diagram (ERD)

```mermaid
erDiagram
 USERS ||--o{ REPORTS : membuat
 CATEGORIES ||--o{ REPORTS : mengelompokkan
 REPORTS ||--o{ HANDLING_HISTORIES : memiliki
 USERS ||--o{ HANDLING_HISTORIES : melakukan
 USERS ||--o{ NOTIFICATIONS : menerima
 REPORTS ||--o{ NOTIFICATIONS : terkait

 USERS {
   string uid PK
   string fullName
   string email
   string nim
   string role
   timestamp createdAt
 }
 CATEGORIES {
   string categoryId PK
   string name
   string description
   boolean isActive
 }
 REPORTS {
   string reportId PK
   string reporterId FK
   string categoryId FK
   string title
   string description
   string status
   string locationName
   geopoint location
   string photoUrl
   timestamp createdAt
   timestamp updatedAt
 }
 HANDLING_HISTORIES {
   string historyId PK
   string reportId FK
   string adminId FK
   string oldStatus
   string newStatus
   string note
   timestamp createdAt
 }
 NOTIFICATIONS {
   string notificationId PK
   string userId FK
   string reportId FK
   string title
   string message
   boolean isRead
   timestamp createdAt
 }
```

## Keterangan relasi

- Satu `users` mahasiswa dapat membuat banyak `reports` (1:N).
- Satu `categories` dapat digunakan oleh banyak `reports` (1:N).
- Satu `reports` dapat memiliki banyak `handling_histories` (1:N).
- Satu admin (`users`) dapat membuat banyak catatan riwayat penanganan (1:N).
- Satu pengguna dapat menerima banyak `notifications` (1:N).
- Satu laporan dapat menjadi konteks beberapa notifikasi (1:N).

Catatan: kategori dapat disimpan sebagai collection `categories` agar admin/maintainer dapat mengelola daftar kategori. Untuk versi minimum, kategori juga dapat berupa nilai enum yang dikendalikan aplikasi.
