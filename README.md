# Flutter Boilerplate - Clean Architecture

A production-ready Flutter boilerplate project following Clean Architecture principles with BLoC/Cubit state management.

## 📱 Features

- **Clean Architecture**: Separation of concerns with three distinct layers (Presentation, Domain, Data)
- **BLoC/Cubit**: Predictable state management using flutter_bloc
- **Dependency Injection**: GetIt for easy dependency management
- **Error Handling**: Comprehensive error handling with Either type (dartz)
- **Network Layer**: Dio HTTP client with pretty logging and internet connectivity checking
- **API Service**: Type-safe generic API service layer with Dio
- **Local Caching**: SharedPreferences for offline support
- **Routing**: GoRouter for declarative routing with type safety
- **Theme Support**: Light and Dark theme configurations
- **Example Feature**: Posts feature demonstrating the complete architecture

## 🏗️ Architecture

This project follows **Clean Architecture** principles, which separate the code into three main layers:

### 1. Presentation Layer
- **UI Components**: Pages, Widgets
- **State Management**: Cubit (BLoC pattern)
- **Responsibilities**: Display data and handle user interactions

```
lib/features/[feature]/presentation/
  ├── cubit/          # State management
  ├── pages/          # Screen widgets
  └── widgets/        # Reusable UI components
```

### 2. Domain Layer
- **Entities**: Business objects
- **Repositories**: Abstract definitions
- **Use Cases**: Business logic
- **Responsibilities**: Core business logic, independent of frameworks

```
lib/features/[feature]/domain/
  ├── entities/       # Business models
  ├── repositories/   # Repository interfaces
  └── usecases/       # Business use cases
```

### 3. Data Layer
- **Models**: Data transfer objects
- **Data Sources**: Remote and Local data sources
- **Repository Implementations**: Concrete implementations
- **Responsibilities**: Data retrieval and storage

```
lib/features/[feature]/data/
  ├── models/         # Data models (extends entities)
  ├── datasources/    # Remote and local data sources
  └── repositories/   # Repository implementations
```

### Core Layer
Shared utilities and base classes used across features:

```
lib/core/
  ├── constants/      # API constants, app strings
  ├── di/             # Dependency injection setup
  ├── error/          # Error handling (failures, exceptions)
  ├── network/        # Network info, Dio client, API service
  ├── usecases/       # Base use case class
  └── utils/          # Utility functions
```

## 📂 Project Structure

```
lib/
├── config/
│   ├── routes/           # App routing
│   └── themes/           # App themes
├── core/
│   ├── constants/        # Constants
│   ├── di/               # Dependency injection
│   ├── error/            # Error handling
│   ├── network/          # Network utilities
│   ├── usecases/         # Base use case
│   └── utils/            # Utilities
├── features/
│   └── posts/            # Example feature
│       ├── data/
│       │   ├── datasources/
│       │   ├── models/
│       │   └── repositories/
│       ├── domain/
│       │   ├── entities/
│       │   ├── repositories/
│       │   └── usecases/
│       └── presentation/
│           ├── cubit/
│           ├── pages/
│           └── widgets/
└── main.dart             # App entry point
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>=3.5.0)
- Dart SDK
- Android Studio / VS Code
- Android SDK / Xcode (for iOS)

### Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/flutter_boilerplate.git
cd flutter_boilerplate
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## 📦 Dependencies

### State Management
- `flutter_bloc: ^8.1.6` - BLoC/Cubit state management
- `equatable: ^2.0.5` - Value equality

### Functional Programming
- `dartz: ^0.10.1` - Functional programming (Either, Option, etc.)

### Dependency Injection
- `get_it: ^7.7.0` - Service locator

### Network
- `dio: ^5.7.0` - Powerful HTTP client
- `pretty_dio_logger: ^1.4.0` - Beautiful HTTP request/response logging
- `connectivity_plus: ^6.1.2` - Internet connectivity checking

### Routing
- `go_router: ^14.6.2` - Declarative routing with type safety

### Local Storage
- `shared_preferences: ^2.3.2` - Local storage

## 🎯 How to Add a New Feature

Follow these steps to add a new feature following Clean Architecture:

### 1. Create Feature Structure
```
lib/features/[feature_name]/
  ├── data/
  │   ├── datasources/
  │   ├── models/
  │   └── repositories/
  ├── domain/
  │   ├── entities/
  │   ├── repositories/
  │   └── usecases/
  └── presentation/
      ├── cubit/
      ├── pages/
      └── widgets/
```

### 2. Domain Layer (Start Here)

**a. Create Entity** (`domain/entities/feature.dart`):
```dart
import 'package:equatable/equatable.dart';

class Feature extends Equatable {
  final int id;
  final String name;

  const Feature({required this.id, required this.name});

