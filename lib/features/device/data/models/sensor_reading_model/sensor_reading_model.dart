import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/sensor_reading.dart';

part 'sensor_reading_model.freezed.dart';
part 'sensor_reading_model.g.dart';

@freezed
abstract class SensorReadingModel with _$SensorReadingModel {
  const factory SensorReadingModel({
    required String sensorId,
    required String type,
    required double value,
    required String unit,
    required DateTime timestamp,
  }) = _SensorReadingModel;

  const SensorReadingModel._();

  factory SensorReadingModel.fromJson(Map<String, dynamic> json) =>
      _$SensorReadingModelFromJson(json);

  SensorReading toEntity() {
    return SensorReading(
      sensorId: sensorId,
      type: type,
      value: value,
      unit: unit,
      timestamp: timestamp,
    );
  }
}
