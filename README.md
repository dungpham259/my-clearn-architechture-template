# Voice Memory

**Voice Memory** là một ứng dụng Flutter cho phép ghi âm và lưu trữ những khoảnh khắc âm thanh đáng nhớ với khả năng đồng bộ cloud.

## ✨ Tính năng chính

- 🎤 **Ghi âm chất lượng cao**: Ghi âm với định dạng AAC-LC, 44.1kHz
- ☁️ **Đồng bộ Cloud**: Tự động backup lên Firebase Storage
- 🏷️ **Hệ thống Tag**: Phân loại và tìm kiếm recordings dễ dàng
- 🔐 **Xác thực bảo mật**: Đăng nhập Email/Google với Firebase Auth
- 📱 **Responsive UI**: Tối ưu cho mọi kích thước màn hình
- 🌙 **Dark Mode**: Hỗ trợ giao diện sáng/tối

## 🏗️ Kiến trúc

Dự án sử dụng **Clean Architecture** với 3 layers:

```
lib/
├── app_core/           # Core utilities, constants, exceptions
├── data/               # Data sources & repository implementations  
├── domain/             # Entities, repositories & use cases
├── presentation/       # UI, BLoC, pages & widgets
└── core/              # Dependency injection
```

### Công nghệ sử dụng

- **Flutter 3.27+** với Dart 3.6+
- **State Management**: Flutter BLoC + Cubit
- **Dependency Injection**: GetIt
- **Local Storage**: Hive
- **Cloud**: Firebase (Auth, Storage)
- **Audio**: Record + JustAudio
- **Architecture**: Clean Architecture với Repository Pattern

## 🚀 Cài đặt

### Prerequisites

- Flutter SDK >=3.27.0
- Dart SDK >=3.6.0
- Firebase project (cho Authentication & Storage)

### Bước 1: Clone repository

```bash
git clone <repository-url>
cd voice_memory
```

### Bước 2: Install dependencies

```bash
flutter pub get
```

### Bước 3: Generate code

```bash
flutter packages pub run build_runner build
```

### Bước 4: Firebase setup

1. Tạo Firebase project tại [Firebase Console](https://console.firebase.google.com)
2. Enable Authentication (Email/Password + Google)
3. Enable Firebase Storage
4. Download `google-services.json` (Android) và `GoogleService-Info.plist` (iOS)
5. Đặt files vào đúng thư mục theo hướng dẫn Firebase

### Bước 5: Run app

```bash
flutter run
```

## 🛠️ Development

### Code Generation

Khi thêm/sửa entities hoặc data classes:

```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

### Folder Structure Detail

```
lib/
├── app_core/
│   ├── bases/          # BaseCubit, BaseState
│   ├── constants/      # App constants
│   ├── utils/          # Utilities (file, date, permission)
│   ├── use_case/       # UseCase abstraction
│   └── exception/      # Custom exceptions
├── data/
│   ├── data_sources/
│   │   ├── local/      # Hive local storage
│   │   └── network/    # Firebase data source
│   └── repositories/   # Repository implementations
├── domain/
│   ├── entities/       # AudioRecording, Tag, User
│   ├── repositories/   # Repository abstractions
│   └── use_cases/      # Business logic
├── presentation/
│   ├── pages/          # App screens với BLoC
│   ├── widgets/        # Reusable components
│   └── navigation/     # App routing
└── core/
    └── di/            # Dependency injection setup
```

## 📦 Dependencies chính

```yaml
# State Management
flutter_bloc: ^8.1.6
get_it: ^8.0.2

# Audio
record: ^5.1.2
just_audio: ^0.9.40
permission_handler: ^12.0.2

# Firebase
firebase_core: ^3.6.0
firebase_auth: ^5.3.1
firebase_storage: ^12.3.4

# Local Storage  
hive: ^2.2.3
hive_flutter: ^1.1.0

# UI
flutter_screenutil: ^5.9.3
```

## 🔨 Build & Release

### Android

```bash
flutter build apk --release
flutter build appbundle --release
```

### iOS

```bash
flutter build ios --release
```

## 🤝 Contributing

1. Fork repository
2. Tạo feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push branch (`git push origin feature/amazing-feature`)
5. Tạo Pull Request

## 📄 License

[Thêm license ở đây]

## 📞 Support

Nếu có vấn đề, hãy tạo issue tại [GitHub Issues](../../issues)