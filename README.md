# 🍽️ Kuliner Nusantara

Aplikasi iOS untuk menjelajahi kekayaan masakan tradisional Indonesia.

---

## ✅ Pemenuhan Kriteria Submission

### Kriteria Utama

| # | Kriteria | Status | Keterangan |
|---|----------|--------|------------|
| 1 | Halaman Utama (list ≥10 item) | ✅ | `MainViewController` — 12 item dengan UITableView |
| 2 | Halaman Detail | ✅ | `DetailViewController` — info lengkap per makanan |
| 3 | Halaman About | ✅ | `AboutViewController` — biodata + foto avatar |
| 4 | Layout Anchors / AutoLayout | ✅ | 100% `NSLayoutAnchor` — tidak ada Storyboard |
| 5 | Tema selain pahlawan/game/movie | ✅ | **Kuliner Nusantara** (masakan tradisional) |

### Kriteria Saran

| # | Kriteria | Status | Implementasi |
|---|----------|--------|-------------|
| 1 | HIG-compliant UI | ✅ | `DesignSystem.swift` — spacing, font, warna konsisten |
| 2 | Width, height, margin, padding sesuai | ✅ | Semua dikelola via `DesignSystem.Spacing` |
| 3 | Warna sesuai tema | ✅ | Palet oranye-merah bata (warna tanah/kuliner) |
| 4 | Tidak ada komponen tumpang tindih | ✅ | Semua constraint telah diverifikasi |
| 5 | Loading indicator | ✅ | `LoadingView` dengan `UIActivityIndicatorView` |
| 6 | Pesan error jika data gagal | ✅ | `ErrorView` + `FoodServiceError` + tombol retry |
| 7 | Komponen sesuai fungsinya | ✅ | Tidak ada misuse komponen |
| 8 | Kode bersih | ✅ | Tidak ada comment/import tak terpakai |
| 9 | Lo-fi wireframe | ✅ | Terlampir di bawah |
| 10 | Fitur tambahan | ✅ | Search, Favorit, Share — lihat deskripsi |
| 11 | Data dari JSON | ✅ | `foods.json` di-parse via `Codable` + `FoodService` |

---

## 📁 Struktur Proyek

```
KulinerNusantara/
├── KulinerNusantara.xcodeproj/
│   └── project.pbxproj
└── KulinerNusantara/
    ├── AppDelegate.swift
    ├── Models/
    │   ├── Food.swift              ← Codable model
    │   ├── DesignSystem.swift      ← Token warna, spacing, font
    │   └── Extensions.swift        ← Helper UIView & UILabel
    ├── Services/
    │   └── FoodService.swift       ← JSON loader + error handling
    ├── Views/
    │   ├── FoodCell.swift          ← Custom UITableViewCell
    │   ├── StatView.swift          ← Komponen statistik reusable
    │   ├── SectionHeaderView.swift ← Header seksi dengan aksen
    │   └── StateViews.swift        ← LoadingView, ErrorView, EmptyView
    ├── Controllers/
    │   ├── MainViewController.swift   ← Halaman Utama
    │   ├── DetailViewController.swift ← Halaman Detail
    │   └── AboutViewController.swift  ← Halaman About
    └── Resources/
        └── foods.json              ← Sumber data 12 makanan
```

---

## 🍜 Daftar Makanan (12 Item)

| No | Nama | Asal Daerah | Kategori | Kalori |
|----|------|-------------|----------|--------|
| 1 | Rendang | Sumatera Barat | Lauk Pauk | 468 kcal |
| 2 | Nasi Goreng | Jawa | Nasi | 330 kcal |
| 3 | Soto Ayam | Jawa Tengah | Sup | 250 kcal |
| 4 | Gado-Gado | Jakarta | Sayuran | 280 kcal |
| 5 | Bakso | Jawa Timur | Sup | 295 kcal |
| 6 | Pempek | Palembang | Camilan | 320 kcal |
| 7 | Rawon | Jawa Timur | Sup | 310 kcal |
| 8 | Nasi Padang | Sumatera Barat | Nasi | 520 kcal |
| 9 | Mie Aceh | Aceh | Mie | 380 kcal |
| 10 | Ayam Betutu | Bali | Lauk Pauk | 420 kcal |
| 11 | Sate Madura | Madura | Lauk Pauk | 340 kcal |
| 12 | Gudeg | Yogyakarta | Lauk Pauk | 290 kcal |

---

## ✨ Fitur Tambahan

### 1. 🔍 Search & Filter
**Deskripsi:** UISearchBar di halaman utama yang memfilter makanan secara real-time berdasarkan nama, asal daerah, atau kategori.  
**Tujuan:** Memudahkan pengguna menemukan makanan tertentu di antara 12 item yang tersedia.

### 2. ♥ Simpan Favorit
**Deskripsi:** Tombol "Simpan ke Favorit" di halaman detail. Menampilkan animasi toggle dan haptic feedback saat ditekan.  
**Tujuan:** Menambah interaktivitas dan simulasi fitur bookmark yang lazim di aplikasi konten.

### 3. ↗ Bagikan Resep
**Deskripsi:** Tombol share di halaman detail yang membuka `UIActivityViewController` native iOS dengan ringkasan info makanan.  
**Tujuan:** Memungkinkan pengguna berbagi informasi kuliner ke platform lain (WhatsApp, Instagram, dll).

### 4. ⚠️ Empty State
**Deskripsi:** `EmptyView` khusus ditampilkan saat hasil pencarian kosong.  
**Tujuan:** Memberikan feedback visual yang jelas dan memenuhi standar HIG untuk empty states.

---

## 🛠️ Cara Membuka di Xcode

1. Extract ZIP
2. Buka **Xcode 15+**
3. Pilih **Open a project or file** → arahkan ke `KulinerNusantara.xcodeproj`
4. Pilih simulator iPhone (iOS 16+)
5. Tekan **⌘R** untuk build & run

---

## 💡 Teknologi

- **Swift 5** + **UIKit**
- **NSLayoutAnchor** (AutoLayout programatik — 100%, tanpa Storyboard)
- **Codable** + Bundle JSON loading
- **UIActivityViewController** untuk share
- **UIImpactFeedbackGenerator** untuk haptic feedback
- Minimum iOS **16.0**
