# AuraHome - AI Coding Agent Instructions

## Architecture Overview

This is a Flutter app using **Clean Architecture** with distinct layers:

- **Domain Layer** (`lib/features/*/domain/`): Business logic, entities (using `@freezed`), repository interfaces, and use cases
- **Data Layer** (`lib/features/*/data/`): Repository implementations, data sources (remote/local), and models (with `.g.dart` & `.freezed.dart`)
- **Presentation Layer** (`lib/features/*/presentation/`): UI (pages/widgets) and state management (Cubits with `flutter_bloc`)

### Feature Structure
Each feature (auth, home, settings, splash) exports through a barrel file (`feature.dart`):
```dart
// Example: lib/features/auth/auth.dart exports all auth components
export 'data/datasources/auth_local_datasource.dart';
export 'domain/repositories/auth_repository.dart';
export 'presentation/cubit/auth_cubit.dart';
```

## Critical Patterns

### 1. Error Handling with fpdart
All repository methods return `TaskEither<Failure, T>` from `fpdart`:
```dart
TaskEither<Failure, LoginResult> login(String email, String password) {
  return TaskEither.tryCatch(
    () async { /* implementation */ },
    (error, stackTrace) => Failure.handleError(error),
  );
}
```
Use cases call `.run()` to execute: `await _loginUser(email: email, password: password).run()`

### 2. Sealed Failure Classes
Custom error handling via sealed `Failure` class (`lib/core/error/failure.dart`) with pattern matching:
- `NetworkError`, `UnauthorizedError`, `ServerError`, `UnprocessableContent` (validation errors with `formattedErrors` getter)
- Always use `Failure.handleError(error)` to convert `DioException` to typed failures

### 3. Code Generation
Run when modifying models/entities/cubits:
```bash
dart run build_runner build --delete-conflicting-outputs
```
- Freezed: Immutable classes with union types (`.freezed.dart`)
- JSON Serialization: API models (`.g.dart`) with `field_rename: snake` (see `build.yaml`)
- Generate for: `@freezed` classes, `@JsonSerializable()` models

### 4. Dependency Injection (GetIt)
Centralized in `lib/core/dependencies/injection_container.dart` with feature-specific parts:
- **Singletons**: `Dio`, `SharedPreferencesWithCache`, `FlutterSecureStorage`, `ThemeCubit`
- **Factories**: Use cases (LoginUser, GetTokens, etc.)
- Helper functions: `_registerSingletonIfAbsent`, `_registerFactoryIfAbsent`
- Access via `getIt<Type>()` or `getIt()` with type inference

### 5. Auth Flow & Token Management
- **AuthInterceptor** (`lib/core/network/auth_interceptor.dart`): Auto-attaches tokens, handles 401 with refresh queue, clears tokens on refresh failure
- **SessionCubit** (`lib/shared/presentation/cubit/session/session_cubit.dart`): Wraps app via ShellRoute, manages auth state
- Tokens stored in `FlutterSecureStorage`, user cache in `SharedPreferences`
- Login results use union types: `authenticated`, `twoFactorRequired`, `emailVerificationRequired`

### 6. Routing (go_router)
Routes defined in `lib/core/router/app_router.dart`:
- Root navigator: `AppRouter.rootNavKey`
- ShellRoute wraps authenticated screens with `SessionCubit` and `QuitOnDoubleBack`
- OTP redirect guards prevent direct access
- Custom transitions: `TransitionFactory.slidingPageBuilder()`, `fadingPageBuilder()`

## Development Workflow

### Environment Variables
Set via `--dart-define` (not in code):
- `BASE_API_URL`: API base URL
- `SENTRY_DSN`: Sentry crash reporting
- `OPENWEATHER_API_KEY`: Weather API key

Example:
```bash
flutter run --dart-define=BASE_API_URL=https://api.example.com --dart-define=SENTRY_DSN=https://...
```

### Theme & Localization
- **Theme**: Light/dark modes via `ThemeCubit`, Google Fonts (Noto Sans/Arabic), defined in `lib/core/theme/`
- **Localization**: `easy_localization` with `assets/translations/{en,ar}.json`, locale switching via `AppLocals`
- Design system: `ScreenUtilInit` with 390×844 base, colors in `lib/core/theme/app_colors.dart`

### Firebase & Monitoring
- **Firebase**: Initialized in `main.dart`, config in `firebase_options.dart` (generated via FlutterFire CLI)
- **Sentry**: Environment-aware sampling (prod: 5% traces, 20% profiles, 80% error replays), integrates with Dio/Drift/Logging
- **Logging**: Custom logger in `lib/core/utilities/logger.dart`, logs to Sentry via `LoggingIntegration`

### API Service Pattern
Centralized HTTP client (`lib/core/services/api_service.dart`) wraps Dio with:
- Base URL from environment
- Standard headers: `Accept: application/json`
- Methods: `get()`, `post()`, `put()`, `delete()`, `download()`
- Sentry integration: `dio.addSentry()`

### Local Database (Drift)
- **Database**: Drift SQLite database in `lib/core/database/` with schema versioning and migration support
- **Current Schema**: v1 with `firebase_topics` table for storing FCM topic subscriptions
- **Structure**: Tables in `tables/`, DAOs in `daos/`, migrations in `migrations/`, schema snapshots in `schemas/`
- **Access Pattern**: Use DAOs (e.g., `FirebaseTopicsDao`) via `AppDatabase.create()` singleton
- **Migration Workflow**: See `lib/core/database/migrations/README.md` for Laravel-style migration steps
- **Schema Export**: Run `dart run drift_dev schema dump` after schema changes, then `drift_dev schema generate`

