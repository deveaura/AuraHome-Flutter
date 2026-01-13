class User {
  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String address;
  final List<String> roles;
  final List<String> permissions;
  final bool twoFactorEnabled;
  final String? twoFactorMethod;
  final bool requiresPasswordChange;
  final String mqttUsername;
  final String mqttPassword;
  final bool isSubscribed;
  final DateTime createdAt;

  User({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.address,
    required this.roles,
    required this.permissions,
    required this.twoFactorEnabled,
    required this.twoFactorMethod,
    required this.requiresPasswordChange,
    required this.mqttUsername,
    required this.mqttPassword,
    required this.isSubscribed,
    required this.createdAt,
  });
}
