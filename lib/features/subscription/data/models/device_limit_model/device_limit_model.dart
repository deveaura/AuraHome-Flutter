import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/device_limit/device_limit.dart';

part 'device_limit_model.freezed.dart';
part 'device_limit_model.g.dart';

@freezed
abstract class DeviceLimitModel with _$DeviceLimitModel {
  const DeviceLimitModel._();

  const factory DeviceLimitModel({
    required bool canAddDevice,
    required int remainingSlots,
  }) = _DeviceLimitModel;

  factory DeviceLimitModel.fromJson(Map<String, dynamic> json) =>
      _$DeviceLimitModelFromJson(json);

  DeviceLimit toEntity() =>
      DeviceLimit(canAddDevice: canAddDevice, remainingSlots: remainingSlots);
}
