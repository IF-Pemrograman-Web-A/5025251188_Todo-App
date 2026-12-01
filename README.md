# 5025251188_Todo App

# Tugas E07

Nama : Novaldi Rayhan Asshiddiqi

NRP : 5025251188

Kelas : A

## Live URL

**https://mytodo5025251188.alwaysdata.net**

REST API ada di `https://mytodo5025251188.alwaysdata.net/api/v1/todos`, tiap permintaan wajib membawa header `X-API-Key`.

## Jenis Hosting

**PaaS free tier, alwaysdata.** Apache (bisa membaca `.htaccess`), PHP, MariaDB, phpMyAdmin, SSH, dan HTTPS sudah tersedia, jadi cara pakainya mirip shared hosting.

## Perubahan dari E06

| File | Perubahan |
|---|---|
| `.env.example` | Template pengaturan tanpa password, ini yang di-commit |
| `.gitignore` | `.env` dan `log.txt` tidak ikut ke GitHub |
| `.htaccess` | `.env`, file `.sql`, dan folder `.git` tidak bisa dibuka dari browser |
| `config.php`, `api/db.php` | Data database dibaca dari `.env`, error disembunyikan kalau `APP_DEBUG=false` |
| `kerangka.php`, `script.js` | API key tidak lagi ditulis di kode, PHP mengambilnya dari `.env` |
| `tododb.sql` | Hasil export database lokal untuk di-import ke server |

## Isi .env per Environment

Kodenya sama, yang berbeda hanya isi `.env`.

| Variabel | Development (laptop) | Production (alwaysdata) |
|---|---|---|
| `APP_ENV` | development | production |
| `APP_DEBUG` | true | false |
| `DB_HOST` | localhost | mysql-mytodo5025251188.alwaysdata.net |
| `DB_NAME` | tododb | mytodo5025251188_tododb |
| `DB_USER` | root | mytodo5025251188_app |
| `DB_PASS` | (kosong) | password rahasia, hanya ada di server |
| `API_KEY` | kunci lokal | kunci baru, hanya ada di server |

## Langkah Deployment

**1. Siapkan kode.** Semua kredensial dipindah ke `.env`, lalu kode di-push ke branch E07 tanpa file `.env`.

**2. Export database lokal.**
```
mysqldump -u root tododb > tododb.sql
```

**3. Buat database dan user di alwaysdata.** Aplikasi memakai user sendiri `mytodo5025251188_app`, bukan user utama.

![Database](images/Screenshot%202026-12-01%20at%2008.31.57.png)

![User database](images/Screenshot%202026-12-01%20at%2008.32.04.png)

**4. Import data.** `tododb.sql` di-import lewat phpMyAdmin alwaysdata, lalu API key diganti kunci baru dengan `UPDATE apikey`.

![Tabel di server](images/Screenshot%202026-12-01%20at%2008.46.29.png)

**5. Upload kode lewat SSH dan Git.**
```
ssh mytodo5025251188@ssh-mytodo5025251188.alwaysdata.net
git clone -b E07 https://github.com/IF-Pemrograman-Web-A/5025251188_Todo-App.git www
```

![Git clone](images/Screenshot%202026-12-01%20at%2009.09.05.png)

**6. Buat .env di server.** File dibuat dengan `nano www/.env` mengikuti `.env.example`, lalu dikunci dengan `chmod 600 www/.env`.

**7. Aktifkan HTTPS.** Di panel alwaysdata, Web, Sites, SSL, centang Force HTTPS. Setelah itu dites, `.env` dibalas 403 dan API membalas data.

![Tes server](images/Screenshot%202026-12-01%20at%2009.21.21.png)

**8. Uji aplikasi.** Halaman terbuka lewat HTTPS dan tombol Install PWA muncul.

![Aplikasi live](images/Screenshot%202026-12-01%20at%2009.27.29.png)

Seluruh endpoint diuji ulang di server pakai Postman, hasilnya 17 dari 17 sesuai.

![Postman](images/Screenshot%202026-12-01%20at%2009.39.55.png)

## Cara Menjalankan di Lokal

**1.** Salin folder ke `htdocs`, nyalakan Apache dan MySQL di XAMPP.

**2.** Import `data.sql` lewat phpMyAdmin.

**3.** Salin `.env.example` menjadi `.env`, isi `DB_USER=root` dan `API_KEY` sesuai tabel apikey.

**4.** Buka `http://localhost/e07/index.php`
