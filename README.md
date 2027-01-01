# Video Player

Aplikasi desktop (Windows 10/11 64-bit) untuk memutar file video, link video atau halaman video, dan membuka YouTube, Kick, serta Vidio.

## Fitur
- Tampilan ala bioskop (banner, menu ikon, kartu miring), mode gelap/terang.
- Baris "Terakhir ditonton": file dan link video (lanjut dari posisi terakhir), plus halaman YouTube, Kick, Vidio, dan "Dari Link".
- Pemutar sendiri: kecepatan, picture-in-picture, layar penuh, tombol spasi/panah/F.
- "Dari Link": sematkan sampai 4 halaman, pindah tanpa memuat ulang. Sematan tetap ada setelah aplikasi ditutup.

## Pasang
Jalankan `VideoPlayer-Setup.exe` (butuh internet: installer mengunduh Electron resmi).

## Membuat installer
    cd app && npm install --omit=dev && cd ..
    makensis installer.nsi

## Untuk developer
    cd app
    npm install
    npm start
    npm test

## Catatan
- Kick dibatasi sebagian ISP Indonesia, jadi bisa tampil hitam. Aplikasi tidak menyertakan pembuka blokir.
- Sesi login tersimpan di `%APPDATA%\PemutarVideo`. Aplikasi tidak menyimpan password.
- Google bisa menolak login dari dalam aplikasi.
- Konten ber-DRM tidak bisa diputar.
- YouTube: iklan video dilewati otomatis. Halaman dari link: pemblokir Ghostery (MPL-2.0) + daftar ABPindo. Kick: tanpa pemblokir. Tidak semua iklan bisa dicegah. Memblokir iklan melanggar Ketentuan Layanan YouTube.
- Uninstall lewat Settings > Apps > Video Player. Hapus `%APPDATA%\PemutarVideo` kalau sesi login juga mau dibuang.
- `app/hls.min.js` adalah [hls.js](https://github.com/video-dev/hls.js), lisensinya ada di `app/LICENSE-hls.js.txt`.

## Kredit
Dibuat oleh [tatssuya0](https://github.com/tatssuya0).
