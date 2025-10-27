import 'package:dio/dio.dart';

import '../../../../core/constants/api_urls.dart';
import '../../../../core/services/api_service.dart';
import '../models/auth_tokens_model/auth_tokens_model.dart';
import '../models/register_request_model/register_request_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthTokensModel> register({required RegisterRequestModel request});

  Future<AuthTokensModel> login({
    required String mobileNumber,
    required String password,
  });

  Future<AuthTokensModel> refreshToken({required String refreshToken});

  Future<bool> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl();

  @override
  Future<AuthTokensModel> register({
    required RegisterRequestModel request,
  }) async {
    final url = ApiUrls.register;
    final response = await ApiService.post(
      url: url,
      data: request.toFormData(),
    );
    // Expect 201 with user JSON
    return AuthTokensModel.fromJson(response.data['data']);
  }

  @override
  Future<AuthTokensModel> login({
    required String mobileNumber,
    required String password,
  }) async {
    final url = ApiUrls.login;
    final body = FormData.fromMap({
      'mobile_number': mobileNumber,
      'password': password,
    });

    final response = await ApiService.post(url: url, data: body);
    return AuthTokensModel.fromJson(response.data['data']);
  }

  @override
  Future<AuthTokensModel> refreshToken({required String refreshToken}) async {
    final url = ApiUrls.refreshToken;
    final response = await ApiService.post(
      url: url,
      options: Options(headers: {'Authorization': refreshToken}),
    );
    return AuthTokensModel.fromJson(response.data);
  }

  @override
  Future<bool> logout() async {
    final url = ApiUrls.logout;
    final response = await ApiService.post(url: url);
    final isSuccess = response.statusCode == 200;
    return isSuccess;
  }
}
