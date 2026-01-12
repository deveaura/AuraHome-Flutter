import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_preferences.dart';
import '../../../../core/dependencies/injection_container.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/services/notifications_service.dart';
import '../../../../core/utilities/logger.dart';
import '../../../../features/auth/domain/values/logout_type.dart';
import '../../../../features/auth/domain/entities/user/user.dart';
import '../../../../features/auth/domain/usecases/get_tokens.dart';
import '../../../../features/auth/domain/usecases/get_user.dart';
import '../../../../features/auth/domain/usecases/logout_user.dart';
import '../../../../features/auth/domain/usecases/update_cached_user_subscription_status.dart';

part 'session_state.dart';
part 'session_cubit.freezed.dart';

class SessionCubit extends Cubit<SessionState> {
  final GetTokens _getTokens;
  final GetUser _getUser;
  final LogoutUser _logoutUser;
  final UpdateCachedUserSubscriptionStatus _updateCachedUserSubscriptionStatus;

  SessionCubit({
    required GetTokens getTokens,
    required GetUser getUser,
    required LogoutUser logoutUser,
    required UpdateCachedUserSubscriptionStatus
    updateCachedUserSubscriptionStatus,
  }) : _getTokens = getTokens,
       _getUser = getUser,
       _logoutUser = logoutUser,
       _updateCachedUserSubscriptionStatus = updateCachedUserSubscriptionStatus,
       super(const SessionState.initial());

  void init() {
    state.whenOrNull(initial: () => setupSession());
  }

  // Called once on app start (ShellRoute)
  Future<void> setupSession() async {
    final token = await _getTokens.accessToken();

    if (isClosed) return;

    if (token == null || token.isEmpty) {
      emit(SessionState.unauthenticated());
      return;
    }

    // Token exists, try to get user
    final user = await _getUser();

    if (isClosed) return;

    if (user != null) {
      emit(
        SessionState.authenticated(
          user: user,
          hasActiveSubscription: user.isSubscribed,
        ),
      );
    } else {
      emit(SessionState.unauthenticated());
    }
  }

  Future<void> logout({LogoutType type = LogoutType.currentDevice}) async {
    // Unsubscribe from user topic before logout
    await _unsubscribeFromUserTopic();

    final result = await _logoutUser(type).run();

    if (isClosed) return;

    await result.fold(
      (failure) async {
        if (failure is UnauthorizedError) {
          await getIt<SharedPreferencesWithCache>().setBool(
            AppPreferences.shouldRedirectToHome,
            false,
          );
          emit(const SessionState.unauthenticated());
        } else {
          emit(SessionState.failure(failure.toString()));
        }
      },
      (_) async {
        // User logged in successfully with tokens
        await getIt<SharedPreferencesWithCache>().setBool(
          AppPreferences.shouldRedirectToHome,
          false,
        );
        emit(const SessionState.unauthenticated());
      },
    );
  }

  /// Unsubscribes from the user's FCM topic.
  /// Should be called before logout or session expiry.
  Future<void> _unsubscribeFromUserTopic() async {
    try {
      final user = await _getUser();
      if (user == null) {
        logger.warning(
          'No user found, skipping FCM topic subscription removal',
        );
        return;
      }

      // Unsubscribe from user-specific topic
      final topic = 'user_${user.id}_${user.mqttUsername}';
      await NotificationsService.instance.unsubscribeFromTopic(topic);
      logger.fine('Unsubscribed from FCM topic: $topic');

      // Unsubscribe from system-wide topic
      const systemTopic = 'system_notifications';
      await NotificationsService.instance.unsubscribeFromTopic(systemTopic);
      logger.fine('Unsubscribed from FCM topic: $systemTopic');
    } catch (e, st) {
      // Log but don't block logout flow
      logger.warning('Failed to unsubscribe from FCM topic', e, st);
    }
  }

  /// Refresh the user data from local cache
  /// Call this when user data has been updated (e.g., 2FA status changed)
  Future<void> refreshUser() async {
    final user = await _getUser();

    if (isClosed) return;

    final isSubscribed = state.maybeWhen(
      authenticated: (_, hasActiveSubscription) => hasActiveSubscription,
      orElse: () => false,
    );

    if (user != null) {
      emit(
        SessionState.authenticated(
          user: user,
          hasActiveSubscription: isSubscribed,
        ),
      );
    }
  }

  void updateSubscriptionStatus(bool hasActiveSubscription) {
    state.whenOrNull(
      authenticated: (user, _) async {
        // Update the in-memory state
        emit(
          SessionState.authenticated(
            user: user,
            hasActiveSubscription: hasActiveSubscription,
          ),
        );

        // Persist the change to secure storage
        await _updateCachedUserSubscriptionStatus(
          isSubscribed: hasActiveSubscription,
        );
      },
    );
  }

  Future<String?> getAccessToken() {
    return _getTokens.accessToken();
  }
}
