# 🕌 Islamic Super App

<div align="center">

![Islamic Super App](https://img.shields.io/badge/Islamic-Super%20App-1D7A4E?style=for-the-badge&logo=react&logoColor=white)
![React Native](https://img.shields.io/badge/React%20Native-Expo-61DAFB?style=for-the-badge&logo=react&logoColor=black)
![NestJS](https://img.shields.io/badge/Backend-NestJS-E0234E?style=for-the-badge&logo=nestjs&logoColor=white)
![MySQL](https://img.shields.io/badge/Database-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)

**Aplikasi mobile Islamic Super App berbasis React Native + NestJS**  
Media dakwah digital, Al-Qur'an, Fatwa, Info Halal, dan konten islami modern.

</div>

---

## 📱 Screenshot Preview

> Terinspirasi dari desain MUI / Muslim App dengan dominan warna hijau islami

---

## 🧱 Tech Stack

| Layer | Teknologi |
|-------|-----------|
| Mobile | React Native (Expo) |
| Backend | NestJS |
| Database | MySQL + Prisma ORM |
| Auth | JWT |
| Storage | Cloudinary |
| Video | YouTube Data API |

---

## 📁 Struktur Project

```
app_mobile_islamic_super/
├── mobile/         # React Native (Expo) App
├── backend/        # NestJS API
├── database/       # MySQL Schema
├── docs/           # Dokumentasi
└── issue.md        # Feature blueprint
```

---

## 🚀 Quick Start

### 1. Clone & Setup Backend
```bash
cd backend
npm install
cp .env.example .env
# Isi: DATABASE_URL, JWT_SECRET, CLOUDINARY_*

npx prisma migrate dev
npx prisma db seed
npm run start:dev
```

### 2. Setup Mobile App
```bash
cd mobile
npm install
cp .env.example .env
# Isi: EXPO_PUBLIC_API_URL=http://localhost:3000

npx expo start
```

---

## 📋 Fitur Utama

- 🏠 **Beranda** — Banner, menu kategori, konten terkini
- 📖 **Al-Qur'an** — Surah, ayat, audio murottal, tafsir
- 🏛️ **Fatwa Center** — Database fatwa MUI
- 🎥 **MUI TV** — Video kajian & ceramah
- 🧑🏫 **Mubaligh Digital** — Profil ustadz & jadwal
- ✅ **Info Halal** — Scan barcode, cek status halal
- 📰 **Artikel** — Konten islami berdasarkan kategori
- 👤 **Profil** — Login, bookmark, riwayat baca

---

## 📚 Dokumentasi

- [📋 Issue & Feature Blueprint](./issue.md)
- [🔌 API Documentation](./docs/API.md)
- [⚙️ Setup Guide](./docs/SETUP.md)
- [🗄️ Database Schema](./database/schema.sql)

---

## 🤝 Kontribusi

Lihat [`issue.md`](./issue.md) untuk detail lengkap fitur dan fase pengembangan.

---

<div align="center">
Made with ❤️ for Muslim Community
</div>
