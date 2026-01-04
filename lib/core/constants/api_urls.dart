class ApiUrls {
  ApiUrls._();

  // Splash
  static const checkServerHealth = "/api/health";
  static const subscriptionStatus = "/api/subscriptions/status";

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
  static const weatherBase = "https://api.openweathermap.org/data/2.5/weather";

  // Device
  static String deviceLocation(int deviceId) =>
      "/api/devices/$deviceId/location";

  // Subscription
  static const subscriptionPlans = "/api/subscriptions/plans";
  static const currentSubscription = "/api/subscriptions/current";
  static const subscriptionHistory = "/api/subscriptions/history";
  static const cancelSubscription = "/api/subscriptions/cancel";
  static const deviceLimit = "/api/subscriptions/device-limit";
}
