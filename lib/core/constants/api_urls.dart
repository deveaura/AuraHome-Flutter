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

  // Home
  static const ipGeolocationUrl = "https://api.ipgeolocation.io/v2/ipgeo";
  static const weatherUrl =
      "https://api.openweathermap.org/data/2.5/weather?lat=44.34&lon=10.99&appid={API key}";
}
