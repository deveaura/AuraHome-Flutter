## **6.5 Mobile Application Development**

The mobile application serves as the primary user interface for AuraHome, providing a sophisticated yet intuitive platform for managing IoT devices, monitoring sensor data, and controlling smart home systems in real-time. Developed using Flutter, the application implements a robust cross-platform solution that maintains native performance while ensuring consistent user experience across Android and iOS devices. The implementation prioritizes security, scalability, and maintainability through a clean architecture approach, comprehensive state management, and seamless integration with the Laravel backend and MQTT broker.

### **6.5.1 Technologies Used**

The mobile application leverages a carefully selected technology stack designed to meet the demanding requirements of real-time IoT control and secure user management:

- **Flutter 3.x**: Google's cross-platform UI framework enabling development of native Android and iOS applications from a single Dart codebase. Flutter was chosen for its excellent performance, expressive UI capabilities, hot reload development workflow, and extensive ecosystem of packages.

- **Dart Programming Language**: The foundational language for Flutter development, providing strong typing, null safety, and modern language features including async/await, streams, and functional programming constructs.

- **State Management & Architecture**:
  - **flutter_bloc (Cubit)**: Implements the BLoC (Business Logic Component) pattern for predictable state management. Cubits provide a simplified approach to managing application state with clear separation between business logic and UI.
  - **fpdart**: Functional programming library enabling robust error handling through TaskEither monads, eliminating null checks and providing type-safe error propagation throughout the application.
  - **GetIt**: Dependency injection container managing service lifetimes and enabling loose coupling between components through interface-based programming.

- **Code Generation & Immutability**:
  - **freezed**: Generates immutable classes with union types, eliminating boilerplate code for data classes, state classes, and API models while ensuring type safety.
  - **json_serializable**: Automates JSON serialization/deserialization for API communication, maintaining snake_case to camelCase conversion.
  - **build_runner**: Coordinates all code generation tasks, producing .freezed.dart, .g.dart, and .drift.dart files.

- **Networking & Real-Time Communication**:
  - **Dio**: Feature-rich HTTP client with interceptor support, request/response transformation, and comprehensive error handling for RESTful API communication.
  - **mqtt_client**: Native MQTT client library enabling real-time bidirectional communication with Mosquitto broker for device control and sensor data streaming.

- **Local Data Persistence**:
  - **Drift**: Type-safe SQL database library with compile-time query validation, migration support, and reactive streams for offline-first functionality.
  - **SharedPreferencesWithCache**: High-performance key-value storage for user preferences and cached authentication state.
  - **FlutterSecureStorage**: Hardware-backed encrypted storage for sensitive data including authentication tokens and MQTT credentials.

- **Firebase Integration**:
  - **Firebase Cloud Messaging (FCM)**: Handles push notifications for device alerts, subscription updates, and real-time system events.

- **Monitoring & Debugging**:
  - **Sentry**: Production error tracking and performance monitoring with automatic crash reporting, breadcrumb tracking, and user feedback integration.
  - **logger**: Structured logging system integrated with Sentry for comprehensive debugging capabilities.

- **UI & Design**:
  - **flutter_screenutil**: Responsive design system ensuring consistent UI scaling across different screen sizes based on a 390×844 reference design.
  - **lucide_icons_flutter**: Comprehensive icon library providing consistent visual language throughout the application.
  - **flutter_animate**: Declarative animation framework enabling smooth transitions and micro-interactions.

### **6.5.2 Architectural Design**

The application implements **Clean Architecture** principles, establishing clear separation of concerns through a three-layer structure organized by features. This architectural approach ensures maintainability, testability, and scalability while adhering to SOLID principles.

#### Feature-Based Modular Structure

The codebase is organized into self-contained feature modules located in `lib/features/`, with each feature implementing the complete three-layer architecture:

**Core Features**:
- **auth**: User authentication, login, OTP verification, and 2FA workflows
- **home**: Dashboard, quick actions, and system overview
- **device**: Device management, configuration, and status monitoring
- **notifications**: Push notification handling and in-app notification center
- **settings**: User preferences, theme management, and account settings
- **splash**: Application initialization and authentication state verification

Each feature exports its components through a barrel file (e.g., `auth.dart`), encapsulating implementation details and providing clean public APIs.

#### Three-Layer Architecture

**1. Domain Layer** (`lib/features/*/domain/`)  
The innermost layer contains pure business logic with zero external dependencies:

