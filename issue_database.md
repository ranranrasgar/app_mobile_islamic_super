# 🗄️ Database Setup — Prisma + MySQL

> **Type**: Database / ORM Setup
> **Priority**: 🔥 High
> **Status**: 🟡 Planning
> **Related**: #3 Feature Blueprint | #4 Project Structure

---

## 🧱 1. Install Prisma (di Backend)

```bash
npm install prisma --save-dev
npm install @prisma/client
npx prisma init
```

---

## ⚙️ 2. Setup `.env`

```env
DATABASE_URL="mysql://root:password@localhost:3306/islamic_app"
```

> Sesuaikan:
> - `root` → username MySQL kamu
> - `password` → password MySQL
> - `localhost` → IP VPS jika deploy ke server
> - `islamic_app` → nama database

---

## 🗄️ 3. Schema Prisma (Full Fitur Sesuai App)

Ganti isi file `prisma/schema.prisma` dengan berikut:

```prisma
generator client {
  provider = "prisma-client-js"
}

datasource db {
  provider = "mysql"
  url      = env("DATABASE_URL")
}

// ──────────────────────────────
// USER & AUTH
// ──────────────────────────────

model User {
  id        Int      @id @default(autoincrement())
  name      String
  email     String   @unique
  password  String
  role      Role     @default(USER)
  createdAt DateTime @default(now())

  bookmarks Bookmark[]
}

enum Role {
  ADMIN
  USER
}

// ──────────────────────────────
// KONTEN
// ──────────────────────────────

model Article {
  id        Int      @id @default(autoincrement())
  title     String
  content   String   @db.LongText
  category  String
  image     String?
  createdAt DateTime @default(now())
}

model Video {
  id        Int      @id @default(autoincrement())
  title     String
  url       String
  thumbnail String?
  category  String?
  createdAt DateTime @default(now())
}

model Fatwa {
  id        Int      @id @default(autoincrement())
  title     String
  content   String   @db.LongText
  category  String
  createdAt DateTime @default(now())
}

// ──────────────────────────────
// HALAL
// ──────────────────────────────

model HalalProduct {
  id          Int      @id @default(autoincrement())
  name        String
  barcode     String   @unique
  status      String   // halal / haram / syubhat
  description String?
  createdAt   DateTime @default(now())
}

// ──────────────────────────────
// USTADZ / MUBALIGH
// ──────────────────────────────

model Ustadz {
  id        Int      @id @default(autoincrement())
  name      String
  bio       String?
  photo     String?
  createdAt DateTime @default(now())
}

// ──────────────────────────────
// BOOKMARK
// ──────────────────────────────

model Bookmark {
  id        Int      @id @default(autoincrement())
  userId    Int
  type      String   // article / video / fatwa / quran
  refId     Int
  createdAt DateTime @default(now())

  user User @relation(fields: [userId], references: [id])
}

// ──────────────────────────────
// AL-QUR'AN
// ──────────────────────────────

model Surah {
  id         Int    @id
  name       String
  latin      String
  totalAyah  Int

  ayahs Ayah[]
}

model Ayah {
  id      Int    @id @default(autoincrement())
  surahId Int
  number  Int
  arab    String @db.Text
  latin   String @db.Text
  meaning String @db.Text

  surah Surah @relation(fields: [surahId], references: [id])
}
```

---

## 🚀 4. Migration — Buat Tabel di MySQL

```bash
npx prisma migrate dev --name init
```

Jika sukses:
- ✅ Database `islamic_app` otomatis dibuat
- ✅ Semua tabel langsung terbentuk di MySQL
- ✅ File migrasi tersimpan di `prisma/migrations/`

---

## 📦 5. Generate Prisma Client

```bash
npx prisma generate
```

---

## 🌱 6. Seed Data — Isi Data Awal

Buat file `prisma/seed.js`:

