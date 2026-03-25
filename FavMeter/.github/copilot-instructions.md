# Flutter Project Setup Instructions

## Checklist

- [x] Create copilot-instructions.md file
- [x] Scaffold Flutter project structure
- [x] Install Flutter dependencies
- [x] Verify project compilation
- [x] Update README.md documentation

## Project Overview
FavMeter is a Flutter application for managing favorite items and ratings.

## Getting Started

### Prerequisites
- Flutter SDK (latest)
- Dart SDK
- iOS or Android development environment

### Running the App
```bash
flutter run
```

### Running Tests
```bash
flutter test
```

### Build Release
```bash
flutter build ios    # For iOS
flutter build apk    # For Android
```

## Development Guidelines
- Use Flutter best practices for widget organization
- Follow Dart code style conventions (see [Effective Dart](https://dart.dev/guides/language/effective-dart))
- Organize code into logical feature modules
- Keep UI components reusable and stateless where possible
- Write unit tests for business logic

## Project Structure
```
lib/
  ├── main.dart          # App entry point
  └── [features]/        # Feature modules (add as needed)
test/
  └── widget_test.dart   # Widget and unit tests
```

## Key Features
- Multi-platform support (iOS, Android, Web, macOS, Linux, Windows)
- Clean architecture with feature-based organization
- Dart static analysis enabled

## Useful Commands
- `flutter analyze` - Run static analysis
- `flutter pub get` - Get dependencies
- `flutter clean` - Clean build files
- `flutter doctor` - Check Flutter environment
