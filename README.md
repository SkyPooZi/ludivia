# Ludivia

**Game Collection & Backlog Tracker** untuk Android, dibuat dengan Flutter.

Ludivia membantu gamer yang koleksinya menumpuk setelah diskon: catat game yang dimiliki, beri status, rekam sesi bermain, dan lihat berapa jam waktu yang benar-benar dihabiskan. Semua data disimpan lokal di SQLite, jadi aplikasi jalan penuh tanpa internet. Cadangan Firebase dan impor Steam bersifat opsional.

## Tim

**Rongawi Kuno**: Moch Siril Wafa Zidane Feliano (5053251041) dan Muhammad Farel Al Farisi (5053251043).


## Fitur

- **Koleksi**: daftar game dengan filter status, pencarian real-time, pengurutan (terakhir dimainkan, judul, rating, jam main, terbaru), dan kartu "Lanjutkan" untuk game yang sedang dimainkan.
- **Status game**: Belum Main, Sedang Main, Tamat, Ditinggalkan. Status Tamat otomatis mengisi progres 100%, dan sesi pertama pada game Belum Main mengubah statusnya menjadi Sedang Main.
- **Detail game**: progres, rating 1 sampai 5, ulasan, dan riwayat sesi. Catat sesi (tanggal, durasi, progres, catatan) lewat bottom sheet.
- **Form game**: judul, platform, genre, status, tanggal dan harga beli, penanda dibeli saat diskon, bab sekarang dan total bab, catatan, serta cover dari galeri atau kamera.
- **Backlog**: pilihan "Main apa malam ini?" yang bisa diacak dan daftar game yang paling lama menganggur.
- **Statistik**: grafik jam main 7 hari, 30 hari, atau tahun ini, sebaran status, dan tiga game yang paling sering dimainkan.
- **Profil**: nama, target main mingguan, pengingat backlog (notifikasi lokal tiap Jumat 20.00), tema gelap, terang, atau ikut sistem, dan ekspor koleksi ke CSV.
- **Impor Steam** (opsional): tarik game dan jam main dari akun Steam lewat Steam Web API.
- **Cadangan Firebase** (opsional): login email dan password, lalu backup dan restore koleksi ke Cloud Firestore.

Jam main tidak disimpan sebagai kolom; selalu dihitung dari total durasi sesi, jadi angkanya konsisten dengan riwayat.

## Teknologi

| Bagian | Yang dipakai |
|---|---|
| Framework | Flutter 3.50+, Dart 3.13+ |
| State management | `flutter_bloc`, `equatable`, `dartz` (`Either`) |
| Model, event, state | `freezed`, `json_serializable`, `build_runner` |
| Navigasi | `go_router`, `persistent_bottom_nav_bar_v2` |
| Database lokal | `sqflite` (SQLite) |
| Grafik | `fl_chart` |
| Jaringan | `dio` (Steam Web API), `connectivity_plus` |
| Backend opsional | `firebase_auth`, `cloud_firestore` |
| Lain-lain | `shimmer`, `rxdart`, `image_picker`, `flutter_local_notifications`, `share_plus`, `shared_preferences`, `get_storage` |

## Arsitektur

Ludivia memakai BLoC dengan clean architecture, dipisah per fitur.

```
lib/
├── common/        widget bersama, shimmer, theme dan text field cubit
├── config/        router (go_router), bloc_provider, bloc_observer
├── core/          database, network (Dio), exception, styles, helper, dan service
│                  (connectivity, firebase, notification, settings, storage)
├── features/
│   ├── game/        entity, model, repository, dan usecase bersama; layar detail dan form
│   ├── collection/
│   ├── backlog/
│   ├── statistics/
│   ├── profile/
│   ├── steam/
│   ├── backup/
│   ├── navigation/  bottom navigation
│   └── splash/
└── main.dart
```

Tiap fitur punya tiga lapisan:

```
<fitur>/
├── data/
│   ├── datasources/{local,remote}/   abstract class + implementasi
│   ├── models/                       @freezed + json_serializable
│   └── repositories/                 implementasi repository
├── domain/
│   ├── entities/                     Equatable, copyWith
│   ├── repositories/                 kontrak repository (abstract)
│   └── usecases/                     satu class per aksi, method execute()
└── presentation/pages/<page>/
    ├── bloc/                         bloc, event, state (freezed)
    ├── page/                         layar
    ├── shimmer/                      placeholder loading
    └── widget/
```

Alur data:

```
Screen → BLoC → UseCase.execute() → Repository → RepositoryImpl → DataSource → Model → Entity
```

