# AuraHome - AI Coding Agent Instructions

## Architecture Overview

This is a Flutter app using **Clean Architecture** with three distinct layers per feature:

- **Domain Layer** (`lib/features/*/domain/`): Business logic, entities (using `@freezed`), repository interfaces, and use cases
- **Data Layer** (`lib/features/*/data/`): Repository implementations, data sources (remote/local/mqtt), and models (with `.g.dart` & `.freezed.dart`)
- **Presentation Layer** (`lib/features/*/presentation/`): UI (pages/widgets) and state management (Cubits with `flutter_bloc`)

### Feature Structure
Each feature exports through a barrel file (`feature.dart`):
```dart
// Example: lib/features/auth/auth.dart
export 'data/datasources/auth_local_datasource.dart';
export 'domain/repositories/auth_repository.dart';
export 'domain/usecases/login_user.dart';
export 'domain/entities/login_result/login_result.dart';
export 'presentation/cubit/auth/auth_cubit.dart';
export 'presentation/pages/login/login_page.dart';
```
**Key Features**: `auth`, `home`, `device`, `notifications`, `settings`, `splash`

## Critical Patterns

### 1. Error Handling with fpdart
All repository methods return `TaskEither<Failure, T>` from `fpdart`:
```dart
// Repository interface
TaskEither<Failure, LoginResult> login(String email, String password);

// Implementation
TaskEither<Failure, LoginResult> login(String email, String password) {
  return TaskEither.tryCatch(
    () async => await _remoteDataSource.login(email, password),
    (error, stackTrace) => Failure.handleError(error),
  );
}

// Use case execution
final result = await _loginUser(email: email, password: password).run();
```

### 2. Sealed Failure Classes
Custom error handling via sealed `Failure` class (`lib/core/error/failure.dart`):
- Types: `NetworkError`, `UnauthorizedError`, `ServerError`, `ForbiddenError`, `NotFoundError`, `UnprocessableContent`
- `UnprocessableContent` has `formattedErrors` getter for validation errors
- Always convert exceptions: `Failure.handleError(error)` (auto-handles `DioException`)

### 3. Code Generation
Run after modifying models/entities/cubits/database:
```bash
dart run build_runner build --delete-conflicting-outputs
```
Generates:
- **Freezed**: `.freezed.dart` for immutable classes with union types
- **JSON**: `.g.dart` for API models (snake_case via `build.yaml`)
- **Drift**: `.drift.dart` for database DAOs

### 4. Dependency Injection (GetIt)
Located in `lib/core/dependencies/injection_container.dart` with feature-specific parts:
```dart
// Structure
part 'auth_dependencies.dart';
part 'home_dependencies.dart';
final getIt = GetIt.instance;

// Registration
await init(); // Call in main.dart

// Usage
final cubit = AuthCubit(
  loginUser: getIt(),
  sendEmailOtp: getIt(),
  verify2fa: getIt(),
);
```
**Singletons**: `Dio`, `SharedPreferencesWithCache`, `FlutterSecureStorage`, `ThemeCubit`, `SessionCubit`  
**Factories**: Use cases, repositories, data sources

### 5. Auth Flow & Token Management
**Critical Files:**
- `lib/core/network/auth_interceptor.dart`: Auto-attaches Bearer token, queues requests during refresh, handles 401 errors
- `lib/shared/presentation/cubit/session/session_cubit.dart`: App-wide auth state, wraps app via ShellRoute
- Tokens: Stored in `FlutterSecureStorage`, user cache in `SharedPreferences`

**Login Union Types** (`LoginResult`):
```dart
const factory LoginResult.authenticated({required User user, required AuthTokens tokens});
const factory LoginResult.twoFactorRequired({required int userId, required String twoFactorMethod});
const factory LoginResult.emailVerificationRequired({required int userId});
```

**Token Refresh Flow**: AuthInterceptor queues failed 401 requests → refreshes token once → retries queued requests → on refresh failure, clears tokens and logs out

### 6. Routing (go_router)
Located in `lib/core/router/app_router.dart`:
```dart
static final rootNavKey = GlobalKey<NavigatorState>();
static final goRouter = GoRouter(
  navigatorKey: rootNavKey,
  initialLocation: '/splash',
  routes: [
    _authRoutes(), // Login, OTP, etc.
    ShellRoute( // Wraps authenticated screens
      builder: (context, state, child) => QuitOnDoubleBack(
        child: MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => HomeCubit(...)),
            BlocProvider.value(value: getIt<SessionCubit>()..init()),
          ],
          child: child,
        ),
      ),
      routes: [GoRoute(path: '/', name: AppRoutes.home, ...)],
    ),
  ],
);
```
**Custom Transitions**: `TransitionFactory.slidingPageBuilder()`, `fadingPageBuilder()`

