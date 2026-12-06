# Belajar Flutter

# Jelajah

Aplikasi mobile berbasis **Flutter** bergaya **Material 3** untuk menjelajahi rekomendasi destinasi wisata di Indonesia, lengkap dengan pencarian real-time, filter kategori, carousel destinasi populer, detail tempat, daftar favorit, dan halaman profil.

![Flutter](https://img.shields.io/badge/Flutter-Material%203-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%5E3.14.2-0175C2?logo=dart&logoColor=white)
![Version](https://img.shields.io/badge/Version-1.0.0%2B1-informational)

---

## Fitur Utama

- **Beranda (`Jelajah`)**
  - Sapaan personal (`Halo, <nama>`) dengan avatar inisial yang terhubung ke tab Profil.
  - Pencarian real-time berdasarkan nama tempat, lokasi, atau kategori destinasi.
  - Filter kategori interaktif dengan animasi pill (`Semua`, `Alam`, `Pantai`, `Budaya`, `Kota`).
  - Carousel **Populer** (`PageView`) yang menampilkan 5 destinasi dengan rating tertinggi beserta efek skala/opasitas dan indikator halaman.
  - Daftar destinasi lengkap dengan rating, kategori, dan tombol favorit cepat.
- **Detail Destinasi**
  - Transisi halaman halus dengan animasi `Hero` pada banner gradien destinasi.
  - Ringkasan informasi: rating, waktu terbaik berkunjung, dan perkiraan biaya.
  - Deskripsi singkat dan daftar fasilitas yang tersedia.
  - Tombol simpan/hapus favorit dengan *haptic feedback*.
- **Favorit**
  - Lencana (*badge*) jumlah favorit pada bilah navigasi bawah.
  - Menampilkan seluruh destinasi yang ditandai sebagai favorit beserta *empty state* saat daftar kosong.
- **Profil**
  - Ubah nama pengguna melalui dialog.
  - Ringkasan statistik jumlah favorit dan total destinasi tersedia.
  - Pengaturan toggle notifikasi tempat baru, hapus semua favorit (dengan konfirmasi), dan dialog *Tentang aplikasi*.

---

## Destinasi Wisata (Data Contoh)

Aplikasi saat ini memuat 12 destinasi contoh di dalam memori (`lib/main.dart`):

| Kategori | Destinasi | Lokasi |
| --- | --- | --- |
| **Alam** | Gunung Bromo | Jawa Timur |
| **Alam** | Danau Toba | Sumatera Utara |
| **Alam** | Kawah Ijen | Jawa Timur |
| **Pantai** | Raja Ampat | Papua Barat Daya |
| **Pantai** | Pulau Komodo | Nusa Tenggara Timur |
| **Pantai** | Gili Trawangan | Nusa Tenggara Barat |
| **Budaya** | Candi Borobudur | Jawa Tengah |
| **Budaya** | Ubud | Bali |
| **Budaya** | Tana Toraja | Sulawesi Selatan |
| **Kota** | Kota Tua Jakarta | DKI Jakarta |
| **Kota** | Kota Lama Semarang | Jawa Tengah |
| **Kota** | Jalan Braga | Jawa Barat |

> **Catatan:** Data rating, perkiraan biaya, dan waktu terbaik pada aplikasi ini merupakan data contoh statis dan belum terhubung ke API atau penyimpanan lokal persisten.

---

## Teknologi & Dependensi

- **Framework:** Flutter (Material 3)
- **Dart SDK:** `^3.14.2`
- **Dependensi (`pubspec.yaml`):**
  - `material_ui: ^1.1.0`
  - `cupertino_icons: ^1.0.8`
- **Dev Dependencies:**
  - `flutter_test`
  - `flutter_lints: ^6.0.0`

---

## Struktur Proyek

```text
mobile_first/
├── android/            # Konfigurasi platform Android
├── ios/                # Konfigurasi platform iOS
├── web/                # Konfigurasi platform Web
├── macos/              # Konfigurasi platform macOS
├── linux/              # Konfigurasi platform Linux
├── windows/            # Konfigurasi platform Windows
├── lib/
│   └── main.dart       # Seluruh UI, model data, dan logika aplikasi Jelajah
├── test/
│   └── widget_test.dart
├── analysis_options.yaml
└── pubspec.yaml
```

---

## Cara Menjalankan

### Prasyarat

- [Flutter SDK](https://docs.flutter.dev/get-started/install) dengan Dart SDK `^3.14.2`
- Emulator Android / iOS Simulator / perangkat fisik, atau Chrome untuk target web

### Langkah Instalasi

1. **Clone repositori ini:**
   ```bash
   git clone https://github.com/<username>/<repo-name>.git
   cd mobile_first
   ```

2. **Unduh dependensi:**
   ```bash
   flutter pub get
   ```

3. **Jalankan aplikasi:**
   ```bash
   flutter run
   ```
   Untuk menjalankan di browser (Flutter Web):
   ```bash
   flutter run -d chrome
   ```
   Untuk membuat build static website (`build/web/`):
   ```bash
   flutter build web
   ```
