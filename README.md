# Aplikasi Tukareen

Front-end aplikasi mobile Tukareen, tempat pengguna membeli, menyimpan, dan menukarkan kupon merchant. Dibuat dengan Flutter dan Dart, dari desain menjadi kode.

<p>
  <img src="https://www.portofoliovinto.web.id/assets/tukareen/splash.webp" width="220" alt="Layar pembuka Tukareen" />
  <img src="https://www.portofoliovinto.web.id/assets/tukareen/beranda.webp" width="220" alt="Layar beranda Tukareen" />
  <img src="https://www.portofoliovinto.web.id/assets/tukareen/kupon.webp" width="220" alt="Layar detail kupon Tukareen" />
</p>

## Layar yang sudah dibuat

- **Awal:** splash screen, layar pembuka, daftar, masuk, dan lupa password
- **Menu utama:** Beranda, Merchant, Kupon Saya, Riwayat, dan Akun
- **Kupon:** detail kupon, keranjang, metode pembayaran, konfirmasi pembelian, dan kode QR
- **Tukareen Point:** penukaran point, beri point, bonus harian, dan ajak teman
- **Lainnya:** notifikasi, edit profil, pusat bantuan, dan kebijakan privasi

## Status

Repo ini berisi bagian tampilan. Datanya masih data contoh di dalam aplikasi dan belum terhubung ke server, jadi tidak ada akun atau pembayaran sungguhan.

## Menjalankan

Butuh Flutter dengan Dart SDK 3.11.1 atau lebih baru.

```bash
git clone https://github.com/VintoDSW/Tukareen_project.git
cd Tukareen_project
flutter pub get
flutter run
```

## Susunan folder

```text
lib/
  core/constants/        warna dan alamat aset
  data/                  data profil contoh
  presentation/screens/  layar aplikasi
  presentation/widgets/  komponen yang dipakai berulang
assets/                  gambar dan ikon
```

## Pembuat

Vinto Dhammanda · [Portofolio](https://www.portofoliovinto.web.id)

Logo dan merek pihak lain di aplikasi ini milik pemiliknya masing-masing dan hanya dipakai sebagai contoh tampilan.
