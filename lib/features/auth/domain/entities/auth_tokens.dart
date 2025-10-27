class AuthTokens {
  final String accessToken;
  final DateTime expiresIn;
  final String? refreshToken;
  final DateTime? refreshExpiresIn;

  AuthTokens({
    required this.accessToken,
    required this.expiresIn,
    required this.refreshToken,
    required this.refreshExpiresIn,
  });
}
