class SensorReading {
  final String sensorId;
  final String type;
  final double value;
  final String unit;
  final DateTime timestamp;

  SensorReading({
    required this.sensorId,
    required this.type,
    required this.value,
    required this.unit,
    required this.timestamp,
  });
}
