import '../auth_tokens/auth_tokens.dart';
import '../user/user.dart';

class VerifyEmailResult {
  final User user;
  final AuthTokens tokens;

  const VerifyEmailResult({required this.user, required this.tokens});
}
