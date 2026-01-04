import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utilities/logger.dart';
import '../../domain/entities/subscription_status.dart';
import '../../domain/repositories/splash_repository.dart';
import '../datasources/splash_remote_datasource.dart';

class SplashRepositoryImpl implements SplashRepository {
  final SplashRemoteDataSource _remoteDataSource;

  SplashRepositoryImpl(this._remoteDataSource);

  @override
  TaskEither<Failure, void> checkServerHealth() {
    return TaskEither.tryCatch(
      () async {
        return await _remoteDataSource.checkServerHealth();
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe(
            '[Splash] Failed to check server health',
            error,
            stackTrace,
          );
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, SubscriptionStatus> getSubscriptionStatus() {
    return TaskEither.tryCatch(
      () async {
        final model = await _remoteDataSource.getSubscriptionStatus();
        return model.toEntity();
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe(
            '[Splash] Failed to get subscription status',
            error,
            stackTrace,
          );
        }
        return Failure.handleError(error);
      },
    );
  }
}
