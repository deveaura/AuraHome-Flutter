class AppPreferences {
  static const isDarkMode = 'IS_DARK_MODE';
  static const isFirstLaunch = 'IS_FIRST_LAUNCH';
  static const shouldRedirectToHome = 'SHOULD_REDIRECT_TO_HOME';

  // Device time control preferences (per device)
  static String dgpStartTime(int deviceId) => 'DGP_START_TIME_$deviceId';
  static String dgpEndTime(int deviceId) => 'DGP_END_TIME_$deviceId';

  static const allowedList = [isDarkMode, isFirstLaunch, shouldRedirectToHome];
}

class SecurePreferences {
  static const user = 'USER';
  static const accessToken = 'ACCESS_TOKEN';
  static const refreshToken = 'REFRESH_TOKEN';
}