## Code Conventions

- **Naming**: Private fields with `_` prefix (e.g., `_loginUser`), use `final` for dependencies
- **State Classes**: Freezed with union types, file suffix `_state.dart`, part of cubit file
- **Cubit Methods**: Emit loading state first, check `isClosed` before emitting after async operations
- **Models vs Entities**: Models (data layer) have `.toEntity()`, entities (domain) are pure business objects
- **File Exports**: Barrel files for features, use relative imports within feature, absolute for cross-feature
- **Widget Keys**: Required for all stateless/stateful widgets: `const MyWidget({super.key})`

## UI & Design System Rules

### String Constants
**NO static strings in UI code.** All user-facing strings must be defined in `lib/core/constants/app_strings.dart`:
```dart
// ❌ BAD
Text("Login")

// ✅ GOOD
Text(AppStrings.login)
```

### Icons
Use **ONLY** `lucide_icons_flutter` package for icons. Import and use `LucideIcons`:
```dart
import 'package:lucide_icons_flutter/lucide_icons.dart';

// Examples from codebase:
Icon(LucideIcons.shield, size: 12.sp)
Icon(LucideIcons.eyeOff)  // Password visibility
Icon(LucideIcons.bell)    // Notifications
Icon(LucideIcons.settings)
```

### Text Styles
Use predefined styles from `lib/core/theme/app_styles.dart`. Never define inline text styles:
```dart
// ❌ BAD
Text("Hello", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400))

// ✅ GOOD
Text(AppStrings.hello, style: AppStyles.f16w400)
Text(
  AppStrings.title,
  style: AppStyles.f18w700.copyWith(color: Colors.red),
)
```
Available: `f{size}w{weight}` (e.g., `f14w400`, `f16w700`, `f20w600`)

### Animations
Use **ONLY** `flutter_animate` package. Never use standard Flutter animation controllers:
```dart
import 'package:flutter_animate/flutter_animate.dart';

// Basic animations:
Text("Hello").animate().fadeIn(duration: 300.ms)

// Conditional animations with target parameter:
Text("Error")
  .animate(target: hasError ? 1 : 0)
  .shake(duration: 400.ms)

// Utility functions from lib/core/utilities/animations.dart:
Column(
  children: items.map((item) => 
    ItemWidget(item).animateStaggeredEntrance(index: i)
  ).toList(),
)
```
**Key feature**: Use `target` parameter (0-1) to trigger conditional animations based on state changes.

### Widget Extraction
Extract widgets aggressively to keep files readable. Use private classes for page-specific widgets:
```dart
// In home_page.dart:
part of '../pages/home_page.dart';

class _HomeAppBar extends StatelessWidget {
  const _HomeAppBar();
  
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildWeatherWidget(context),
        _buildNotificationButton(context),
      ],
    );
  }
  
  Widget _buildWeatherWidget(BuildContext context) {
    return Row(children: [...]);
  }
}
```
Pattern: Break down complex pages into `_PrivateWidgets` and `_buildMethodName()` helper methods.

## Testing & Building

- **No Tests**: Currently no test directory exists
- **Android Build**: Uses Kotlin scripts (`.gradle.kts`), signing configured via `key.properties`
- **Icons/Splash**: Generated via `flutter_launcher_icons` and `flutter_native_splash` (see `flutter_launcher_icons.yaml`)
- **Analysis**: `flutter analyze` with `flutter_lints` rules, `invalid_annotation_target: ignore` for freezed

## Common Tasks

**Add New Feature:**
1. Create folder: `lib/features/new_feature/{data,domain,presentation}`
2. Define entities (domain), models (data), repository interface (domain), implementation (data)
3. Register in `injection_container.dart` (data sources → repository → use cases)
4. Create cubit with freezed state, add pages/widgets
5. Export in `new_feature.dart`, add route in `app_router.dart`

**Add API Endpoint:**
1. Define URL constant in `lib/core/constants/api_urls.dart`
2. Create method in remote data source (e.g., `AuthRemoteDataSource`)
3. Implement in data source impl, call via `ApiService.post/get()`
4. Create model with `@freezed` + `@JsonSerializable`, run build_runner
5. Add method to repository interface & implementation
6. Create use case, register in DI, use in cubit

**Add Database Table:**
1. Create table definition in `lib/core/database/tables/` (e.g., `my_table.dart`)
2. Create DAO in `lib/core/database/daos/` with CRUD operations
3. Add table and DAO to `@DriftDatabase` annotation in `app_database.dart`
4. Bump `schemaVersion` in `app_database.dart`
5. Run `dart run build_runner build --delete-conflicting-outputs`
6. Export schema: `dart run drift_dev schema dump lib/core/database/app_database.dart lib/core/database/schemas/`
7. Generate classes: `dart run drift_dev schema generate lib/core/database/schemas/ lib/core/database/schemas/`
8. Create migration file in `migrations/` and register in `app_database.dart`

**Debug Auth Issues:**
- Check `AuthInterceptor` logs for token refresh flow
- Verify `SessionCubit` state in ShellRoute
- Use `SessionExpiredDialog` for user-facing 401 errors
- Whitelist endpoints (login, refresh) to skip interceptor logic
