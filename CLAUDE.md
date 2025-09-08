# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Build & Development Commands

```bash
# Install dependencies
flutter pub get

# Generate code (Hive, Freezed, Injectable, etc.)
flutter packages pub run build_runner build

# Force rebuild with conflicts resolution
flutter packages pub run build_runner build --delete-conflicting-outputs

# Run the app
flutter run

# Run tests
flutter test

# Code analysis
flutter analyze

# Build for production
flutter build apk --release          # Android APK
flutter build appbundle --release    # Android App Bundle
flutter build ios --release          # iOS
```

## Architecture Overview

This is a Flutter application implementing **Clean Architecture** with three distinct layers:

### Layer Structure
```
lib/
├── app_core/           # Cross-cutting concerns and utilities
├── data/               # Data sources and repository implementations
├── domain/             # Business logic, entities, and abstract repositories
└── presentation/       # UI layer with BLoC pattern
```

### Key Architectural Patterns

**Clean Architecture**: Strict separation of concerns with dependency inversion
- `domain/` contains business logic and abstractions
- `data/` implements domain interfaces and handles external data
- `presentation/` handles UI and user interactions

**BLoC Pattern**: State management using flutter_bloc
- Global BLoCs in `presentation/globals/global_states/`
- Page-specific BLoCs co-located with their respective pages
- Base classes in `app_core/bases/`

**Repository Pattern**: Abstract repositories in `domain/repositories/` with implementations in `data/repositories/`

**Dependency Injection**: Using GetIt with manual setup in `lib/app_core/di/injection.dart`
- Repositories, use cases, and BLoCs are registered
- Global BLoCs are singletons, page BLoCs are factories

### Data Management

**Local Storage**: Hive for offline data persistence
- Initialized in dependency injection setup
- Accessed through `LocalDataSource` abstraction

**Remote Data**: Firebase for authentication and cloud storage
- Firebase Auth for user authentication (Email/Google)
- Firebase Storage for audio file backup
- Accessed through `FirebaseDataSource` abstraction

**Audio Handling**: 
- Recording with `record` package
- Playback with `just_audio` package
- Permission handling with `permission_handler`

## Core Technologies

- **Flutter 3.27+** with Dart 3.6+
- **State Management**: flutter_bloc with BLoC/Cubit pattern
- **DI**: GetIt with manual registration
- **Local Storage**: Hive with code generation
- **Audio**: record + just_audio
- **Cloud**: Firebase (Auth + Storage)
- **Navigation**: go_router
- **UI**: flutter_screenutil for responsive design

## Development Workflow

1. **Adding New Features**: 
   - Create use case in `domain/use_cases/`
   - Implement in repository (`data/repositories/`)
   - Register in DI container
   - Create BLoC in presentation layer

2. **Data Models**:
   - Define entities in `domain/entities/`
   - Use Freezed for data classes
   - Run build_runner after changes

3. **State Management**:
   - Use provided base classes in `app_core/bases/`
   - Follow BLoC pattern conventions
   - Register new BLoCs in dependency injection

## Firebase Setup Requirements

The app requires Firebase configuration:
1. Firebase project with Authentication (Email/Google) and Storage enabled
2. `google-services.json` for Android
3. `GoogleService-Info.plist` for iOS
4. Firebase options configured in `lib/firebase_options.dart`