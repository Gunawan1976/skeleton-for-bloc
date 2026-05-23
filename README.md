# Flutter BLoC Enterprise Template

Template ini adalah pondasi proyek Flutter yang disiapkan khusus untuk pengembangan skala besar (Enterprise-ready) dengan memisahkan *logic*, *data*, dan *UI* secara rapi. 

Template ini mengutamakan skalabilitas, kemudahan maintenance, dan pengujian (testability) dengan berpegang pada prinsip Clean Architecture dan BLoC State Management.

---

## 🛠️ Tech Stack & Library Utama

Template ini menggunakan beberapa package standar industri untuk menopang sistem aplikasi:

- **State Management:** [`flutter_bloc`](https://pub.dev/packages/flutter_bloc) - Mengelola state aplikasi secara prediktif dan reaktif.
- **Dependency Injection:** [`get_it`](https://pub.dev/packages/get_it) - Bertindak sebagai Service Locator untuk memudahkan injeksi dependensi.
- **Networking/HTTP:** [`dio`](https://pub.dev/packages/dio) - Library HTTP client yang *powerful* untuk mengelola API request & response, lengkap dengan custom interceptor.
- **Routing:** [`go_router`](https://pub.dev/packages/go_router) - Mengatur navigasi deklaratif yang mendukung *nested navigation* (seperti `StatefulShellRoute` untuk bottom bar).
- **Data Model & Generation:** [`freezed`](https://pub.dev/packages/freezed) & `json_serializable` - Membuat model data yang *immutable* secara otomatis.
- **Local Storage:** [`flutter_secure_storage`](https://pub.dev/packages/flutter_secure_storage) - Menyimpan data sensitif (seperti token akses) dengan aman.
- **UI Responsif:** [`flutter_screenutil`](https://pub.dev/packages/flutter_screenutil) - Membuat ukuran font dan widget responsif di berbagai resolusi layar.

---

## 📂 Struktur Direktori

Proyek ini disusun dengan pemisahan struktur berdasarkan fitur (Feature-based structure):

```text
lib/
│
├── core/                   # Inti aplikasi (hal-hal fundamental)
│   ├── network/            # Konfigurasi Dio, Interceptor, & Setup GetIt (injection.dart)
│   ├── utils/              # Helper functions, formatters, Constants, dan Router Configuration
│   └── enum.dart           # Global enums
│
├── features/               # Tempat setiap module/fitur aplikasi berada
│   ├── index/              # Pengaturan Bottom Navigation Bar utama
│   ├── root/               # Root BLoC untuk Global actions (seperti Global Snackbar)
│   ├── home/               # (Skeleton) Contoh fitur Home
│   └── settings/           # (Skeleton) Contoh fitur Settings
│
├── shared/                 # Komponen yang dapat di-reuse lintas fitur
│   ├── widget/             # Custom Button, Custom TextField, Custom Dialogs, dll.
│   └── enum.dart           # Enum spesifik untuk komponen UI
│
└── main.dart               # Entry point aplikasi & inisialisasi Root Provider
```

Setiap folder di dalam `features/` direkomendasikan memiliki sub-struktur *Clean Architecture* dasar:
```text
features/[nama_fitur]/
    ├── data/               # Repositories implementation & API sources
    ├── domain/             # Entities, Repositories interface, & UseCases
    └── presentation/       # Pages (UI), Widgets, dan BLoC/Cubit
```

---

## 🚀 Cara Penggunaan

### 1. Inisialisasi Proyek
Jalankan perintah ini setelah men-clone atau membuat proyek baru dari template ini:
```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

*(Perintah `build_runner` diwajibkan jika Anda mengubah atau membuat model baru yang menggunakan `freezed` atau `json_serializable`)*.

### 2. Mendaftarkan Fitur Baru (Dependency Injection)
Setiap kali Anda membuat `Service`, `Repository`, `UseCase`, atau `BLoC` baru, daftarkan kelas-kelas tersebut ke dalam *Service Locator* di `lib/core/network/injection.dart`:

```dart
// Contoh mendaftarkan fitur Auth
locator.registerLazySingleton<AuthApiServices>(() => AuthApiServiceImpl(locator<Dio>()));
locator.registerLazySingleton<AuthRepository>(() => AuthRepositoryImp(authApiServices: locator<AuthApiServices>()));

locator.registerLazySingleton(() => LoginUseCase(locator<AuthRepository>()));

locator.registerFactory<AuthBloc>(() => AuthBloc(loginUseCase: locator<LoginUseCase>()));
```

### 3. Menambahkan Route Baru
Buka file `lib/core/utils/app_router.dart` dan tambahkan `GoRoute` baru di dalam konfigurasi router.

```dart
GoRoute(
  path: '/profile',
  name: 'profile',
  builder: (context, state) => const ProfilePage(),
),
```

### 4. Menggunakan Global Snackbar (RootBloc)
Anda tidak perlu lagi membuat `ScaffoldMessenger` berulang-ulang di setiap UI. Jika terjadi *Error* di level network atau di BLoC, Anda bisa memanggil Global Snackbar:

```dart
// Di dalam UI
UtilsHelper.rootBloc.add(const ShowSnackBarEvent("Gagal memuat data!"));

// Di dalam BLoC/Interceptor
UtilsHelper.rootBloc.add(const ShowSnackBarEvent("Session expired, silakan login ulang"));
```

---

## 🔒 Security & Token Handling
Template ini sudah dilengkapi `LoggingInterceptors` di dalam `core/network/logging_interceptor.dart`. 
Interceptor ini otomatis:
1. Menyisipkan `Bearer Token` dari `flutter_secure_storage` pada setiap request API.
2. Mendengarkan balasan *error* `401 Unauthorized`.
3. Secara otomatis me-refresh token ketika kadaluarsa, lalu mencoba ulang *request* awal tanpa mengganggu pengalaman pengguna. Jika refresh token gagal, sesi akan otomatis dibersihkan.
