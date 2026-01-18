import 'package:aurahome/features/auth/domain/entities/otp_result/otp_result.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/utilities/logger.dart';
import '../../domain/entities/auth_tokens/auth_tokens.dart';
import '../../domain/entities/enable_2fa_result/enable_2fa_result.dart';
import '../../domain/entities/login_result/login_result.dart';
import '../../domain/entities/user/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/login_response_model/login_response_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;
  final AuthLocalDataSource _local;
  final AppDatabase _database;

  AuthRepositoryImpl({
    required AuthRemoteDataSource remote,
    required AuthLocalDataSource local,
    required AppDatabase database,
  }) : _local = local,
       _remote = remote,
       _database = database;

  @override
  TaskEither<Failure, LoginResult> login(String email, String password) {
    return TaskEither.tryCatch(
      () async {
        // Clear all previous user data before logging in
        // This ensures no data from previous users persists
        await _local.clearAll();
        await _database.clearAllData();

        final loginResponse = await _remote.login(email, password);

        // Only persist tokens and user if login was successful (not 2FA required)
        if (loginResponse is LoginSuccessModel) {
          await _local.cacheTokens(authTokens: loginResponse.tokens);
          await _local.cacheUser(user: loginResponse.user);
        }

        return loginResponse.toEntity();
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Login error", error, stackTrace);
        }

        // Optionally add context:
        // Sentry.captureException(
        //   error,
        //   stackTrace: stackTrace,
        //   withScope: (scope) {
        //     scope.setTag('feature', 'login');
        //     scope.setContexts('mobile', mobileNumber);
        //   },
        // );

        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, int> sendVerificationEmail(String email) {
    return TaskEither.tryCatch(
      () async {
        final userId = await _remote.sendVerificationEmail(email);
        return userId;
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Send verification email error", error, stackTrace);
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, LoginSuccess> verifyEmail(int userId, String otp) {
    return TaskEither.tryCatch(
      () async {
        final loginSuccess = await _remote.verifyEmail(userId, otp);

        // Cache tokens and user if provided (auto-login after email verification)
        await _local.cacheTokens(authTokens: loginSuccess.tokens);
        await _local.cacheUser(user: loginSuccess.user);

        final entity = loginSuccess.toEntity();
        return entity.when(
          authenticated: (user, tokens) => entity as LoginSuccess,
          twoFactorRequired: (_, _, message) =>
              throw Exception('Unexpected 2FA response: $message'),
          emailVerificationRequired: (_, message) => throw Exception(
            'Unexpected email verification response: $message',
          ),
        );
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Verify OTP error", error, stackTrace);
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, LoginSuccess> verify2fa(
    int userId,
    String code,
    OtpVerificationType verificationType,
  ) {
    return TaskEither.tryCatch(
      () async {
        final LoginResponseModel loginResponse;

        if (verificationType == OtpVerificationType.recoveryCode) {
          loginResponse = await _remote.verifyRecoveryCode(userId, code);
        } else {
          loginResponse = await _remote.verify2fa(userId, code);
        }

        // Persist tokens and user
        if (loginResponse is LoginSuccessModel) {
          await _local.cacheTokens(authTokens: loginResponse.tokens);
          await _local.cacheUser(user: loginResponse.user);
          return loginResponse.toEntity() as LoginSuccess;
        } else {
          throw Exception(
            'OTP verification did not result in successful login',
          );
        }
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Verify OTP error", error, stackTrace);
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, void> logout() {
    return TaskEither.tryCatch(
      () async {
        await _remote.logout();
        await _local.clearAll();
        await _database.clearAllData();
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Logout error", error, stackTrace);
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, void> logoutAll() {
    return TaskEither.tryCatch(
      () async {
        await _remote.logoutAll();
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Logout All error", error, stackTrace);
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, void> logoutEverywhere() {
    return TaskEither.tryCatch(
      () async {
        await _remote.logoutEverywhere();
        await _local.clearAll();
        await _database.clearAllData();
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Logout Everywhere error", error, stackTrace);
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  Future<String?> getAccessToken() {
    return _local.getAccessToken();
  }

  @override
  Future<String?> getRefreshToken() {
    return _local.getRefreshToken();
  }

  @override
  Future<void> clearTokens() {
    return _local.clearTokens();
  }

  @override
  TaskEither<Failure, AuthTokens> refreshToken() {
    return TaskEither.tryCatch(
      () async {
        final localRefreshToken = await _local.getRefreshToken();
        if (localRefreshToken == null || localRefreshToken.isEmpty) {
          throw Exception('No refresh token found');
        }

        final authTokensModel = await _remote.refreshToken(localRefreshToken);
        final updatedAuthTokensModel = authTokensModel.copyWith(
          refreshToken: localRefreshToken,
        );

        // Persist new tokens
        await _local.cacheTokens(authTokens: updatedAuthTokensModel);

        return updatedAuthTokensModel.toEntity();
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Refresh token error", error, stackTrace);
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  Future<User?> getUser() async {
    final userModel = await _local.getCachedUser();
    return userModel?.toEntity();
  }

  @override
  TaskEither<Failure, int> forgotPassword(String email) {
    return TaskEither.tryCatch(
      () async {
        return await _remote.forgotPassword(email);
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Forgot password error", error, stackTrace);
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, void> changePassword(
    String oldPassword,
    String newPassword,
    String newPasswordConfirmation,
  ) {
    return TaskEither.tryCatch(
      () async {
        await _remote.changePassword(
          oldPassword,
          newPassword,
          newPasswordConfirmation,
        );
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Change password error", error, stackTrace);
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, void> resetPassword(
    String token,
    String newPassword,
    String newPasswordConfirmation,
  ) {
    return TaskEither.tryCatch(
      () async {
        await _remote.resetPassword(
          token,
          newPassword,
          newPasswordConfirmation,
        );
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Reset password error", error, stackTrace);
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, OtpResult> verifyOtp(int userId, String otp) {
    return TaskEither.tryCatch(
      () async {
        final verifyOtpResponse = await _remote.verifyOtp(userId, otp);
        return verifyOtpResponse.toEntity();
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Verify OTP error", error, stackTrace);
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, Enable2faResult> enable2fa(
    String method,
    String password,
  ) {
    return TaskEither.tryCatch(
      () async {
        final response = await _remote.enable2fa(method, password);
        return response.toEntity();
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Enable 2FA error", error, stackTrace);
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, void> confirm2fa(String code) {
    return TaskEither.tryCatch(
      () async {
        await _remote.confirm2fa(code);
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Confirm 2FA error", error, stackTrace);
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, void> disable2fa(String password) {
    return TaskEither.tryCatch(
      () async {
        await _remote.disable2fa(password);
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Disable 2FA error", error, stackTrace);
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  Future<void> updateCachedUser2FAStatus({
    required bool twoFactorEnabled,
    String? twoFactorMethod,
  }) async {
    await _local.updateCachedUser2FAStatus(
      twoFactorEnabled: twoFactorEnabled,
      twoFactorMethod: twoFactorMethod,
    );
  }

  @override
  Future<void> updateCachedUserSubscriptionStatus({
    required bool isSubscribed,
  }) async {
    await _local.updateCachedUserSubscriptionStatus(isSubscribed: isSubscribed);
  }

  @override
  TaskEither<Failure, void> updateFcmToken(String fcmToken) {
    return TaskEither.tryCatch(
      () async {
        await _remote.updateFcmToken(fcmToken);
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Update FCM token error", error, stackTrace);
        }
        return Failure.handleError(error);
      },
    );
  }
}
