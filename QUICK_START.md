# Quick Start Guide

Get up and running with this Flutter boilerplate in minutes!

## 🚀 Installation

### 1. Prerequisites

Ensure you have the following installed:
- Flutter SDK (>=3.5.0)
- Dart SDK
- Android Studio or VS Code
- Git

Check your Flutter installation:
```bash
flutter doctor
```

### 2. Clone the Repository

```bash
git clone https://github.com/yourusername/flutter_boilerplate.git
cd flutter_boilerplate
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Run the App

```bash
# For development
flutter run

# For specific device
flutter run -d chrome
flutter run -d android
flutter run -d ios
```

## 📱 First Steps

### 1. Explore the Example Feature

The boilerplate includes a Posts feature that demonstrates the complete architecture:

- **Domain Layer**: `lib/features/posts/domain/`
- **Data Layer**: `lib/features/posts/data/`
- **Presentation Layer**: `lib/features/posts/presentation/`

### 2. Understand the Architecture

```
lib/
├── config/              # App configuration (routes, themes)
├── core/                # Shared utilities
│   ├── constants/       # App constants
│   ├── di/              # Dependency injection
│   ├── error/           # Error handling
│   ├── network/         # API service, Dio client
│   ├── usecases/        # Base use case
│   └── utils/           # Utilities
├── features/            # Features (Clean Architecture)
│   └── posts/
│       ├── data/        # Data layer
│       ├── domain/      # Business logic
│       └── presentation/# UI layer
└── main.dart            # App entry point
```

### 3. Customize for Your Project

#### Update App Name
1. Edit `pubspec.yaml`:
```yaml
name: your_app_name
description: Your app description
```

2. Update in code:
```dart
// lib/core/utils/app_strings.dart
static const String appName = 'Your App Name';
```

#### Configure API
Edit `lib/core/constants/api_constants.dart`:
```dart
static const String baseUrl = 'https://your-api.com';
```

#### Update Theme
Edit `lib/config/themes/app_theme.dart`:
```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: Colors.yourColor, // Change this
  brightness: Brightness.light,
),
```

## 🎯 Adding Your First Feature

### Step 1: Create Feature Structure

```bash
mkdir -p lib/features/your_feature/{data/{datasources,models,repositories},domain/{entities,repositories,usecases},presentation/{cubit,pages,widgets}}
```

### Step 2: Domain Layer

Create entity (`lib/features/your_feature/domain/entities/item.dart`):
```dart
import 'package:equatable/equatable.dart';

class Item extends Equatable {
  final int id;
  final String name;

  const Item({required this.id, required this.name});

  @override
  List<Object> get props => [id, name];
}
```

### Step 3: Data Layer

Create model (`lib/features/your_feature/data/models/item_model.dart`):
```dart
import '../../domain/entities/item.dart';

class ItemModel extends Item {
  const ItemModel({required super.id, required super.name});

  factory ItemModel.fromJson(Map<String, dynamic> json) {
    return ItemModel(
      id: json['id'] as int,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}
```

### Step 4: Presentation Layer

Create Cubit and pages following the Posts example.

### Step 5: Register Dependencies

Add to `lib/core/di/injection_container.dart`:
```dart
// Cubit
sl.registerFactory(() => YourCubit(getItems: sl()));

// Use case
sl.registerLazySingleton(() => GetItems(sl()));

// Repository
sl.registerLazySingleton<ItemRepository>(
  () => ItemRepositoryImpl(
    remoteDataSource: sl(),
    networkInfo: sl(),
  ),
);
```

### Step 6: Add Route

Edit `lib/config/routes/app_router.dart`:
```dart
GoRoute(
  path: '/items',
  name: 'items',
  pageBuilder: (context, state) => MaterialPage(
    key: state.pageKey,
    child: const ItemsPage(),
  ),
),
```

## 🧪 Development Workflow

### Check Code Quality

```bash
# Analyze code
flutter analyze

# Format code
flutter format .

# Run tests (when you add them)
flutter test
```

### Hot Reload

When the app is running, press:
- `r` - Hot reload
- `R` - Hot restart
- `q` - Quit

## 📚 Learn More

- [Architecture Documentation](README.md)
- [API Service Guide](docs/API_SERVICE.md)
- [Routing Guide](docs/ROUTING.md)
- [Contributing Guidelines](CONTRIBUTING.md)

## 🐛 Troubleshooting

### Common Issues

**Issue**: "Waiting for another flutter command to release the startup lock"
```bash
killall -9 dart
```

**Issue**: Dependencies not resolving
```bash
flutter clean
flutter pub get
```

**Issue**: Platform-specific errors
```bash
# Android
cd android && ./gradlew clean && cd ..

# iOS
cd ios && pod install && cd ..
```

## 🎨 Useful Commands

```bash
# Generate icons
flutter pub run flutter_launcher_icons

# Build APK
flutter build apk

# Build iOS
flutter build ios

# Build Web
flutter build web

# Check outdated packages
flutter pub outdated
```

## 🤝 Next Steps

1. Read the [full documentation](README.md)
2. Explore the example Posts feature
3. Build your first feature
4. Set up CI/CD for your project
5. Add tests for your features

## 💡 Tips

- Use BLoC DevTools for debugging state
- Enable debug logging in development
- Follow the existing code structure
- Write tests as you develop
- Keep dependencies updated

---

**Happy coding! 🎉**

Need help? Check the documentation or open an issue on GitHub.