Hasil tiap operasi dibungkus `Either<NetworkException, T>`; kegagalan validasi, database, autentikasi, dan jaringan semuanya lewat satu `NetworkException`. Semua BLoC didaftarkan di `config/bloc_provider.dart`, dan tiap layar menampilkan shimmer saat memuat serta pesan galat dengan tombol coba lagi bila gagal. Tab utama berlangganan `DatabaseManager.changes`, sehingga tampilan ikut berubah otomatis saat data berubah.

### Skema database

```
games(id, title, platform, genre, status, progress, progress_note, rating, review, note,
      created_at, purchase_date, price, bought_on_sale, cover_path, cover_url,
      current_chapter, total_chapters, steam_app_id UNIQUE)
 
play_sessions(id, game_id → games.id ON DELETE CASCADE, date, duration_minutes, note, source)
```

`source` bernilai `manual` atau `steam`. Sesi hasil impor Steam hanya membawa tanggal terakhir main, jadi tidak ikut grafik per periode tetapi tetap masuk total seluruh waktu.

## Memulai

### Prasyarat

- Flutter 3.50+ dan Android Studio dengan Android SDK
- Emulator atau perangkat Android

### Menjalankan

```bash
git clone <url-repo>
cd ludivia
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

File `*.freezed.dart` dan `*.g.dart` perlu dibuat ulang dengan `build_runner` setiap kali model, event, atau state berubah. Untuk membuat APK:

```bash
flutter build apk --release
```

### Core library desugaring

`flutter_local_notifications` membutuhkan core library desugaring. Di `android/app/build.gradle.kts`:

```kotlin
android {
    compileOptions {
        isCoreLibraryDesugaringEnabled = true
    }
}
 
dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
```

Tanpa ini build berhenti dengan pesan `requires core library desugaring to be enabled for :app`.

### Mengaktifkan Firebase (opsional)

Tanpa langkah ini aplikasi tetap berjalan normal; layar Cadangan hanya menampilkan petunjuk.

1. Buat project di [Firebase Console](https://console.firebase.google.com).
2. Aktifkan **Authentication → Email/Password**.
3. Buat **Cloud Firestore** (mode production, pilih lokasi terdekat).
4. Pasang [FlutterFire CLI](https://firebase.flutter.dev/docs/cli) lalu jalankan `flutterfire configure` di folder project dan pilih platform Android. Perintah ini membuat `firebase_options.dart` dan `google-services.json`; tidak ada API key yang perlu disimpan manual.
5. Pasang Security Rules agar tiap pengguna hanya bisa mengakses datanya sendiri:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{uid}/{document=**} {
      allow read, write: if request.auth != null && request.auth.uid == uid;
    }
  }
}
```

Data tersimpan di `users/{uid}/games`, `users/{uid}/sessions`, dan `users/{uid}/meta/backup`. Backup dan restore dijalankan manual lewat tombol. Cover dari galeri tidak ikut dicadangkan karena berupa path lokal; cover dari Steam tetap karena berupa URL.

### Impor Steam (opsional)

Tidak ada login Steam; cukup Steam ID dan API key. Buka Profil → **Impor dari Steam**:

1. Buat API key di [steamcommunity.com/dev/apikey](https://steamcommunity.com/dev/apikey).
2. Masukkan SteamID64, vanity URL, atau link profil. Vanity diubah ke SteamID64 lewat `ResolveVanityURL`.
3. Di Steam, atur **Game details** ke **Public**; profil privat membuat daftar game kosong.

Game baru masuk dengan platform "PC · Steam" dan cover dari CDN Steam. Game manual dengan judul yang sama ditautkan, bukan digandakan, dan status serta rating-nya tidak berubah. Impor ulang hanya memperbarui jam main.

API key disimpan di penyimpanan lokal perangkat tanpa enkripsi, jadi jangan pakai key yang juga dipakai di tempat lain.

## Pengujian

```bash
flutter test
```

57 tes otomatis mencakup repository SQLite (CRUD, jam main, cascade hapus, rating), filter dan urutan koleksi, pilihan Backlog, statistik per periode, impor Steam, backup dan restore, ekspor CSV, shimmer di lebar 320, 360, dan 412, serta satu smoke test alur utama di layar 360×800. Tes database memakai `sqflite_common_ffi`.

## Catatan

- Integrasi Firebase dan Steam diuji pada sisi logika lokalnya (upsert, backup dan restore ke SQLite); koneksi ke server sungguhan perlu dicoba dengan akun sendiri.
- Notifikasi terjadwal memakai mode inexact agar tidak membutuhkan izin alarm eksak, sehingga waktu tiba bisa bergeser beberapa menit.

## Rencana berikutnya

- Wishlist dan pencatatan harga.
- Pengambilan data game dari API database game publik.
- Pengingat untuk game yang lama tidak dimainkan.
