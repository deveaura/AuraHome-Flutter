class DeviceSensor {
  final int id;
  final String sensorId;
  final String type;
  final String unit;
  final String mqttTopic;
  final DateTime createdAt;
  final DateTime updatedAt;

  DeviceSensor({
    required this.id,
    required this.sensorId,
    required this.type,
    required this.unit,
    required this.mqttTopic,
    required this.createdAt,
    required this.updatedAt,
  });
}
