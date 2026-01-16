import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/auth.dart';
import '../../shared/presentation/widgets/session_expired_dialog.dart';
import '../dependencies/injection_container.dart';
import '../constants/api_urls.dart';
import '../constants/app_routes.dart';
import '../router/app_router.dart';

/// Robust AuthInterceptor:
/// - Attaches access token to requests.
/// - On 401, attempts a single refresh flow.
/// - Queues concurrent failed requests while refresh is in-flight.
/// - Retries original requests after successful refresh.
/// - If refresh fails, clears tokens.
class AuthInterceptor extends Interceptor {
  final GetTokens _getTokens;
  final RefreshTokens _refreshTokens;
  final Dio _dio;

  bool _isRefreshing = false;
  bool _isHandlingRefreshFailure = false;
  final List<QueuedRequest> _queue = [];

  AuthInterceptor({
    required GetTokens getTokens,
    required RefreshTokens refreshTokens,
    required Dio dio,
  }) : _getTokens = getTokens,
       _refreshTokens = refreshTokens,
       _dio = dio;

  /// Convenience constructor for DI where GetIt is used
  factory AuthInterceptor.fromGetIt() =>
      AuthInterceptor(getTokens: getIt(), refreshTokens: getIt(), dio: getIt());

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!_isRefreshRequest(options)) {
      try {
        final token = await _getTokens.accessToken();
        // Check if any Authorization header key already exists (case-insensitive)
        final hasAuthHeader = options.headers.entries.any((e) {
          final key = e.key.toString().toLowerCase();
          final value = e.value;
          return key == 'authorization' &&
              value != null &&
              value.toString().isNotEmpty;
        });

        if (token != null && token.isNotEmpty && !hasAuthHeader) {
          options.headers['Authorization'] = 'Bearer $token';
        }
      } catch (_) {
        // ignore — proceed without token
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final reqOptions = err.requestOptions;
    final isRefreshRequest = _isRefreshRequest(reqOptions);
    final is401 = _is401Error(err);

    // If the error is not 401 or the request already has retry flag, forward error
    if (!is401 || reqOptions.extra['__retry'] == true) {
      handler.next(err);
      return;
    }

    // If already refreshing, queue this request and wait for completion
    if (_isRefreshing) {
      if (isRefreshRequest) {
        handler.next(err);
      } else {
        try {
          final resp = await _enqueueAndWait(reqOptions);
          handler.resolve(resp);
        } catch (e) {
          handler.next(err); // propagate original error if retry failed
        }
      }
      return;
    }

    // Start refresh flow
    _isRefreshing = true;

    final refreshToken = await _getTokens.refreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      await _handleRefreshFailure();
      _failQueue(err);
      _isRefreshing = false;
      handler.next(err);
      return;
    }

    final result = await _refreshTokens().run();
    await result.fold(
      (failure) async {
        await _handleRefreshFailure();
        _failQueue(err);
        _isRefreshing = false;
        handler.next(err);
      },
      (newTokens) async {
        final retryResponse = await _retryRequestWithNewToken(
          reqOptions,
          newTokens.accessToken,
        );
        _isRefreshing = false;
        handler.resolve(retryResponse);
        await _drainQueue(newTokens.accessToken);
      },
    );
  }

  bool _is401Error(DioException err) {
    final status = err.response?.statusCode;
    return status == 401;
  }

  bool _isRefreshRequest(RequestOptions options) {
    final uriPath = options.uri.path;
    if (uriPath.isNotEmpty) {
      return uriPath.endsWith(ApiUrls.refreshToken);
    }
    return options.path.endsWith(ApiUrls.refreshToken);
  }

  Future<Response<dynamic>> _retryRequestWithNewToken(
    RequestOptions requestOptions,
    String newAccess,
  ) async {
    requestOptions
      ..headers = {
        ...requestOptions.headers,
        'Authorization': 'Bearer $newAccess',
      }
      ..extra = {...requestOptions.extra, '__retry': true};

    return _dio.fetch<dynamic>(requestOptions);
  }

  Future<Response<dynamic>> _enqueueAndWait(RequestOptions requestOptions) {
    final completer = Completer<Response<dynamic>>();
    final queued = QueuedRequest(
      requestOptions: requestOptions,
      completer: completer,
    );
    _queue.add(queued);

    // When refresh completes, retry will be executed by _drainQueue
    return completer.future;
  }

  Future<void> _drainQueue(String newAccess) async {
    // Copy then clear to avoid mutation while iterating
    final queuedRequests = List<QueuedRequest>.from(_queue);
    _queue.clear();

    for (final request in queuedRequests) {
      try {
        final response = await _retryRequestWithNewToken(
          request.requestOptions,
          newAccess,
        );
        request.completer.complete(response);
      } catch (e) {
        request.completer.completeError(e);
      }
    }
  }

  void _failQueue(DioException err) {
    for (final request in _queue) {
      if (!request.completer.isCompleted) request.completer.completeError(err);
    }
    _queue.clear();
  }

  Future<void> _handleRefreshFailure() async {
    // If already handling refresh failure, skip to avoid multiple dialogs
    if (_isHandlingRefreshFailure) return;
    _isHandlingRefreshFailure = true;

    Future<void> executeRefreshFailureFlow() async {
      try {
        // Clear stored tokens
        await _getTokens.clearTokens();

        // Navigate to welcome screen
        // Using root navigator's context to ensure navigation works
        // from anywhere in the app, even if no BuildContext is available.
        final navContext = AppRouter.rootNavKey.currentContext;
        if (navContext != null && navContext.mounted) {
          navContext.goNamed(AppRoutes.login);
        } else {
          AppRouter.rootNavKey.currentState?.pushNamedAndRemoveUntil(
            AppRoutes.login,
            (route) => false,
          );
        }
      } finally {
        // Reset the flag after the flow completes or if any failure happens
        _isHandlingRefreshFailure = false;
      }
    }

    final context = AppRouter.rootNavKey.currentContext;
    if (context != null && context.mounted) {
      await SessionExpiredDialog.show(
        context,
        onPressed: () {
          Navigator.of(context, rootNavigator: true).pop();
          unawaited(executeRefreshFailureFlow());
        },
      );
    } else {
      await executeRefreshFailureFlow();
    }
  }
}

class QueuedRequest {
  final RequestOptions requestOptions;
  final Completer<Response<dynamic>> completer;

  QueuedRequest({required this.requestOptions, required this.completer});
}
