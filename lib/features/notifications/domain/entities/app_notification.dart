class AppNotification {
  final int id;
  final String title;
  final String body;
  final bool read;
  final NotificationData data;
  final DateTime timestamp;

  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.read,
    required this.data,
    required this.timestamp,
  });
}

class NotificationData {
  final String deviceToken;
  final String deviceType;
  final String alertType;
  final String value;
  final String? threshold;

  const NotificationData({
    required this.deviceToken,
    required this.deviceType,
    required this.alertType,
    required this.value,
    this.threshold,
  });
}