- **Entities**: Immutable data classes representing core business concepts, defined using `@freezed` for type safety and union type support
- **Repository Interfaces**: Abstract contracts defining data operations without implementation details
- **Use Cases**: Single-responsibility classes encapsulating specific business operations, each accepting repository interfaces via constructor injection

**Example Use Case Pattern**:
```dart
class LoginUser {
  final AuthRepository _repository;
  
  LoginUser(this._repository);
  
  TaskEither<Failure, LoginResult> call({
    required String email, 
    required String password
  }) {
    return _repository.login(email, password);
  }
}
```

**2. Data Layer** (`lib/features/*/data/`)  
Implements domain layer contracts and manages data operations:

- **Models**: Data transfer objects with JSON serialization support (`@JsonSerializable`), including `.toEntity()` conversion methods
- **Data Sources**: 
  - **Remote**: API communication via Dio, handling HTTP requests and response parsing
  - **Local**: Drift database operations for offline storage
  - **MQTT**: Real-time device communication through MQTT client
- **Repository Implementations**: Concrete implementations of domain repository interfaces, coordinating between multiple data sources

**Example Repository Implementation**:
```dart
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  
  TaskEither<Failure, LoginResult> login(String email, String password) {
    return TaskEither.tryCatch(
      () async => await _remoteDataSource.login(email, password),
      (error, stackTrace) => Failure.handleError(error),
    );
  }
}
```

**3. Presentation Layer** (`lib/features/*/presentation/`)  
Handles UI rendering and user interaction:

- **Cubits**: State management units extending `Cubit<State>` from flutter_bloc, managing UI state and coordinating use case execution
- **States**: Freezed union types representing all possible UI states (initial, loading, success, error)
- **Pages**: Top-level screens registered in routing system
- **Widgets**: Reusable UI components extracted using `part of` pattern for related widgets

**Example Cubit Pattern**:
```dart
class AuthCubit extends Cubit<AuthState> {
  final LoginUser _loginUser;
  
  AuthCubit({required LoginUser loginUser})
      : _loginUser = loginUser,
        super(AuthState.initial());

  Future<void> login(String email, String password) async {
    emit(AuthState.loading());
    final result = await _loginUser(email: email, password: password).run();
    if (isClosed) return;
    result.match(
      (failure) => emit(AuthState.error(failure.toString())),
      (loginResult) => emit(AuthState.success(loginResult)),
    );
  }
}
```

#### Dependency Injection System

All dependencies are managed through **GetIt** service locator, configured in `lib/core/dependencies/injection_container.dart`:

- **Singletons**: Core services like Dio HTTP client, SharedPreferences, FlutterSecureStorage, and global Cubits (ThemeCubit, SessionCubit)
- **Factories**: Use cases, repositories, and data sources created on-demand
- **Feature Modules**: Each feature registers its dependencies in separate part files (e.g., `auth_dependencies.dart`)

This approach enables constructor injection throughout the application, facilitating testing through mock implementations and ensuring loose coupling.

### **6.5.3 Security Implementation**

Security is paramount in the mobile application given its role in controlling physical IoT devices and handling sensitive user credentials.

#### Multi-Token Authentication Flow

The application implements a sophisticated dual-token system integrated with Laravel Sanctum:

- **Access Token**: Short-lived JWT used for API authorization, attached to requests via `AuthInterceptor`
- **Refresh Token**: Long-lived token stored securely for obtaining new access tokens without re-authentication

**Token Refresh Mechanism**:  
The `AuthInterceptor` (located in `lib/core/network/auth_interceptor.dart`) automatically handles token expiration:
1. Detects 401 Unauthorized responses
2. Queues pending requests
3. Attempts token refresh using refresh token
4. Retries queued requests with new access token
5. On refresh failure, clears session and redirects to login

#### Secure Token Storage

All authentication tokens and MQTT credentials are stored in **FlutterSecureStorage**, which utilizes:
- **Android**: AES encryption backed by Android Keystore
- **iOS**: Keychain Services with hardware-backed encryption

User profile data is cached in **SharedPreferencesWithCache** for performance, while sensitive credentials remain exclusively in secure storage.

#### Two-Factor Authentication Support

The application fully supports the backend's 2FA system:
- **Email OTP**: 6-digit code entry screen with countdown timer and resend functionality
- **Authenticator App (TOTP)**: QR code scanning and manual code entry for Google Authenticator/Authy integration
- **Recovery Codes**: Secure display and storage of single-use backup codes