```js
const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();

async function main() {
  // ── Admin User ──────────────────────────────
  await prisma.user.create({
    data: {
      name: "Admin MUI",
      email: "admin@islamic-app.id",
      password: "$2b$10$hashedpassword",   // bcrypt hash
      role: "ADMIN"
    }
  });

  // ── Sample Article ──────────────────────────
  await prisma.article.create({
    data: {
      title: "Pentingnya Akhlak dalam Islam",
      content: "Akhlak adalah pondasi utama dalam kehidupan seorang muslim. Rasulullah SAW bersabda bahwa beliau diutus untuk menyempurnakan akhlak manusia...",
      category: "Akhlak"
    }
  });

  // ── Sample Fatwa ───────────────────────────
  await prisma.fatwa.create({
    data: {
      title: "Hukum Pinjaman Online (Fintech)",
      content: "Pinjaman online yang mengandung riba adalah haram berdasarkan dalil Al-Qur'an dan Hadits. MUI telah mengeluarkan fatwa No. 67 Tahun 2016 tentang hukum pinjaman online...",
      category: "Muamalah"
    }
  });

  // ── Sample Halal Product ───────────────────
  await prisma.halalProduct.create({
    data: {
      name: "Indomie Goreng",
      barcode: "8992388112345",
      status: "halal",
      description: "Produk mie instan bersertifikat halal MUI No. 00010005620999"
    }
  });

  // ── Sample Video ───────────────────────────
  await prisma.video.create({
    data: {
      title: "Kajian Subuh — Adab Menuntut Ilmu",
      url: "https://www.youtube.com/watch?v=example",
      thumbnail: "https://img.youtube.com/vi/example/hqdefault.jpg",
      category: "Kajian Kitab"
    }
  });

  // ── Sample Ustadz ──────────────────────────
  await prisma.ustadz.create({
    data: {
      name: "Ustadz Ahmad Zainuddin, Lc",
      bio: "Lulusan Universitas Islam Madinah, aktif berdakwah melalui kanal digital",
      photo: null
    }
  });

  console.log("✅ Seeding selesai!");
}

main()
  .catch(e => {
    console.error("❌ Error:", e);
    process.exit(1);
  })
  .finally(() => prisma.$disconnect());
```

Tambahkan konfigurasi seed di `package.json` backend:

```json
"prisma": {
  "seed": "node prisma/seed.js"
}
```

Jalankan seed:

```bash
npx prisma db seed
```

---

## 🔍 7. Cek Database via MySQL CLI

```sql
mysql -u root -p

USE islamic_app;
SHOW TABLES;

-- Cek tabel users
DESCRIBE users;

-- Cek data seed
SELECT * FROM users;
SELECT * FROM articles;
SELECT * FROM fatwas;
SELECT * FROM halal_products;
```

---

## 📊 Relasi Antar Tabel

```
User ──────┐
           │ (1 to many)
           └──► Bookmark ──► (refId → Article / Video / Fatwa / Ayah)

Surah ─────┐
           │ (1 to many)
           └──► Ayah
```

---

## ✅ Checklist Database

- [ ] `prisma init` dijalankan
- [ ] `.env` DATABASE_URL sudah diisi
- [ ] `schema.prisma` sudah disesuaikan
- [ ] `npx prisma migrate dev --name init` berhasil
- [ ] `npx prisma generate` berhasil
- [ ] `npx prisma db seed` berhasil
- [ ] Cek tabel di MySQL — semua tabel ada
- [ ] Relasi `User → Bookmark` dan `Surah → Ayah` berjalan normal

---

## 🔥 Hasil Akhir

Setelah semua langkah selesai, kamu akan punya:

| | |
|--|--|
| ✅ | Struktur database lengkap (9 tabel) |
| ✅ | Relasi antar tabel (User-Bookmark, Surah-Ayah) |
| ✅ | Enum Role (ADMIN / USER) |
| ✅ | Data awal siap (seed) |
| ✅ | Prisma Client siap dipakai di NestJS |

---

> **Next Step**: Implementasi module NestJS — `AuthModule`, `ArticlesModule`, `FatwaModule`, `QuranModule`, `HalalModule`
