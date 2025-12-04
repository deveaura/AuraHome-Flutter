# Notifications Service — Summary of Changes

This document summarizes the recent changes to the notifications handling in the app; specifically: FCM token management, topic subscription lifecycle, and where the new logic was implemented.

## Goals
- Keep the server updated with the device's FCM token on login and whenever the token rotates
- Subscribe users to a per-user topic for targeted notifications and unsubscribe when the user signs out or the session expires
- Keep logic aligned with Clean Architecture: use domain use-cases, repository interfaces, and DI

## What changed (high-level)
- Added a domain-level use case: `UpdateFcmToken`.
- Added `updateFcmToken` method to `AuthRepository` and implemented it in `AuthRepositoryImpl`.
- `NotificationsService` now listens to `FirebaseMessaging.onTokenRefresh` and calls a new helper (`_syncFcmTokenToBackend`) that uses the `UpdateFcmToken` use case to keep the server in sync.
- `AuthCubit` now uses the `UpdateFcmToken` use case (instead of calling the remote data source directly) and also subscribes to a per-user FCM topic after successfull authentication flows.
- `SessionCubit` now unsubscribes from the user topic before logout.
- `AuthInterceptor` now calls an unsubscription helper on session-expiry/refresh-failure flow so the user is unsubscribed even on forced logout.

## Specific files touched
- `lib/core/services/notifications_service.dart`
	- Added `_syncFcmTokenToBackend(String fcmToken)` helper
	- Use `FirebaseMessaging.instance.onTokenRefresh` to detect token rotation, call the helper to update the backend
	- Use DI to detect if the user is logged-in before attempting backend update (uses `GetUser` and `UpdateFcmToken` use case)

- `lib/features/auth/domain/usecases/update_fcm_token.dart` (new)
	- A domain use-case that wraps the `AuthRepository.updateFcmToken` call in a `TaskEither` like other use-cases

- `lib/features/auth/domain/repositories/auth_repository.dart`
	- Added `TaskEither<Failure, void> updateFcmToken(String fcmToken)` to the interface

- `lib/features/auth/data/repositories/auth_repository_impl.dart`
	- Implemented `updateFcmToken()` to call `AuthRemoteDataSource.updateFcmToken` and return a `TaskEither`

- `lib/features/auth/presentation/cubit/auth_cubit.dart`
	- Replaced the direct remote call with the `UpdateFcmToken` use-case: `_sendFcmToken()` now invokes `getIt<UpdateFcmToken>()(fcmToken).run()`.
	- Added a helper `_subscribeToUserTopic(User user)` and call it right after successful login, 2FA success, and email verification (when tokens are present).

- `lib/shared/presentation/cubit/session/session_cubit.dart`
	- Added `_unsubscribeFromUserTopic()` helper, which calls `GetUser` via DI and unsubscribes the user topic if present.
	- Called `_unsubscribeFromUserTopic()` at the start of `logout()` to ensure the user is unsubscribed for all logout types.

- `lib/core/network/auth_interceptor.dart`
	- Added `_unsubscribeFromUserTopic()` top-level helper to the file; called before clearing tokens when refresh fails (session expiry flow).

- `lib/features/auth/auth.dart`
	- Exported the new `UpdateFcmToken` use-case.

## Topic format and lifecycle
- Format: `user_{user.id}_{mqttUsername}`. Example: `user_1234_my_mqtt_username`.
- Subscribe: `AuthCubit` subscribes when the user becomes authenticated (after login or verification that leads to visiting the home screen).
- Unsubscribe: `SessionCubit.logout()` and session expiry flow (`AuthInterceptor`) unsubscribe the user so the server doesn't deliver notifications to their device after logout.

## Token updates and refresh flows
- Initial token capture: `NotificationsService.init()` still reads the initial token via `FirebaseMessaging.instance.getToken()` and stores it in `NotificationsService.instance.fcmToken`.
- Refresh updates: `FirebaseMessaging.instance.onTokenRefresh` now triggers `_syncFcmTokenToBackend(newToken)` which will update the server-side FCM token using the `UpdateFcmToken` use-case. The helper only syncs if DI is ready and a logged-in `User` is available.
- Login flow: Previously we updated the FCM token directly on login; we now call the `UpdateFcmToken` use-case via `AuthCubit._sendFcmToken()` consistently.

## Error handling and non-blocking behavior
- All token updates and topic subscribe/unsubscribe calls are treated as fire-and-forget operations.
	- They log issues and do not block the authentication or navigation flows.
- Any failure in token sync is logged, and the user is still allowed to continue using the app.

## Why this approach
- Keeps concerns separated: notifications service handles notifications and token refresh hooks; domain layer (use cases) handles backend API calls; repository and data layers implement the API integration.
- Minimizes user impact: token updates do not block navigation or the user experience.
	- Also avoids duplicate or race conditions by checking the DI and user presence before attempting updates.

## Notes / Future improvements
- If your server requires explicit resubscription to topics after token rotation, add logic to re-subscribe after `_syncFcmTokenToBackend` completes.
- Consider adding a small telemetry or retry strategy for token updates if you want guaranteed delivery.
- Since we use `GetUser` before syncing token, make sure your local user cache is always kept up to date when login occurs (which it already is from `AuthRepositoryImpl.login`).

---
Generated on: ${DateTime.now().toIso8601String()}

