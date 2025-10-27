import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utilities/logger.dart';
import '../../domain/entities/auth_tokens.dart';
import '../../domain/entities/registration_data.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/register_request_model/register_request_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;
  final AuthLocalDataSource local;

  AuthRepositoryImpl({required this.remote, required this.local});

  @override
  TaskEither<Failure, AuthTokens> register(RegistrationData data) {
    return TaskEither.tryCatch(
      () async {
        final registerRequest = RegisterRequestModel.fromEntity(data);
        final authTokensModel = await remote.register(request: registerRequest);

        // persist tokens
        await local.cacheTokens(authTokens: authTokensModel);

        return authTokensModel.toEntity();
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Register error", error, stackTrace);
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, AuthTokens> login({
    required String mobileNumber,
    required String password,
  }) {
    return TaskEither.tryCatch(
      () async {
        final authTokensModel = await remote.login(
          mobileNumber: mobileNumber,
          password: password,
        );

        // persist tokens
        await local.cacheTokens(authTokens: authTokensModel);

        return authTokensModel.toEntity();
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
  Future<String?> getAccessToken() {
    return local.getAccessToken();
  }

  @override
  Future<String?> getRefreshToken() {
    return local.getRefreshToken();
  }

  @override
  Future<void> clearTokens() {
    return local.clearTokens();
  }

  @override
  TaskEither<Failure, AuthTokens> refreshToken() {
    return TaskEither.tryCatch(
      () async {
        final localRefreshToken = await local.getRefreshToken();
        if (localRefreshToken == null || localRefreshToken.isEmpty) {
          throw Exception('No refresh token found');
        }

        final authTokensModel = await remote.refreshToken(
          refreshToken: localRefreshToken,
        );

        // Persist new tokens
        await local.cacheTokens(authTokens: authTokensModel);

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
  TaskEither<Failure, bool> logout() {
    return TaskEither.tryCatch(
      () async {
        var isSuccess = await remote.logout();
        if (isSuccess) await local.clearTokens();
        return isSuccess;
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe("Logout error", error, stackTrace);
        }
        return Failure.handleError(error);
      },
    );
  }
}
