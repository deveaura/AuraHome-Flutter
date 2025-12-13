class DeviceControl {
  final int id;
  final String controlId;
  final String type;
  final String mqttTopic;
  final DateTime createdAt;
  final DateTime updatedAt;

  DeviceControl({
    required this.id,
    required this.controlId,
    required this.type,
    required this.mqttTopic,
    required this.createdAt,
    required this.updatedAt,
  });
}
