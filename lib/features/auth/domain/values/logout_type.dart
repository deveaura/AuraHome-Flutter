/// Represents the scope of logout operation
enum LogoutType {
  /// Logout from current device only
  currentDevice,

  /// Logout from all other devices except current
  allOtherDevices,

  /// Logout from all devices including current
  allDevices,
}
