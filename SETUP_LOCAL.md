# Setup Project di Laragon

## ✅ Yang Sudah Dilakukan

1. **PHP Dependencies** - Composer install sudah selesai
2. **.env File** - Sudah dibuat dengan konfigurasi default Laragon
3. **APP_KEY** - Sudah generate dan set di .env
4. **NPM Dependencies** - Sudah install (dengan flag --force untuk kompatibilitas)

## ⚙️ Konfigurasi yang Diperlukan

### Database Setup

1. **Buka Laragon Console** atau HeidiSQL
2. **Buat Database Baru:**
    ```sql
    CREATE DATABASE tugas14;
    ```
3. **Jalankan Migrations:**
    ```
    php artisan migrate
    ```
    atau dengan path lengkap:
    ```
    c:\laragon\bin\php\php-8.4.1-Win32-vs17-x64\php.exe artisan migrate
    ```

### Virtual Host Setup (Opsional tapi Recommended)

1. Buka file: `c:\laragon\etc\apache2\sites-enabled\app.conf`
2. Tambahkan virtual host untuk project ini atau gunakan http://localhost/Tugas14/public

## 🚀 Cara Menjalankan Project

### Option 1: Menggunakan Laragon (Recommended)

1. Buka Laragon
2. Click "Start All" untuk menjalankan Apache dan MySQL
3. Akses project di browser:
    - http://localhost/Tugas%2014/public
    - atau http://tugas14.test (jika sudah setup virtual host)

### Option 2: Menggunakan Laravel Development Server

Buka PowerShell/CMD dan jalankan:

```powershell
Set-Location "c:\laragon\www\Tugas 14"
& "c:\laragon\bin\php\php-8.4.1-Win32-vs17-x64\php.exe" artisan serve
```

Kemudian akses di: http://localhost:8000

### Option 3: Menggunakan Vite Dev Server

Buka PowerShell baru dan jalankan:

```powershell
Set-Location "c:\laragon\www\Tugas 14"
& "c:\laragon\bin\nodejs\node-v18\npm.cmd" run dev
```

**Note**: Build assets akan gagal di Node 18 karena incompatibility. Untuk sekarang, gunakan Vite dev server atau skip asset compilation.

## 📝 Aliases (Optional - untuk memudahkan)

Tambahkan di PowerShell Profile (`$PROFILE`):

```powershell
# Laravel Artisan
function artisan { & "c:\laragon\bin\php\php-8.4.1-Win32-vs17-x64\php.exe" "c:\laragon\www\Tugas 14\artisan" @args }

# NPM
function npm { & "c:\laragon\bin\nodejs\node-v18\npm.cmd" @args }
```

## 🔧 Troubleshooting

### Jika build assets error:

- Upgrade Node.js ke versi 20+ dari https://nodejs.org
- Atau gunakan dev server: `npm run dev`

### Jika database connection error:

- Pastikan MySQL di Laragon sudah running
- Update DB_HOST di .env jika diperlukan (biasanya 127.0.0.1)
- Default username: root, password: (kosong)

### Jika permission error:

- Pastikan folder writable, terutama `storage/` dan `bootstrap/cache/`

## 📦 File Penting

- `.env` - Konfigurasi environment
- `config/` - Konfigurasi aplikasi
- `routes/web.php` - Route aplikasi
- `app/Http/Controllers/` - Controller
- `resources/views/` - Template Blade
- `database/migrations/` - Database migrations
- `database/seeders/` - Database seeders

## ✨ Next Steps

1. Setup database dan jalankan migrations
2. Pastikan storage folder writable
3. Jalankan `php artisan migrate:seed` untuk populate data (jika ada seeder)
4. Akses aplikasi melalui browser

---

**Dibuat: 1 Juni 2026**
