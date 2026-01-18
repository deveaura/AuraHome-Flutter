import 'package:dio/dio.dart';

import '../../../../core/constants/api_urls.dart';
import '../../../../core/services/api_service.dart';
import '../models/auth_tokens_model/auth_tokens_model.dart';
import '../models/enable_2fa_response/enable_2fa_response.dart';
import '../models/login_response_model/login_response_model.dart';
import '../models/verify_otp_response.dart/verify_otp_response.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponseModel> login(String email, String password);

  Future<int> sendVerificationEmail(String email);

  Future<LoginSuccessModel> verifyEmail(int userId, String otp);

  Future<LoginSuccessModel> verify2fa(int userId, String code);

  Future<LoginSuccessModel> verifyRecoveryCode(int userId, String backupCode);

  Future<AuthTokensModel> refreshToken(String refreshToken);

  Future<void> logout();

  Future<void> logoutAll();

  Future<void> logoutEverywhere();

  Future<void> changePassword(
    String oldPassword,
    String newPassword,
    String newPasswordConfirmation,
  );

  Future<int> forgotPassword(String email);

  Future<VerifyOtpResponse> verifyOtp(int userId, String otp);

  Future<void> resetPassword(
    String token,
    String newPassword,
    String newPasswordConfirmation,
  );

  /// Enable two-factor authentication
  /// [method] can be 'email' or 'app'
  Future<Enable2faResponse> enable2fa(String method, String password);

  /// Confirm 2FA setup for authenticator app method
  Future<void> confirm2fa(String code);

  /// Disable two-factor authentication
  Future<void> disable2fa(String password);

  Future<void> updateFcmToken(String fcmToken);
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
  Future<LoginSuccessModel> verifyEmail(int userId, String otp) async {
    final url = ApiUrls.verifyEmail;
    final body = {'user_id': userId, 'otp': otp};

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
    final body = {'user_id': userId, 'recovery_code': backupCode};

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
    final headers = {'Authorization': 'Bearer $refreshToken'};

    final response = await ApiService.post(
      url: url,
      options: Options(headers: headers),
    );
    return AuthTokensModel.fromJson(response.data['data']);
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

  @override
  Future<void> changePassword(
    String oldPassword,
    String newPassword,
    String newPasswordConfirmation,
  ) async {
    final url = ApiUrls.changePassword;
    final body = {
      'old_password': oldPassword,
      'new_password': newPassword,
      'new_password_confirmation': newPasswordConfirmation,
    };

    await ApiService.post(url: url, data: body);
  }

  @override
  Future<int> forgotPassword(String email) async {
    final url = ApiUrls.forgotPassword;
    final body = {'email': email};

    final response = await ApiService.post(url: url, data: body);
    return response.data['data']['user_id'] as int;
  }

  @override
  Future<VerifyOtpResponse> verifyOtp(int userId, String otp) async {
    final url = ApiUrls.verifyOtp;
    final body = {'user_id': userId, 'otp': otp};

    final response = await ApiService.post(url: url, data: body);
    return VerifyOtpResponse.fromJson(response.data);
  }

  @override
  Future<void> resetPassword(
    String token,
    String newPassword,
    String newPasswordConfirmation,
  ) async {
    final url = ApiUrls.resetPassword;
    final body = {
      'new_password': newPassword,
      'new_password_confirmation': newPasswordConfirmation,
    };

    await ApiService.post(
      url: url,
      data: body,
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
  }

  @override
  Future<Enable2faResponse> enable2fa(String method, String password) async {
    final url = ApiUrls.enable2fa;
    final body = {'method': method, 'password': password};

    final response = await ApiService.post(url: url, data: body);
    return Enable2faResponse.fromJson(response.data);
  }

  @override
  Future<void> confirm2fa(String code) async {
    final url = ApiUrls.confirm2fa;
    final body = {'code': code};

    await ApiService.post(url: url, data: body);
  }

  @override
  Future<void> disable2fa(String password) async {
    final url = ApiUrls.disable2fa;
    final body = {'password': password};

    await ApiService.post(url: url, data: body);
  }

  @override
  Future<void> updateFcmToken(String fcmToken) async {
    final url = ApiUrls.updateFcm;
    final body = {'fcm_token': fcmToken};

    await ApiService.post(url: url, data: body);
  }
}
