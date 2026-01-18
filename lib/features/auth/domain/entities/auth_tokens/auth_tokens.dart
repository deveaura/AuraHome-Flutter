class AuthTokens {
  final String accessToken;
  final DateTime expiresAt;
  final String? refreshToken;
  final DateTime? refreshExpiresAt;

  AuthTokens({
    required this.accessToken,
    required this.expiresAt,
    required this.refreshToken,
    required this.refreshExpiresAt,
  });
}
