# 🧱 Project Structure — Islamic Super App (Monorepo)

> **Type**: Technical Structure / Architecture
> **Priority**: 🔥 High
> **Status**: 🟡 Planning
> **Related**: #3 Feature Blueprint

---

## 🗂️ 1. Struktur Monorepo

```
islamic-superapp/
│
├── mobile/                # React Native (Expo)
├── backend/               # NestJS API
├── database/              # Schema & migration
├── docs/                  # Dokumentasi
├── .env.example
└── README.md
```

---

## 📱 2. Mobile (React Native — Expo)

```
mobile/
│
├── assets/
│   ├── images/
│   └── icons/
│
├── src/
│   ├── components/
│   │   ├── CardContent.js
│   │   ├── Header.js
│   │   └── BannerSlider.js
│   │
│   ├── screens/
│   │   ├── HomeScreen.js
│   │   ├── QuranScreen.js
│   │   ├── FatwaScreen.js
│   │   ├── HalalScreen.js
│   │   ├── ProfileScreen.js
│   │   └── VideoScreen.js
│   │
│   ├── navigation/
│   │   └── BottomTabNavigator.js
│   │
│   ├── services/
│   │   └── api.js
│   │
│   ├── hooks/
│   │   └── useFetch.js
│   │
│   ├── utils/
│   │   └── constants.js
│   │
│   └── store/
│       └── authStore.js
│
├── App.js
├── package.json
└── app.json
```

---

## ⚙️ 3. Backend (NestJS)

```
backend/
│
├── src/
│   ├── main.ts
│   ├── app.module.ts
│
│   ├── modules/
│   │   ├── auth/
│   │   ├── users/
│   │   ├── articles/
│   │   ├── videos/
│   │   ├── fatwas/
│   │   ├── halal/
│   │   ├── quran/
│   │   └── ustadz/
│
│   ├── common/
│   │   ├── guards/
│   │   ├── interceptors/
│   │   └── filters/
│
│   ├── config/
│   │   └── database.config.ts
│
│   └── prisma/
│       └── prisma.service.ts
│
├── prisma/
│   ├── schema.prisma
│   └── migrations/
│
├── .env
├── package.json
└── tsconfig.json
```

---

## 🗄️ 4. Database (Prisma + MySQL)

```
database/
│
├── schema.prisma
└── seed.js
```

### Contoh `schema.prisma`

```prisma
generator client {
  provider = "prisma-client-js"
}

datasource db {
  provider = "mysql"
  url      = env("DATABASE_URL")
}

model User {
  id        Int      @id @default(autoincrement())
  name      String
  email     String   @unique
  password  String
  role      String   @default("user")
  createdAt DateTime @default(now())
}

model Article {
  id        Int      @id @default(autoincrement())
  title     String
  content   String   @db.LongText
  category  String
  createdAt DateTime @default(now())
}

model Video {
  id        Int    @id @default(autoincrement())
  title     String
  url       String
  thumbnail String
}

model Fatwa {
  id       Int    @id @default(autoincrement())
  title    String
  content  String @db.LongText
  category String
}

model HalalProduct {
  id          Int    @id @default(autoincrement())
  name        String
  barcode     String @unique
  status      String
  description String
}
```

---

## 🔌 5. API Service (Mobile)

```js
// mobile/src/services/api.js
import axios from "axios";

const API = axios.create({
  baseURL: "http://YOUR_SERVER_IP:3000",
});

export const getArticles = () => API.get("/articles");
export const getFatwas   = () => API.get("/fatwas");
export const getVideos   = () => API.get("/videos");
export const getHalal    = () => API.get("/halal-products");
export const getQuran    = () => API.get("/quran/surah");

export default API;
```

---

## 📱 6. Navigation (Bottom Tab)

```js
// mobile/src/navigation/BottomTabNavigator.js
import { createBottomTabNavigator } from '@react-navigation/bottom-tabs';
import HomeScreen    from '../screens/HomeScreen';
import QuranScreen   from '../screens/QuranScreen';
import FatwaScreen   from '../screens/FatwaScreen';
import HalalScreen   from '../screens/HalalScreen';
import ProfileScreen from '../screens/ProfileScreen';

const Tab = createBottomTabNavigator();

export default function Tabs() {
  return (
    <Tab.Navigator
      screenOptions={{
        tabBarActiveTintColor: '#1D7A4E',
        tabBarInactiveTintColor: '#9CA3AF',
        tabBarStyle: {
          backgroundColor: '#FFFFFF',
          borderTopWidth: 1,
          borderTopColor: '#E5E7EB',
          height: 60,
          paddingBottom: 8,
        },
      }}
    >
      <Tab.Screen name="Home"    component={HomeScreen}    options={{ title: 'Beranda' }} />
      <Tab.Screen name="Quran"   component={QuranScreen}   options={{ title: 'Al-Quran' }} />
      <Tab.Screen name="Fatwa"   component={FatwaScreen}   options={{ title: 'Fatwa' }} />
      <Tab.Screen name="Halal"   component={HalalScreen}   options={{ title: 'Halal' }} />
      <Tab.Screen name="Profile" component={ProfileScreen} options={{ title: 'Profil' }} />
    </Tab.Navigator>
  );
}
```

---

## 🚀 7. Cara Menjalankan

### Backend (NestJS)
```bash
cd backend
npm install
cp .env.example .env       # Isi konfigurasi
npx prisma generate
npx prisma migrate dev
npm run start:dev
# Server berjalan di http://localhost:3000
```

### Mobile (Expo)
```bash
cd mobile
npm install
npx expo start
# Scan QR dengan Expo Go app
```

---

## 🔐 8. Environment Config

### `backend/.env`
```env
DATABASE_URL="mysql://root:password@localhost:3306/islamic_app"
JWT_SECRET="supersecret_jwt_key_here"
JWT_EXPIRES_IN="7d"
CLOUDINARY_CLOUD_NAME="your_cloud_name"
CLOUDINARY_API_KEY="your_api_key"
CLOUDINARY_API_SECRET="your_api_secret"
PORT=3000
```

### `mobile/.env`
```env
EXPO_PUBLIC_API_URL=http://192.168.1.x:3000
```

---

## ✅ Checklist Setup

- [ ] Init NestJS project di folder `backend/`
- [ ] Init Expo project di folder `mobile/`
- [ ] Setup Prisma schema lengkap
- [ ] Jalankan `prisma migrate dev`
- [ ] Setup bottom tab navigation di mobile
- [ ] Hubungkan `api.js` ke backend
- [ ] Test endpoint `/articles`, `/fatwas`, `/videos`

---

> **Note**: Gunakan IP lokal (bukan `localhost`) saat menjalankan di device fisik Expo Go.