## Development Workflow

### Environment Variables
**Never hardcode!** Use `--dart-define`:
```bash
flutter run --dart-define=BASE_API_URL=https://api.example.com \
            --dart-define=SENTRY_DSN=https://... \
            --dart-define=OPENWEATHER_API_KEY=abc123
```

### Theme & Localization
- **Theme**: Light/dark via `ThemeCubit`, Google Fonts (Noto Sans/Arabic), files in `lib/core/theme/`
- **Localization**: `easy_localization`, translations in `assets/translations/{en,ar}.json`
- **Design System**: `ScreenUtilInit` (390×844 base), `AppColors`, `AppStyles`

### Firebase & Monitoring
- **Firebase**: FCM for push notifications, initialized in `main.dart`, config in `firebase_options.dart`
- **Sentry**: 
  - Prod sampling: 5% traces, 20% profiles, 80% error replays
  - Integrations: Dio, Drift, Logging
  - Custom logger: `lib/core/utilities/logger.dart`

### API Service Pattern
Static wrapper around Dio (`lib/core/services/api_service.dart`):
```dart
// Define URL in lib/core/constants/api_urls.dart
static const login = "/api/auth/login";

// Use in data source
final response = await ApiService.post(url: ApiUrls.login, data: {...});
final model = LoginResponseModel.fromJson(response.data);
```
Methods: `get()`, `post()`, `put()`, `delete()`, `download()`

### Local Database (Drift)
**Location**: `lib/core/database/`  
**Migration Workflow** (see `migrations/README.md`):
1. Edit table in `tables/`, bump `schemaVersion` in `app_database.dart`
2. Run `dart run drift_dev schema dump lib/core/database/app_database.dart lib/core/database/schemas/`
3. Run `dart run drift_dev schema generate lib/core/database/schemas/ lib/core/database/schemas/`
4. Create migration file in `migrations/`, register in `app_database.dart`
5. Run `dart run build_runner build --delete-conflicting-outputs`

### MQTT (IoT Device Communication)
**Service**: `lib/core/services/mqtt_service.dart` (wraps `mqtt_client`)  
**Data Source**: `lib/features/device/data/datasources/device_mqtt_datasource.dart`  
**Flow**: Connect → Subscribe to sensor topic → Stream sensor readings → Publish control commands

## Code Conventions

### General
- **Private members**: Prefix with `_` (e.g., `_loginUser`, `_buildHeader()`)
- **Dependencies**: Always `final`, injected via constructor
- **Widget keys**: Always `const MyWidget({super.key})`
- **Imports**: Relative within feature, absolute for cross-feature

### State Management (Cubits)
```dart
class AuthCubit extends Cubit<AuthState> {
  final LoginUser _loginUser;
  
  AuthCubit({required LoginUser loginUser})
      : _loginUser = loginUser,
        super(AuthState.initial());

  Future<void> login(String email, String password) async {
    emit(AuthState.loading()); // Always emit loading first
    final result = await _loginUser(email: email, password: password).run();
    if (isClosed) return; // Check before emitting after async
    result.match(
      (failure) => emit(AuthState.error(failure.toString())),
      (loginResult) => emit(AuthState.success(loginResult)),
    );
  }
}
```
**State File**: `part 'auth_state.dart';` with `@freezed` union types

### Models vs Entities
- **Models** (data layer): `@freezed` + `@JsonSerializable()`, have `.toEntity()` method
- **Entities** (domain layer): `@freezed` only, pure business objects

## UI & Design System Rules

### String Constants
**MANDATORY**: All user-facing strings must be defined as constants in `lib/core/constants/app_strings.dart` and referenced via `AppStrings.<key>` throughout the UI. **AI coding agents (including Copilot) must never insert hardcoded user-facing strings directly in widgets.**

When adding or changing UI text, follow this checklist:
- **Add** a new descriptive key to `lib/core/constants/app_strings.dart`.
- **Reference** the constant in code (e.g., `Text(AppStrings.login)`).
- **Search** `app_strings.dart` first and **reuse** existing keys when possible.

