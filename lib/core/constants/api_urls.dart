class ApiUrls {
  ApiUrls._();

  // Auth
  static const login = "/api/auth/login";
  static const sendVerificationEmail = "/api/auth/send-verification-email";
  static const verifyEmail = "/api/auth/verify-email";
  static const verify2fa = "/api/auth/verify-2fa";
  static const refreshToken = "/api/auth/refresh";
  static const logout = "/api/auth/logout";
  static const logoutAll = "/api/auth/logout-all";
  static const logoutEverywhere = "/api/auth/logout-everywhere";
  static const changePassword = "/api/auth/change-password";
  static const forgotPassword = "/api/auth/forgot-password";
  static const verifyOtp = "/api/auth/verify-otp";
  static const resetPassword = "/api/auth/reset-password";
  static const updateFcm = "/api/auth/update-fcm-token";

  // Two-Factor Authentication
  static const enable2fa = "/api/auth/enable-2fa";
  static const confirm2fa = "/api/auth/confirm-2fa";
  static const disable2fa = "/api/auth/disable-2fa";

  // Home
  static const devices = "/api/devices";
  static const weatherUrl =
      "https://api.openweathermap.org/data/2.5/weather?lat=44.34&lon=10.99&appid={API key}";

  // Device
  static String deviceLocation(int deviceId) =>
      "/api/devices/$deviceId/location";
}
