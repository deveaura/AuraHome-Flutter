import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/utilities/logger.dart';
import '../../domain/entities/device_limit/device_limit.dart';
import '../../domain/entities/subscription/subscription.dart';
import '../../domain/entities/subscription_plan/subscription_plan.dart';
import '../../domain/repositories/subscription_repository.dart';
import '../datasources/subscription_remote_datasource.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final SubscriptionRemoteDataSource _remoteDataSource;

  SubscriptionRepositoryImpl(this._remoteDataSource);

  @override
  TaskEither<Failure, List<SubscriptionPlan>> getAvailablePlans() {
    return TaskEither.tryCatch(
      () async {
        final models = await _remoteDataSource.getAvailablePlans();
        return models.map((e) => e.toEntity()).toList();
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe(
            '[Get Available Plans] Failed to get available plans',
            error,
            stackTrace,
          );
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, Subscription> getCurrentSubscription() {
    return TaskEither.tryCatch(
      () async {
        final model = await _remoteDataSource.getCurrentSubscription();
        return model.toEntity();
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe(
            '[Get Current Subscription] Failed to get current subscription',
            error,
            stackTrace,
          );
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, List<Subscription>> getSubscriptionHistory() {
    return TaskEither.tryCatch(
      () async {
        final models = await _remoteDataSource.getSubscriptionHistory();
        return models.map((e) => e.toEntity()).toList();
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe(
            '[Get Subscription History] Failed to get subscription history',
            error,
            stackTrace,
          );
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, String> cancelSubscription(String password) {
    return TaskEither.tryCatch(
      () async => await _remoteDataSource.cancelSubscription(password),
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe(
            '[Cancel Subscription] Failed to cancel subscription',
            error,
            stackTrace,
          );
        }
        return Failure.handleError(error);
      },
    );
  }

  @override
  TaskEither<Failure, DeviceLimit> checkDeviceLimit() {
    return TaskEither.tryCatch(
      () async {
        final model = await _remoteDataSource.checkDeviceLimit();
        return model.toEntity();
      },
      (error, stackTrace) {
        if (error is! DioException) {
          logger.severe(
            '[Check Device Limit] Failed to check device limit',
            error,
            stackTrace,
          );
        }
        return Failure.handleError(error);
      },
    );
  }
}
