# KIRANA FARMING LIFE v1.0.0
Dibuat oleh **KIRANA CANTIK** · Farming Simulation / Casual Game · *Grow Your Farm, Build Your Dream!*

## Isi proyek
`index.html` (game lengkap, CSS+JS di satu file) · `manifest.webmanifest` · `service-worker.js` · `supabase-schema.sql` · `assets/` (ikon)

## Cara memainkan
Buka `index.html` di browser. Pilih karakter lalu Tanam, ketuk petak, Siram, Panen, Jual. Progres tersimpan otomatis di IndexedDB (cadangan LocalStorage).

## 1. Unggah ke GitHub
1. Buat repository baru di github.com (publik).
2. Klik **Add file > Upload files**, unggah semua file dan folder `assets` dari paket ini, lalu **Commit**.

## 2. Aktifkan GitHub Pages
**Settings > Pages > Source: Deploy from a branch > Branch: main, folder /(root) > Save.**
Tunggu 1-2 menit; alamat: `https://USERNAME.github.io/NAMA-REPO/`.

## 3. Buka di Android
Buka alamat Pages di Chrome. Menu ⋮ > **Instal aplikasi / Tambahkan ke layar utama**.
Service worker dan instalasi PWA membutuhkan **HTTPS** (GitHub Pages sudah HTTPS) atau `localhost`.

## 4. Mengatur Supabase (opsional)
1. Buat proyek di supabase.com.
2. **SQL Editor**: tempel isi `supabase-schema.sql` lalu Run (membuat tabel dan RLS).
3. **Authentication > Providers > Email**: untuk uji coba, matikan "Confirm email" (atau biarkan aktif, pemain harus konfirmasi lewat email).
4. **Project Settings > API**: salin *Project URL* dan *anon/publishable key*. Jangan memakai service_role key.
5. Di game: **Mode Online** (menu utama atau Pengaturan), isi URL dan key, lalu Daftar/Masuk.

Yang sudah berfungsi di game: registrasi, login, logout, username, unggah/unduh progres cloud dengan pemeriksaan konflik (menanyakan sebelum menimpa data yang lebih baru), dan papan peringkat.
Daftar teman, permintaan pertemanan, kunjungan ke kebun teman (hanya lihat), kirim/ambil hadiah juga sudah ada di menu Mode Online. Pencapaian online dan event online baru ada di database, belum ada antarmukanya.
Catatan keamanan: papan peringkat diisi dari klien, jadi bisa dimanipulasi pemain yang paham teknis. Untuk kompetisi serius, validasi di server (Edge Function).

## 5. Membuat APK dengan Capacitor
GitHub Pages **tidak** menghasilkan APK otomatis. Perlu Node.js dan Android Studio.
```
mkdir kirana-apk && cd kirana-apk
npm init -y
npm i @capacitor/core @capacitor/cli @capacitor/android
npx cap init "Kirana Farming Life" com.kirana.farminglife --web-dir=www
mkdir www && cp ../index.html ../manifest.webmanifest ../service-worker.js www/ && cp -r ../assets www/
npx cap add android
npx cap sync
npx cap open android
```
Di Android Studio: **Build > Build Bundle(s)/APK(s) > Build APK(s)**. Setiap kali `index.html` berubah, salin ulang ke `www` lalu `npx cap sync`.

## 6. Menguji mode offline
1. Buka game lewat HTTPS/localhost, mainkan sebentar, tutup tab, buka lagi.
2. Chrome DevTools > Network > centang **Offline**, muat ulang: game harus tetap terbuka.
3. Di HP: aktifkan mode pesawat, buka aplikasi terpasang, lanjutkan permainan.
4. Uji **Pengaturan > Backup JSON** lalu **Restore JSON**.

## Event online
Event dibuat oleh admin lewat SQL Editor, contoh:
```
insert into online_events(title,description,starts_at,ends_at,reward)
values('Panen Raya','Bonus akhir tahun',now(),now()+interval '7 days','{"coins":500,"gems":2}');
```
Pemain melihatnya di **Mode Online > Event Online** dan mengambil hadiah sekali per event (hadiah dibatasi 5.000 koin dan 20 gems di sisi game).

## Fitur lengkap (v1.0.0)
40 tanaman (kelangkaan, musim, perawatan), cangkul dan pupuk, toko (bibit, pupuk, hewan, bangunan, kendaraan, dekorasi, pakaian), pasar dengan harga harian, pesanan pelanggan, misi harian/mingguan/utama/sampingan, 8 hewan dengan kebersihan, 9 pabrik dengan antrian dan upgrade, 8 bangunan dengan efek, kolam ikan, koleksi, pencapaian, login harian, cuaca (cerah/berawan/hujan), musim, 8 wilayah, bahasa Indonesia/Inggris, kualitas grafis, hemat baterai, kecepatan animasi, jeda.

## Mengganti gambar bawaan dengan gambar PNG transparan buatanmu
Baca `PROMPT-GAMBAR-TRANSPARAN.md` (daftar prompt dan nama file). Simpan PNG di `assets/`, jalankan `python make_sprites_json.py`, lalu unggah ulang. Aset dibaca saat game dibuka lewat http(s).

## Sprite karakter (sudah terpasang)
12 gambar karakter (perempuan dan laki-laki, pose diam, jalan 1, jalan 2, menanam, menyiram, memanen) sudah diubah menjadi PNG transparan: `assets/char_girl_*.png` dan `assets/char_boy_*.png`. Versi ringan juga disematkan di `index.html` sehingga tampil walau dibuka dari `file://`. Karakter otomatis berbalik saat berjalan ke kiri. Pilihan warna kulit dan warna baju di toko hanya berlaku untuk karakter gambar bawaan (tanpa sprite).
