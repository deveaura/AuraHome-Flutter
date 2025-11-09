import 'package:dio/dio.dart';

import '../../../../core/constants/api_urls.dart';
import '../../../../core/services/api_service.dart';
import '../models/auth_tokens_model/auth_tokens_model.dart';
import '../models/login_response_model/login_response_model.dart';
import '../models/verify_email_response/verify_email_response.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponseModel> login(String email, String password);

  Future<int> sendVerificationEmail(String email);

  Future<VerifyEmailResponse> verifyEmail(int userId, String otp);

  Future<LoginSuccessModel> verify2fa(int userId, String code);

  Future<LoginSuccessModel> verifyRecoveryCode(int userId, String backupCode);

  Future<AuthTokensModel> refreshToken(String refreshToken);

  Future<void> logout();

  Future<void> logoutAll();

  Future<void> logoutEverywhere();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl();

  @override
  Future<LoginResponseModel> login(String email, String password) async {
    final url = ApiUrls.login;
    final body = {'email': email, 'password': password};

    final response = await ApiService.post(url: url, data: body);
    return LoginResponseModel.fromJson(response.data);
  }

  @override
  Future<int> sendVerificationEmail(String email) async {
    final url = ApiUrls.sendVerificationEmail;
    final body = {'email': email};

    final response = await ApiService.post(url: url, data: body);
    return response.data['data']['user_id'] as int;
  }

  @override
  Future<VerifyEmailResponse> verifyEmail(int userId, String otp) async {
    final url = ApiUrls.verifyEmail;
    final body = {'user_id': userId, 'otp': otp};

    final response = await ApiService.post(url: url, data: body);
    return VerifyEmailResponse.fromJson(response.data['data']);
  }

  @override
  Future<LoginSuccessModel> verify2fa(int userId, String code) async {
    final url = ApiUrls.verify2fa;
    final body = {'user_id': userId, 'code': code};

    final response = await ApiService.post(url: url, data: body);
    final result = LoginResponseModel.fromJson(response.data);

    return result.when(
      success: (user, tokens) => result as LoginSuccessModel,
      twoFactorRequired: (_, _, _, message) =>
          throw Exception('Unexpected 2FA response: $message'),
      emailVerificationRequired: (_, _, message) =>
          throw Exception('Unexpected email verification response: $message'),
    );
  }

  @override
  Future<LoginSuccessModel> verifyRecoveryCode(
    int userId,
    String backupCode,
  ) async {
    final url = ApiUrls.verify2fa;
    final body = {'user_id': userId, 'recover_code': backupCode};

    final response = await ApiService.post(url: url, data: body);
    final result = LoginResponseModel.fromJson(response.data);

    return result.when(
      success: (user, tokens) => result as LoginSuccessModel,
      twoFactorRequired: (_, _, _, message) =>
          throw Exception('Unexpected 2FA response: $message'),
      emailVerificationRequired: (_, _, message) =>
          throw Exception('Unexpected email verification response: $message'),
    );
  }

  @override
  Future<AuthTokensModel> refreshToken(String refreshToken) async {
    final url = ApiUrls.refreshToken;
    final response = await ApiService.post(
      url: url,
      options: Options(headers: {'Authorization': refreshToken}),
    );
    return AuthTokensModel.fromJson(response.data);
  }

  @override
  Future<void> logout() async {
    final url = ApiUrls.logout;

    await ApiService.post(url: url);
  }

  @override
  Future<void> logoutAll() async {
    final url = ApiUrls.logoutAll;

    await ApiService.post(url: url);
  }

  @override
  Future<void> logoutEverywhere() async {
    final url = ApiUrls.logoutEverywhere;

    await ApiService.post(url: url);
  }
}
