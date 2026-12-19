# D'Tenity Rise — Outfit Catalog

Website katalog minimalis untuk DTY. Satu dashboard admin mengelola semua tema; pengunjung hanya dapat melihat koleksi dan membuka link katalog item.

## Fitur
- Halaman publik semua koleksi: `/`
- Halaman publik tema: `/c/nama-tema`
- Dashboard admin: `/admin`
- Kategori Boys, Ladies, Accessories
- Link katalog Roblox per item
- Gambar melalui URL atau upload manual
- Data tersimpan di Supabase sehingga perubahan tampil untuk semua pengunjung setelah refresh.

## Menyiapkan website online
Website ini memerlukan proyek Supabase dan hosting web (misalnya Vercel atau Netlify). File proyek ini belum online dan belum memiliki URL publik sampai langkah berikut selesai.

### 1. Buat database dan login admin
1. Buat proyek di https://supabase.com
2. Buka **SQL Editor**, jalankan isi `supabase/schema.sql`.
3. Di SQL tersebut, ganti `your-email@example.com` dengan email admin milikmu (ada beberapa tempat).
4. Di Authentication > Users, buat akun admin dengan email tersebut dan password yang kuat. Matikan public signups jika tersedia agar orang lain tidak bisa mendaftar sendiri.

### 2. Isi konfigurasi
1. Salin `.env.example` menjadi `.env`.
2. Isi `VITE_SUPABASE_URL` dan `VITE_SUPABASE_ANON_KEY` dari Supabase Project Settings > API.
3. Isi `VITE_ADMIN_EMAIL` dengan email admin yang sama.
4. Jangan pernah memasukkan Supabase `service_role` key ke website.

### 3. Jalankan lokal
```bash
npm install
npm run dev
```
Buka alamat lokal yang ditampilkan Vite.

### 4. Terbitkan ke internet
1. Upload folder proyek ini ke repository GitHub milikmu.
2. Hubungkan repository ke Vercel atau Netlify.
3. Tambahkan tiga environment variables yang sama seperti `.env`.
4. Build command: `npm run build`; output folder: `dist`.
5. Atur SPA fallback/redirect agar URL tema seperti `/c/dark-elegance` diarahkan ke `/index.html`.
6. Deploy. Domain publik akan diberikan oleh layanan hosting; domain custom bisa ditambahkan kemudian.

## Catatan gambar otomatis
Website menyediakan kolom URL gambar dan upload manual. Pengambilan gambar otomatis dari URL katalog Roblox tidak dijamin karena akses gambar dapat dibatasi oleh situs sumber; untuk hasil konsisten, gunakan upload manual atau URL gambar yang memang publik dan dapat diakses.

## Keamanan
- Pengunjung hanya mendapat izin membaca data.
- Perubahan data dan upload dibatasi oleh kebijakan Supabase untuk email admin yang ditentukan.
- Pastikan email admin pada SQL dan `.env` sama.
