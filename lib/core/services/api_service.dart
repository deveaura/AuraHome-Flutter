import 'package:dio/dio.dart';

import '../dependencies/injection_container.dart';

class ApiService {
  static Dio initDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: "https://dev.aurahome.deveaura.com",
        validateStatus: (status) {
          if (status == null) {
            return false;
          } else if (status >= 200 && status < 300) {
            return true;
          } else {
            return false;
          }
        },
        headers: {'Accept': 'application/json'},
      ),
    );

    return dio;
  }

  static final _dio = getIt.get<Dio>();

  static Future<Response> get({
    required String url,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.get(
      url,
      queryParameters: queryParameters,
      options: options ?? Options(headers: {'Accept': 'application/json'}),
    );
  }

  static Future<Response> download({
    required String url,
    required dynamic savePath,
    Map<String, dynamic>? queryParameters,
    Options? options,
    ProgressCallback? onReceiveProgress,
    CancelToken? cancelToken,
  }) async {
    return await _dio.download(
      url,
      savePath,
      queryParameters: queryParameters,
      options: options ?? Options(responseType: ResponseType.bytes),
      onReceiveProgress: onReceiveProgress,
      cancelToken: cancelToken,
    );
  }

  static Future<Response> post({
    required String url,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.post(
      url,
      queryParameters: queryParameters,
      options:
          options ??
          Options(
            contentType: (data == null)
                ? null
                : (data is FormData)
                ? 'multipart/form-data'
                : 'application/json',
            headers: {'Accept': 'application/json'},
          ),
      data: data,
    );
  }

  static Future<Response> put({
    required String url,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.put(
      url,
      queryParameters: queryParameters,
      options:
          options ??
          Options(
            contentType: (data == null)
                ? null
                : (data is FormData)
                ? 'multipart/form-data'
                : 'application/json',
            headers: {'Accept': 'application/json'},
          ),
      data: data,
    );
  }

  static Future<Response> patch({
    required String url,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.patch(
      url,
      queryParameters: queryParameters,
      options:
          options ??
          Options(
            contentType: (data == null)
                ? null
                : (data is FormData)
                ? 'multipart/form-data'
                : 'application/json',
            headers: {'Accept': 'application/json'},
          ),
      data: data,
    );
  }

  static Future<Response> delete({
    required String url,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.delete(
      url,
      queryParameters: queryParameters,
      options: options ?? Options(headers: {'Accept': 'application/json'}),
    );
  }
}