Example:
```dart
// ❌ NEVER
Text("Login")

// ✅ ALWAYS
Text(AppStrings.login)
```

> Note: If you add new strings, update the translation files and run any localization tooling as needed.

### Icons
**ONLY** `lucide_icons_flutter`:
```dart
import 'package:lucide_icons_flutter/lucide_icons.dart';

Icon(LucideIcons.shield, size: 12.sp)
Icon(LucideIcons.bell)
Icon(LucideIcons.eyeOff) // Password visibility
```

### Text Styles
**ONLY** predefined styles from `lib/core/theme/app_styles.dart`:
```dart
// ❌ NEVER
Text("Hello", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400))

// ✅ ALWAYS
Text(AppStrings.hello, style: AppStyles.f16w400)
Text(AppStrings.title, style: AppStyles.f18w700.copyWith(color: Colors.red))
```
Pattern: `f{fontSize}w{fontWeight}` (e.g., `f14w400`, `f20w700`)

### Animations
**ONLY** `flutter_animate`:
```dart
import 'package:flutter_animate/flutter_animate.dart';

// Basic
Text("Hello").animate().fadeIn(duration: 300.ms)

// Conditional (target: 0-1 triggers animation)
Text("Error").animate(target: hasError ? 1 : 0).shake(duration: 400.ms)

// Staggered list (use utility from lib/core/utilities/animations.dart)
ItemWidget(item).animateStaggeredEntrance(index: i)
```

### Widget Extraction
Extract complex widgets into private classes using `part of`:
```dart
// File: lib/features/home/presentation/widgets/home_header.dart
part of '../pages/home_page.dart';

class _HomeHeader extends StatelessWidget {
  const _HomeHeader(); // No key needed for private widgets
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildTitle(context),
        _buildSubtitle(),
      ],
    );
  }
  
  Widget _buildTitle(BuildContext context) {
    return Text(AppStrings.title, style: AppStyles.f32w700);
  }
}
```

## Testing & Building

- **Tests**: No test directory currently exists
- **Android**: Kotlin Gradle scripts (`.gradle.kts`), signing via `key.properties`
- **Icons/Splash**: Auto-generated via `flutter_launcher_icons` and `flutter_native_splash`
- **Analysis**: `flutter analyze` with `flutter_lints`, ignores `invalid_annotation_target` for freezed

## Common Tasks

### Add New Feature
1. Create: `lib/features/new_feature/{data,domain,presentation}`
2. Domain: Define entities, repository interface, use cases
3. Data: Create models, data sources, repository implementation
4. DI: Register in `injection_container.dart` (data source → repository → use case)
5. Presentation: Create cubit with freezed state, pages/widgets
6. Export: Create `new_feature.dart` barrel file
7. Route: Add to `app_router.dart`

### Add API Endpoint
1. URL: Add constant to `lib/core/constants/api_urls.dart`
2. Data Source: Create/update remote data source interface and implementation
3. Call: Use `ApiService.post/get(url: ApiUrls.myEndpoint, data: {...})`
4. Model: Create with `@freezed` + `@JsonSerializable`, run build_runner
5. Repository: Add method to interface and implementation
6. Use Case: Create and register in DI
7. Cubit: Inject use case and call in cubit method

### Add Database Table
1. Table: Create in `lib/core/database/tables/my_table.dart`
2. DAO: Create in `lib/core/database/daos/my_dao.dart`
3. Register: Add to `@DriftDatabase` in `app_database.dart`
4. Version: Bump `schemaVersion` in `app_database.dart`
5. Build: `dart run build_runner build --delete-conflicting-outputs`
6. Schema: `dart run drift_dev schema dump lib/core/database/app_database.dart lib/core/database/schemas/`
7. Generate: `dart run drift_dev schema generate lib/core/database/schemas/ lib/core/database/schemas/`
8. Migrate: Create migration file in `migrations/`, register in `app_database.dart`

### Debug Auth Issues
- **Interceptor Logs**: Check `AuthInterceptor` for token refresh flow
- **Session State**: Verify `SessionCubit` state via Flutter DevTools
- **Token Storage**: Check `FlutterSecureStorage` for access/refresh tokens
- **Whitelist**: Ensure login/refresh endpoints skip auth interceptor
- **Dialog**: `SessionExpiredDialog` shows on 401 after failed refresh
