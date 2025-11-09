class AppPreferences {
  static const isDarkMode = 'IS_DARK_MODE';
  static const isFirstLaunch = 'IS_FIRST_LAUNCH';
  static const shouldRedirectToHome = 'SHOULD_REDIRECT_TO_HOME';

  static const allowedList = [isDarkMode, isFirstLaunch, shouldRedirectToHome];
}

class SecurePreferences {
  static const user = 'USER';
  static const accessToken = 'ACCESS_TOKEN';
  static const refreshToken = 'REFRESH_TOKEN';
}
