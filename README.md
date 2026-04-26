# Grocery Shopping App

React Native (Expo) Android frontend and a Node.js + MySQL REST API.

## Prerequisites

- Node.js 18+ (Expo SDK 54 recommends 20.19.4+)
- MySQL 8+
- Android Studio / device or emulator for the mobile app

## 1. Database

Create schema and seed data:

```bash
mysql -u root -p < backend/scripts/init-db.sql
```

Copy `backend/.env.example` to `backend/.env` and set `DB_PASSWORD`, **`JWT_SECRET`** (long random string), and other fields as needed.

If the database already existed **without** a `users` table, run:

```bash
mysql -u root -p < backend/scripts/migration-auth-users.sql
```

## 2. Backend API

```bash
cd backend
npm install
npm run dev
```

Health check: `http://localhost:3000/health`  
Categories: `GET http://localhost:3000/api/categories`  
Products: `GET http://localhost:3000/api/products` and `GET http://localhost:3000/api/products?categoryId=1`

**Auth** (JWT bearer after login/register):

- `POST /api/auth/register` — JSON `{ "name", "email", "password" }` (password ≥ 8 chars)
- `POST /api/auth/login` — JSON `{ "email", "password" }`
- `GET /api/auth/me` — header `Authorization: Bearer <token>`

## 3. Mobile app (Expo)

```bash
cd mobile
npm install
```

Optional: copy `mobile/.env.example` to `mobile/.env` and set `EXPO_PUBLIC_API_URL` (defaults to `http://10.0.2.2:3000` for the Android emulator).

```bash
npx expo start --android
```

Use `http://10.0.2.2:3000` in the emulator so `localhost` on the host reaches the API. On a physical device, use your computer’s LAN IP instead.
