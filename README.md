# Rengginang Putra Jaya

Aplikasi web e-commerce dan manajemen toko **Rengginang Putra Jaya** (React + Vite di frontend, Go di backend, dan MySQL/MariaDB untuk database).

## Struktur Folder

- `backend/` — REST API server (Go) dan unit test
- `frontend/` — Aplikasi web (React + Vite)
- `database/` — File SQL database

## Cara Menjalankan

### 1. Database (MySQL / MariaDB)
1. Nyalakan MySQL/MariaDB di port `3306` (misalnya melalui XAMPP).
2. Buat database `rengginang_putra_jaya` dan import file `.sql`.
3. Sesuaikan konfigurasi koneksi pada `backend/.env` jika diperlukan (`DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASSWORD`, `DB_NAME`).

### 2. Backend (Go)
```powershell
cd backend
go run .
```
Server berjalan di `http://localhost:8080`.

Menjalankan unit test backend:
```powershell
cd backend
go test ./...
```

### 3. Frontend (React + Vite)
```powershell
cd frontend
npm install
npm run dev
```
Aplikasi berjalan di `http://localhost:5173`.