  @override
  List<Object> get props => [id, name];
}
```

**b. Create Repository Interface** (`domain/repositories/feature_repository.dart`):
```dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/feature.dart';

abstract class FeatureRepository {
  Future<Either<Failure, List<Feature>>> getFeatures();
}
```

**c. Create Use Case** (`domain/usecases/get_features.dart`):
```dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/feature.dart';
import '../repositories/feature_repository.dart';

class GetFeatures implements UseCase<List<Feature>, NoParams> {
  final FeatureRepository repository;

  GetFeatures(this.repository);

  @override
  Future<Either<Failure, List<Feature>>> call(NoParams params) async {
    return await repository.getFeatures();
  }
}
```

### 3. Data Layer

**a. Create Model** (`data/models/feature_model.dart`):
```dart
import '../../domain/entities/feature.dart';

class FeatureModel extends Feature {
  const FeatureModel({required super.id, required super.name});

  factory FeatureModel.fromJson(Map<String, dynamic> json) {
    return FeatureModel(
      id: json['id'] as int,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}
```

**b. Create Data Sources** (`data/datasources/feature_remote_data_source.dart`):
```dart
abstract class FeatureRemoteDataSource {
  Future<List<FeatureModel>> getFeatures();
}
```

**c. Create Data Source Implementation** (`data/datasources/feature_remote_data_source_impl.dart`):
```dart
class FeatureRemoteDataSourceImpl implements FeatureRemoteDataSource {
  final ApiService apiService;

  FeatureRemoteDataSourceImpl({required this.apiService});

  @override
  Future<List<FeatureModel>> getFeatures() async {
    return await apiService.get<List<FeatureModel>>(
      '/features',
      fromJson: (data) {
        final List<dynamic> jsonList = data as List<dynamic>;
        return jsonList.map((json) => FeatureModel.fromJson(json)).toList();
      },
    );
  }
}
```

**d. Create Repository Implementation** (`data/repositories/feature_repository_impl.dart`)

### 4. Presentation Layer

**a. Create Cubit** (`presentation/cubit/feature_cubit.dart`):
```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'feature_state.dart';

class FeatureCubit extends Cubit<FeatureState> {
  final GetFeatures getFeatures;

  FeatureCubit({required this.getFeatures}) : super(FeatureInitial());

  Future<void> loadFeatures() async {
    emit(FeatureLoading());
    final result = await getFeatures(NoParams());
    result.fold(
      (failure) => emit(FeatureError(failure.message)),
      (features) => emit(FeatureLoaded(features)),
    );
  }
}
```

**b. Create State** (`presentation/cubit/feature_state.dart`)

**c. Create Page** (`presentation/pages/feature_page.dart`)

### 5. Dependency Injection

Add to `lib/core/di/injection_container.dart`:
```dart
// Cubit
sl.registerFactory(() => FeatureCubit(getFeatures: sl()));

// Use cases
sl.registerLazySingleton(() => GetFeatures(sl()));

// Repository
sl.registerLazySingleton<FeatureRepository>(
  () => FeatureRepositoryImpl(
    remoteDataSource: sl(),
    localDataSource: sl(),
    networkInfo: sl(),
  ),
);

// Data sources
sl.registerLazySingleton<FeatureRemoteDataSource>(
  () => FeatureRemoteDataSourceImpl(client: sl()),
);
```

## 🧪 Testing

This boilerplate is designed to be easily testable:

- **Unit Tests**: Test use cases and business logic
- **Widget Tests**: Test UI components
- **Integration Tests**: Test complete features

```bash
flutter test
```

## 🎨 Customization

### Change Theme
Edit `lib/config/themes/app_theme.dart`

### Change API Base URL
Edit `lib/core/constants/api_constants.dart`

### Add New Routes
Edit `lib/config/routes/app_router.dart` and add new GoRoute entries:

```dart
GoRoute(
  path: '/your-route',
  name: 'your-route',
  pageBuilder: (context, state) => MaterialPage(
    key: state.pageKey,
    child: const YourPage(),
  ),
),
```

### Navigate Between Routes
```dart
// Navigate to a route
context.go('/posts');

// Navigate with params
context.goNamed('posts', pathParameters: {'id': '123'});

// Go back
context.pop();
```

## 📝 Best Practices

1. **Separation of Concerns**: Each layer has a specific responsibility
2. **Dependency Rule**: Dependencies point inward (Presentation → Domain ← Data)
3. **Testability**: Business logic is independent of frameworks
4. **Single Responsibility**: Each class has one reason to change
5. **Interface Segregation**: Use abstract classes for repositories and data sources
6. **Dependency Injection**: Use GetIt for loose coupling

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- Clean Architecture by Robert C. Martin (Uncle Bob)
- Flutter BLoC Library
- Flutter Community

## 📧 Contact

For questions or suggestions, please open an issue on GitHub.

---

**Happy Coding! 🚀**