The `LoginResult` entity uses freezed union types to handle different authentication outcomes:
```dart
sealed class LoginResult {
  const factory LoginResult.authenticated({required User user, required AuthTokens tokens});
  const factory LoginResult.twoFactorRequired({required int userId, required String method});
  const factory LoginResult.emailVerificationRequired({required int userId});
}
```

#### Type-Safe Error Handling

All repository methods return `TaskEither<Failure, T>` from fpdart, eliminating runtime exceptions:

**Sealed Failure Class**:
- `NetworkError`: Connection failures, timeouts
- `UnauthorizedError`: Invalid credentials, expired sessions
- `ServerError`: 5xx HTTP responses
- `ForbiddenError`: Insufficient permissions
- `NotFoundError`: Resource not found
- `UnprocessableContent`: Validation errors with formatted field-level messages

This approach forces explicit error handling at compile-time and provides structured error information for user feedback.

### **6.5.4 Real-Time Device Communication**

#### MQTT Integration Architecture

The application establishes direct MQTT connections to the Mosquitto broker, enabling real-time bidirectional communication with ESP32 devices:

**Connection Flow**:
1. User authenticates via REST API
2. Backend provides MQTT credentials (username, encrypted password)
3. Application connects to broker using `mqtt_client` library
4. Subscribes to user's namespace: `users/{username}/devices/+/sensors/+`
5. Publishes control commands to: `users/{username}/devices/{token}/controls/{id}/set`

**MqttService Implementation** (`lib/core/services/mqtt_service.dart`):
- Manages persistent WebSocket connection with auto-reconnect
- Implements connection state monitoring
- Provides typed streams for sensor data updates
- Handles connection lifecycle (connect, disconnect, reconnect)

**Device MQTT Data Source** (`lib/features/device/data/datasources/device_mqtt_datasource.dart`):
- Subscribes to device-specific topics on feature initialization
- Parses incoming sensor readings into typed models
- Publishes control commands with QoS 1 guarantee
- Maintains topic generation logic matching backend namespace structure

#### Real-Time Sensor Updates

Sensor data streams are consumed by `DeviceCubit`, updating UI in real-time:
- **Stream Subscription**: Cubit subscribes to MQTT data source streams
- **State Emission**: New sensor readings trigger state updates
- **UI Reactivity**: BlocBuilder widgets automatically rebuild on state changes
- **Error Handling**: Connection failures emit error states with retry mechanisms

### **6.5.5 Routing and Navigation

The application uses **go_router** for declarative, type-safe navigation:

**Key Features**:
- **Deep Linking**: Support for URL-based navigation and universal links
- **Shell Routes**: Wraps authenticated screens with `SessionCubit` for automatic session verification
- **Custom Transitions**: Sliding and fading page transitions via `TransitionFactory`
- **Route Guards**: Automatic redirection based on authentication state

**Session Management**:  
`SessionCubit` wraps the main application shell, monitoring authentication state:
- Loads cached user data on app launch
- Validates token expiration
- Listens for authentication state changes
- Triggers logout and navigation on session expiration
- Displays `SessionExpiredDialog` on authentication failures

### **6.5.6 Production Deployment**

#### Build Configuration

The application supports environment-specific builds using `--dart-define`:

**Environment Variables**:
- `BASE_API_URL`: Backend API endpoint
- `SENTRY_DSN`: Error tracking endpoint  
- `OPENWEATHER_API_KEY`: Weather service integration

**Release Build Command**:
```bash
flutter build apk --release \
  --dart-define=BASE_API_URL=https://api.aurahome.com \
  --dart-define=SENTRY_DSN=https://...@sentry.io/project
```

#### Android Signing

Production builds are signed using Android keystore:
- Configuration in `android/key.properties`
- Gradle scripts in `build.gradle.kts` reference signing credentials
- Separate debug and release signing configurations

#### Monitoring and Analytics

**Sentry Integration**:
- **Crash Reporting**: Automatic exception capture with stack traces
- **Performance Monitoring**: API request tracking, database query performance (5% sample rate)
- **User Feedback**: In-app error reporting mechanism
- **Release Tracking**: Git commit integration for version management

**Production Sampling Rates**:
- Traces: 5%
- Profiles: 20%  
- Error Replays: 80%

This configuration balances comprehensive monitoring with backend resource usage, ensuring critical errors are captured while minimizing data transmission costs.

#### Code Quality and Analysis

- **Static Analysis**: `flutter analyze` with `flutter_lints` package enforcing best practices
- **Code Generation**: Automated via `build_runner` for models, database, and state classes
- **Formatting**: `dart format` ensures consistent code style across the codebase
