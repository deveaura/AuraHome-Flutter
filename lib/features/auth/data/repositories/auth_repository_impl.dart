import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utilities/logger.dart';
import '../../domain/entities/auth_tokens/auth_tokens.dart';
import '../../domain/entities/login_result/login_result.dart';
import '../../domain/entities/user/user.dart';
import '../../domain/entities/verify_email_result/verify_email_result.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/login_response_model/login_response_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;
  final AuthLocalDataSource _local;

  AuthRepositoryImpl({
    required AuthRemoteDataSource remote,
    required AuthLocalDataSource local,
  }) : _local = local,
       _remote = remote;

  @override
  TaskEither<Failure, LoginResult> login(String email, String password) {
    return TaskEither.tryCatch(
      () async {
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
  TaskEither<Failure, VerifyEmailResult> verifyEmail(int userId, String otp) {
    return TaskEither.tryCatch(
      () async {
        final verifyEmailResponse = await _remote.verifyEmail(userId, otp);
        return verifyEmailResponse.toEntity();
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
  TaskEither<Failure, LoginSuccess> verifyOtp(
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
        await _local.clearTokens();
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
        await _local.clearTokens();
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

        // Persist new tokens
        await _local.cacheTokens(authTokens: authTokensModel);

        return authTokensModel.toEntity();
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
}
