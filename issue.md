# 📋 ISSUE: Islamic Super App — Feature Blueprint & Development Plan

> **Project**: `app_mobile_islamic_super`
> **Type**: Feature Request / Blueprint
> **Priority**: 🔥 High
> **Status**: 🟡 Planning
> **Created**: 2026-04-03
> **Author**: Development Team

---

## 🕌 Deskripsi Proyek

Membangun **Islamic Super App** berbasis mobile (React Native / Expo) yang berfungsi sebagai:

- 📡 **Media dakwah digital** modern
- 📖 **Edukasi Islam** (Al-Qur'an, Hadits, Kajian)
- 🏛️ **Informasi Fatwa & Halal** terpercaya
- 🌐 **Platform konten islami** terintegrasi

Aplikasi ini terinspirasi dari desain dan fitur aplikasi **MUI / Muslim App**, dengan tampilan hijau islami, bersih, dan modern.

---

## 🧱 Stack Teknologi

### 📱 Mobile App
| Layer | Teknologi |
|-------|-----------|
| Framework | React Native (Expo) |
| State Management | Zustand / Redux Toolkit |
| Navigation | React Navigation v6 |
| UI Library | NativeBase / Custom Components |
| HTTP Client | Axios |
| Storage | AsyncStorage / MMKV |

### ⚙️ Backend API
| Layer | Teknologi |
|-------|-----------|
| Runtime | Node.js |
| Framework | NestJS (Recommended) |
| Auth | JWT (AccessToken + RefreshToken) |
| File Upload | Cloudinary / AWS S3 |
| Email | Nodemailer / Resend |

### 🗄️ Database
| Layer | Teknologi |
|-------|-----------|
| Database | MySQL |
| ORM | Prisma |
| Cache | Redis (opsional) |

### 📹 Media & Video
| Fitur | Solusi |
|-------|--------|
| Video streaming | YouTube Data API v3 |
| Audio Murottal | Self-hosted / CDN |
| File storage | Cloudinary |

---

## 📁 Struktur Folder

```
app_mobile_islamic_super/
├── mobile/                        # React Native (Expo)
│   ├── src/
│   │   ├── assets/                # Gambar, icon, font
│   │   ├── components/            # Komponen reusable
│   │   ├── screens/               # Halaman aplikasi
│   │   │   ├── HomeScreen.tsx
│   │   │   ├── QuranScreen.tsx
│   │   │   ├── FatwaScreen.tsx
│   │   │   ├── HalalScreen.tsx
│   │   │   ├── ProfileScreen.tsx
│   │   │   └── ...
│   │   ├── navigation/            # React Navigation setup
│   │   ├── store/                 # State management
│   │   ├── services/              # API calls
│   │   ├── hooks/                 # Custom hooks
│   │   ├── utils/                 # Helper functions
│   │   └── constants/             # Colors, fonts, config
│   ├── app.json
│   └── package.json
│
├── backend/                       # NestJS API
│   ├── src/
│   │   ├── modules/
│   │   │   ├── auth/
│   │   │   ├── articles/
│   │   │   ├── fatwas/
│   │   │   ├── videos/
│   │   │   ├── quran/
│   │   │   ├── halal/
│   │   │   ├── ustadz/
│   │   │   └── users/
│   │   ├── common/                # Guards, filters, interceptors
│   │   ├── prisma/                # Prisma service
│   │   └── main.ts
│   ├── prisma/
│   │   └── schema.prisma
│   └── package.json
│
├── database/
│   └── schema.sql                 # MySQL schema dump
│
├── docs/
│   ├── API.md
│   └── SETUP.md
│
└── issue.md                       # File ini
```

---

## 📱 Fitur Utama

### 1. 🏠 Beranda (Home Screen)
- [ ] **Banner Slider** — Hero banner konten terbaru / event
- [ ] **Grid Menu Kategori**:
  - 🎥 MUI TV (video dakwah)
  - 📖 Al-Qur'an
  - 🏛️ Fatwa
  - ✅ Halal
- [ ] **Seksi Konten**:
  - Jejak Ulama
  - Parenting Islam
  - Podcast MUI
  - Sobat Masjid
- [ ] **Jadwal Shalat** (berdasarkan lokasi GPS)
- [ ] **Quote Islami Harian**

---

### 2. 📖 Al-Qur'an Module
- [ ] **List Surah** (114 Surah)
- [ ] **Detail Surah** + Ayat-ayat
- [ ] **Audio Murottal** per ayat / per surah (multiple qari)
- [ ] **Tafsir Sederhana** (Tafsir Kemenag / Ibn Kathir ringkas)
- [ ] **Bookmark Ayat** (simpan ayat favorit)
- [ ] **Pencarian Ayat** (by keyword / nomor)
- [ ] **Tampilan Ayat** — Arabic + Latin + Terjemah Indonesia
- [ ] **Mode Baca** — scroll / halaman per halaman
- [ ] **Juz Navigator**

---

### 3. 🏛️ Fatwa Center
- [ ] **List Fatwa** dengan kategori:
  - Pinjaman Online
  - Isu Sosial
  - Lingkungan
  - Ekonomi
  - Ibadah
  - Muamalah
- [ ] **Detail Fatwa** — teks lengkap + referensi dalil
- [ ] **Pencarian Fatwa**
- [ ] **Video Fatwa Terbaru**
- [ ] **Filter & Sort** fatwa berdasarkan tahun / kategori
- [ ] **Bagikan Fatwa** ke media sosial / WhatsApp

---

### 4. 🎥 MUI TV / Konten Video
- [ ] **Feed Video Kajian** (thumbnail + judul + durasi)
- [ ] **Kategori Video**:
  - Ceramah
  - Kajian Kitab
  - Podcast
  - Talkshow
- [ ] **Video Player** (YouTube embed / self-hosted)
- [ ] **Live Streaming** kajian (opsional)
- [ ] **Bookmark Video**
- [ ] **Search Video**

---

### 5. 🧑🏫 Mubaligh Digital
- [ ] **Profil Ustadz / Da'i**:
  - Foto profil
  - Bio singkat
  - Keahlian / bidang ilmu
  - Link media sosial
- [ ] **Jadwal Kajian** ustadz (kalender)
- [ ] **Konten Dakwah** per ustadz
- [ ] **Artikel Islami** karya ustadz
- [ ] **Rating & Ulasan** (opsional)

---

### 6. 🛒 Info Halal
- [ ] **Scan Barcode Produk** (menggunakan kamera device)
- [ ] **Cek Status Halal** (based on database MUI)
- [ ] **Database Produk Halal** (searchable)
- [ ] **Info Terbaru Halal** — produk baru terdaftar
- [ ] **Kategori Produk** — makanan, kosmetik, obat-obatan
- [ ] **Detail Produk** — sertifikat halal, masa berlaku, produsen

---

### 7. 📰 Artikel & Berita Islam
- [ ] **Feed Artikel** dengan thumbnail
- [ ] **Kategori Artikel**:
  - Akhlak
  - Fiqih
  - Muamalah
  - Aqidah
  - Inspirasi
- [ ] **Detail Artikel** — rich text content
- [ ] **Komentar Artikel** (opsional)
- [ ] **Bagikan Artikel**
- [ ] **Bookmark Artikel**
- [ ] **Related Articles**

---

### 8. 👤 User Profile
- [ ] **Login / Register** — email + password
- [ ] **OAuth** (Google login — opsional)
- [ ] **Edit Profil** — nama, foto, bio
- [ ] **Bookmark Konten** — daftar semua yang dibookmark
- [ ] **Riwayat Baca** — artikel & Al-Qur'an
- [ ] **Pengaturan** — notifikasi, tema, bahasa
- [ ] **Logout**

---

## 🧩 Role System

### 👑 Admin
| Akses | Keterangan |
|-------|-----------|
| Kelola Artikel | CRUD artikel + kategori |
| Kelola Video | Upload / embed video |
| Kelola Fatwa | Tambah / edit / hapus fatwa |
| Kelola Data Halal | CRUD produk halal |
| Kelola Ustadz | Profil & jadwal ustadz |
| Dashboard Analytics | Statistik pengguna / konten |

### 👤 User (Member)
| Akses | Keterangan |
|-------|-----------|
| Baca semua konten | Artikel, fatwa, video |
| Al-Qur'an lengkap | Baca + audio |
| Bookmark konten | Simpan favorit |
| Scan halal | Gunakan kamera |
| Edit profil | Data pribadi |

---

## 🗄️ Database Schema (MySQL)

### Tabel: `users`
```sql
CREATE TABLE users (
  id          INT PRIMARY KEY AUTO_INCREMENT,
  name        VARCHAR(100) NOT NULL,
  email       VARCHAR(150) UNIQUE NOT NULL,
  password    VARCHAR(255) NOT NULL,
  role        ENUM('admin', 'user') DEFAULT 'user',
  avatar      VARCHAR(255),
  bio         TEXT,
  is_active   BOOLEAN DEFAULT TRUE,
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

### Tabel: `categories`
```sql
CREATE TABLE categories (
  id          INT PRIMARY KEY AUTO_INCREMENT,
  name        VARCHAR(100) NOT NULL,
  slug        VARCHAR(100) UNIQUE NOT NULL,
  type        ENUM('article', 'fatwa', 'video', 'halal') NOT NULL,
  icon        VARCHAR(255),
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### Tabel: `articles`
```sql
CREATE TABLE articles (
  id            INT PRIMARY KEY AUTO_INCREMENT,
  title         VARCHAR(255) NOT NULL,
  slug          VARCHAR(255) UNIQUE NOT NULL,
  content       LONGTEXT NOT NULL,
  excerpt       TEXT,
  thumbnail     VARCHAR(255),
  category_id   INT,
  author_id     INT,
  status        ENUM('draft', 'published') DEFAULT 'draft',
  views         INT DEFAULT 0,
  published_at  TIMESTAMP NULL,
  created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(id),
  FOREIGN KEY (author_id) REFERENCES users(id)
);
```

### Tabel: `fatwas`
```sql
CREATE TABLE fatwas (
  id            INT PRIMARY KEY AUTO_INCREMENT,
  title         VARCHAR(255) NOT NULL,
  slug          VARCHAR(255) UNIQUE NOT NULL,
  content       LONGTEXT NOT NULL,
  dalil         TEXT,
  category_id   INT,
  year          YEAR,
  number        VARCHAR(50),
  source        VARCHAR(255),
  status        ENUM('draft', 'published') DEFAULT 'draft',
  created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(id)
);
```

### Tabel: `videos`
```sql
CREATE TABLE videos (
  id            INT PRIMARY KEY AUTO_INCREMENT,
  title         VARCHAR(255) NOT NULL,
  description   TEXT,
  thumbnail     VARCHAR(255),
  video_url     VARCHAR(500) NOT NULL,
  source_type   ENUM('youtube', 'self_hosted') DEFAULT 'youtube',
  duration      VARCHAR(20),
  category_id   INT,
  ustadz_id     INT,
  views         INT DEFAULT 0,
  status        ENUM('draft', 'published') DEFAULT 'draft',
  created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(id),
  FOREIGN KEY (ustadz_id) REFERENCES ustadz(id)
);
```

### Tabel: `halal_products`
```sql
CREATE TABLE halal_products (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  name            VARCHAR(255) NOT NULL,
  brand           VARCHAR(150),
  barcode         VARCHAR(100) UNIQUE,
  category        VARCHAR(100),
  producer        VARCHAR(255),
  certificate_no  VARCHAR(100),
  status          ENUM('halal', 'haram', 'syubhat', 'unverified') DEFAULT 'unverified',
  valid_until     DATE,
  image           VARCHAR(255),
  created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

### Tabel: `ustadz`
```sql
CREATE TABLE ustadz (
  id          INT PRIMARY KEY AUTO_INCREMENT,
  name        VARCHAR(150) NOT NULL,
  bio         TEXT,
  photo       VARCHAR(255),
  expertise   VARCHAR(255),
  city        VARCHAR(100),
  social_ig   VARCHAR(255),
  social_yt   VARCHAR(255),
  is_active   BOOLEAN DEFAULT TRUE,
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### Tabel: `surahs`
```sql
CREATE TABLE surahs (
  id              INT PRIMARY KEY,
  name_arabic     VARCHAR(100) NOT NULL,
  name_latin      VARCHAR(100) NOT NULL,
  name_indonesian VARCHAR(100) NOT NULL,
  revelation      ENUM('makkiyah', 'madaniyah'),
  total_ayah      INT NOT NULL,
  order_no        INT NOT NULL
);
```

### Tabel: `ayahs`
```sql
CREATE TABLE ayahs (
  id           INT PRIMARY KEY AUTO_INCREMENT,
  surah_id     INT NOT NULL,
  number       INT NOT NULL,
  arabic       TEXT NOT NULL,
  latin        TEXT,
  translation  TEXT NOT NULL,
  tafsir       TEXT,
  audio_url    VARCHAR(500),
  FOREIGN KEY (surah_id) REFERENCES surahs(id)
);
```

### Tabel: `bookmarks`
```sql
CREATE TABLE bookmarks (
  id            INT PRIMARY KEY AUTO_INCREMENT,
  user_id       INT NOT NULL,
  content_id    INT NOT NULL,
  content_type  ENUM('article', 'video', 'fatwa', 'ayah') NOT NULL,
  created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id),
  UNIQUE KEY unique_bookmark (user_id, content_id, content_type)
);
```

---

## 🔌 API Endpoints

### 🔐 Authentication
```
POST   /api/auth/register          → Daftar akun baru
POST   /api/auth/login             → Login & dapatkan JWT token
POST   /api/auth/refresh           → Refresh access token
POST   /api/auth/logout            → Logout
GET    /api/auth/me                → Info user aktif
```

### 📰 Articles
```
GET    /api/articles               → List artikel (pagination)
GET    /api/articles/:slug         → Detail artikel
GET    /api/articles/category/:id  → Artikel per kategori
POST   /api/articles               → [Admin] Buat artikel
PUT    /api/articles/:id           → [Admin] Update artikel
DELETE /api/articles/:id           → [Admin] Hapus artikel
```

### 🏛️ Fatwas
```
GET    /api/fatwas                 → List fatwa (pagination + filter)
GET    /api/fatwas/:slug           → Detail fatwa
GET    /api/fatwas/category/:id    → Fatwa per kategori
POST   /api/fatwas                 → [Admin] Buat fatwa
PUT    /api/fatwas/:id             → [Admin] Update fatwa
DELETE /api/fatwas/:id             → [Admin] Hapus fatwa
```

### 🎥 Videos
```
GET    /api/videos                 → List video
GET    /api/videos/:id             → Detail video
GET    /api/videos/ustadz/:id      → Video per ustadz
POST   /api/videos                 → [Admin] Upload video
PUT    /api/videos/:id             → [Admin] Update video
DELETE /api/videos/:id             → [Admin] Hapus video
```

### 📖 Al-Qur'an
```
GET    /api/quran/surah            → List semua surah
GET    /api/quran/surah/:id        → Detail surah + ayat
GET    /api/quran/ayah/:id         → Detail 1 ayat
GET    /api/quran/search           → Cari ayat (query param: ?q=)
GET    /api/quran/juz/:number      → Ayat per juz
```

### ✅ Halal
```
GET    /api/halal                  → List produk halal
GET    /api/halal/:id              → Detail produk
GET    /api/halal/search           → Cari produk (?q=nama)
POST   /api/halal/scan             → Scan barcode → cari produk
POST   /api/halal                  → [Admin] Tambah produk
PUT    /api/halal/:id              → [Admin] Update produk
```

### 🧑🏫 Ustadz
```
GET    /api/ustadz                 → List ustadz
GET    /api/ustadz/:id             → Profil ustadz
GET    /api/ustadz/:id/videos      → Video per ustadz
GET    /api/ustadz/:id/schedule    → Jadwal kajian
```

### 📌 Bookmarks
```
GET    /api/bookmarks              → List bookmark user
POST   /api/bookmarks              → Tambah bookmark
DELETE /api/bookmarks/:id          → Hapus bookmark
```

---

## 🎨 UI/UX Design System

### Palet Warna
| Token | Hex | Keterangan |
|-------|-----|------------|
| `primary` | `#1D7A4E` | Hijau utama islami |
| `primary-dark` | `#145C39` | Hijau gelap |
| `primary-light` | `#E8F5EE` | Hijau muda (background) |
| `accent` | `#F0A500` | Emas / accent |
| `surface` | `#FFFFFF` | Background card |
| `background` | `#F5F5F5` | Background halaman |
| `text-primary` | `#1A1A1A` | Teks utama |
| `text-secondary` | `#6B7280` | Teks sekunder |

### Tipografi
- **Font**: `Inter` / `Plus Jakarta Sans`
- **Arabic Font**: `Scheherazade New` / `Amiri`

### Komponen UI
- Card berbasis rounded corner
- Bottom tab navigation (5 tab)
- Modal sheet
- Shimmer skeleton loading
- Toast notification
- Hero banner / carousel

### Bottom Navigation
| Tab | Icon | Halaman |
|-----|------|---------|
| Beranda | 🏠 | HomeScreen |
| Al-Qur'an | 📖 | QuranScreen |
| Fatwa | 🏛️ | FatwaScreen |
| Halal | ✅ | HalalScreen |
| Profil | 👤 | ProfileScreen |

---

## ⚙️ Fitur Tambahan (Opsional 🔥)

| Fitur | Status | Keterangan |
|-------|--------|-----------|
| 🔔 Push Notification | Opsional | Kajian terbaru, waktu shalat |
| 🌙 Dark Mode | Opsional | Toggle light/dark |
| 📥 Download Offline | Opsional | Simpan artikel & audio |
| 📡 Live Streaming | Opsional | Kajian live streaming |
| 🤖 AI Pencarian Fatwa | Opsional | Natural language search |
| 🌐 Multi Language | Opsional | Indonesia + English |
| 📍 Prayer Time by GPS | Opsional | Jadwal shalat otomatis |
| 🧮 Zakat Calculator | Opsional | Kalkulator zakat |
| 📅 Islamic Calendar | Opsional | Kalender Hijriyah |

---

## 🚀 Cara Menjalankan Proyek

### Backend (NestJS)
```bash
cd backend
npm install
cp .env.example .env         # Isi konfigurasi DB & JWT
npx prisma migrate dev       # Jalankan migrasi MySQL
npx prisma db seed           # Seed data awal
npm run start:dev            # Jalankan development server
```

### Mobile (React Native / Expo)
```bash
cd mobile
npm install
cp .env.example .env         # Isi API_URL
npx expo start               # Scan QR code dengan Expo Go
```

---

## 📋 Checklist Development

### Phase 1 — Setup & Auth
- [ ] Inisialisasi NestJS project
- [ ] Setup Prisma + MySQL connection
- [ ] Buat schema database lengkap
- [ ] Implementasi JWT Auth (register, login, refresh)
- [ ] Inisialisasi Expo React Native project
- [ ] Setup navigation & design system

### Phase 2 — Core Modules
- [ ] Module Al-Qur'an (surah, ayat, audio)
- [ ] Module Artikel & Kategori
- [ ] Module Fatwa Center
- [ ] Module Video (YouTube integration)

### Phase 3 — Extended Modules
- [ ] Module Info Halal + Barcode Scanner
- [ ] Module Mubaligh Digital (profil ustadz)
- [ ] Module User Profile + Bookmark
- [ ] Admin panel / dashboard

### Phase 4 — Polish & Deploy
- [ ] Dark mode
- [ ] Push notification
- [ ] Optimasi performa
- [ ] Dokumentasi API (Swagger)
- [ ] Deploy backend ke VPS / Railway
- [ ] Publish ke Expo / Play Store

---

## 📎 Referensi

- [Expo Documentation](https://docs.expo.dev)
- [NestJS Documentation](https://docs.nestjs.com)
- [Prisma Documentation](https://www.prisma.io/docs)
- [React Navigation](https://reactnavigation.org)
- [Al-Qur'an API](https://quran.api-docs.io)
- [Aladhan Prayer Times API](https://aladhan.com/prayer-times-api)
- [YouTube Data API](https://developers.google.com/youtube/v3)

---

> 💡 **Catatan**: Issue ini adalah blueprint lengkap untuk pengembangan **Islamic Super App**. Setiap fitur dapat dikerjakan secara modular dan iteratif mengikuti fase yang telah ditentukan.
>
> 🤝 **Kontribusi**: Silakan assign issue ini ke developer yang bertanggung jawab per modul.
