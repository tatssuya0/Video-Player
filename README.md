# Pemutar Video

Aplikasi desktop (Windows 10/11 64-bit) untuk memutar file video, link video atau halaman video, dan membuka YouTube, Kick, serta Vidio.

## Pasang
Jalankan `PemutarVideo-Setup.exe` (butuh internet: installer mengunduh Electron resmi).

## Membuat installer
    makensis installer.nsi

## Untuk developer
    cd app
    npm install
    npm start
    npm test

## Catatan
- Sesi login tersimpan di `%APPDATA%\PemutarVideo`. Aplikasi tidak menyimpan password.
- Google bisa menolak login dari dalam aplikasi.
- Konten ber-DRM tidak bisa diputar.
- Pelewat iklan YouTube bisa berhenti bekerja kalau YouTube berubah. Memblokir iklan melanggar Ketentuan Layanan YouTube.
- Uninstall lewat Settings > Apps > Pemutar Video. Hapus `%APPDATA%\PemutarVideo` kalau sesi login juga mau dibuang.
- `app/hls.min.js` adalah [hls.js](https://github.com/video-dev/hls.js), lisensinya ada di `app/LICENSE-hls.js.txt`.
