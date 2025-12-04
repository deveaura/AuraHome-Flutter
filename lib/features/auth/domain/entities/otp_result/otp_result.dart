class OtpResult {
  final bool isVerified;
  final String message;
  final String? passwordResetToken;

  const OtpResult({
    required this.isVerified,
    required this.message,
    required this.passwordResetToken,
  });
}
