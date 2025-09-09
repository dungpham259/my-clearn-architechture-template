# Voice Memory

**Voice Memory** is a Flutter application for recording and storing memorable audio moments with cloud synchronization capabilities.

## ✨ Key Features

- 🎤 **High-Quality Recording**: Record audio in AAC-LC format at 44.1kHz
- ☁️ **Cloud Sync**: Automatic backup to Firebase Storage
- 🏷️ **Tagging System**: Categorize and search recordings easily
- 🔐 **Secure Authentication**: Email/Google sign-in with Firebase Auth
- 📱 **Responsive UI**: Optimized for all screen sizes
- 🌙 **Dark Mode**: Support for light/dark theme switching
- 🔄 **Offline Support**: Local storage with Hive for offline functionality

## 🏗️ Architecture

This project implements **Clean Architecture** with three distinct layers:

```
lib/
├── app_core/           # Cross-cutting concerns, utilities, base classes
├── data/               # Data sources & repository implementations  
├── domain/             # Business logic, entities & repository contracts
└── presentation/       # UI layer with BLoC pattern
```

### Tech Stack

- **Flutter 3.27+** with Dart 3.6+
- **State Management**: Flutter BLoC + Cubit Pattern
- **Dependency Injection**: GetIt with Injectable
- **Local Storage**: Hive with code generation
- **Cloud Services**: Firebase (Auth + Storage)
- **Audio Processing**: Record + Just Audio packages
- **Architecture**: Clean Architecture with Repository Pattern
- **Navigation**: GoRouter with authentication guards

## 🚀 Getting Started

### Prerequisites

- Flutter SDK >=3.27.0
- Dart SDK >=3.6.0
- Firebase project (for Authentication & Storage)
- Android Studio / Xcode for platform-specific builds

### Step 1: Clone Repository

```bash
git clone <repository-url>
cd voice_memory
```

### Step 2: Install Dependencies

```bash
flutter pub get
```

### Step 3: Generate Code

```bash
flutter packages pub run build_runner build
```

### Step 4: Firebase Setup

1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com)
2. Enable Authentication (Email/Password + Google Sign-in)
3. Enable Firebase Storage with appropriate rules
4. Download configuration files:
   - `google-services.json` for Android → `android/app/`
   - `GoogleService-Info.plist` for iOS → `ios/Runner/`
5. Configure Firebase options in `lib/firebase_options.dart`

### Step 5: Run the Application

```bash
flutter run
```

## 🛠️ Development

### Code Generation

When adding/modifying entities or data classes:

```bash
# Generate code with conflict resolution
flutter packages pub run build_runner build --delete-conflicting-outputs

# Watch for changes during development
flutter packages pub run build_runner watch
```

### Project Structure

```
lib/
├── app_core/                    # Core application utilities
│   ├── bases/                   # Base classes (BaseBloc, BaseState)
│   ├── constants/               # Application constants
│   ├── di/                      # Dependency injection setup
│   ├── exception/               # Custom exception classes
│   ├── use_case/                # Base use case abstraction
│   └── utils/                   # Utility functions
├── data/
│   ├── data_sources/
│   │   ├── local/               # Hive local data source
│   │   └── network/             # Firebase remote data source
│   └── repositories/            # Repository implementations
├── domain/
│   ├── entities/                # Business entities (AudioRecording, User, etc.)
│   ├── repositories/            # Repository contracts
│   └── use_cases/               # Business logic use cases
│       ├── audio/               # Audio-related use cases
│       ├── auth/                # Authentication use cases
│       └── cloud/               # Cloud sync use cases
└── presentation/
    ├── globals/                 # Global state management
    │   ├── global_states/       # Global BLoCs (Auth, System)
    │   ├── listeners/           # Global event listeners
    │   └── selectors/           # State selectors
    ├── navigation/              # Routing configuration
    ├── pages/                   # Application screens with BLoCs
    │   ├── auth/                # Authentication pages
    │   ├── home/                # Home page with recording functionality
    │   ├── onboarding/          # Onboarding flow
    │   └── splash/              # Splash screen
    ├── theme/                   # Application theming
    └── widgets/                 # Reusable UI components
```

### Development Commands

```bash
# Run code analysis
flutter analyze

# Run tests
flutter test

# Check for outdated packages
flutter pub outdated

# Clean build artifacts
flutter clean
flutter pub get
```

## 📦 Key Dependencies

### Core Dependencies
```yaml
# Framework
flutter:
  sdk: flutter

# State Management
flutter_bloc: ^8.1.6
get_it: ^8.0.2
injectable: ^2.4.4

# Audio Processing
record: ^5.1.2
just_audio: ^0.9.40
permission_handler: ^12.0.2

# Firebase Services
firebase_core: ^3.6.0
firebase_auth: ^5.3.1
firebase_storage: ^12.3.4
google_sign_in: ^6.2.1

# Local Storage  
hive: ^2.2.3
hive_flutter: ^1.1.0

# Navigation
go_router: ^14.6.1

# UI Framework
flutter_screenutil: ^5.9.3
loader_overlay: ^4.0.1

# Utilities
uuid: ^4.5.1
freezed_annotation: ^2.4.4
```

### Development Dependencies
```yaml
# Code Generation
build_runner: ^2.4.13
freezed: ^2.5.7
json_serializable: ^6.8.0
hive_generator: ^2.0.1
injectable_generator: ^2.6.2

# Testing
flutter_test:
  sdk: flutter
mockito: ^5.4.4

# Linting
flutter_lints: ^5.0.0
```

## 🔨 Build & Release

### Android Build

```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release

# App Bundle for Play Store
flutter build appbundle --release
```

### iOS Build

```bash
# Debug build
flutter build ios --debug

# Release build
flutter build ios --release
```

### Build Configuration

Make sure to configure:
- Signing certificates for iOS
- Keystore for Android
- App icons and splash screens
- Permissions in platform-specific manifests

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run integration tests
flutter test integration_test
```

## 📋 Features Roadmap

- [x] Audio recording and playback
- [x] Firebase authentication (Email/Google)
- [x] Cloud storage synchronization
- [x] Offline support with Hive
- [x] Responsive UI design
- [x] Dark mode support
- [ ] Audio transcription
- [ ] Advanced search functionality
- [ ] Audio sharing capabilities
- [ ] Folder organization
- [ ] Export to multiple formats

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Development Guidelines

- Follow Clean Architecture principles
- Use BLoC pattern for state management
- Write unit tests for business logic
- Follow Dart/Flutter best practices
- Use meaningful commit messages
- Document public APIs

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🐛 Issues & Support

If you encounter any issues or have questions:

1. Check existing [GitHub Issues](../../issues)
2. Create a new issue with detailed information
3. Include steps to reproduce the problem
4. Provide device/platform information

## 📞 Contact

For additional support or questions, feel free to reach out through the GitHub issues page.

---

**Built with ❤️ using Flutter and Clean Architecture principles.**