import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_limit.freezed.dart';

@freezed
abstract class DeviceLimit with _$DeviceLimit {
  const factory DeviceLimit({
    required bool canAddDevice,
    required int remainingSlots,
  }) = _DeviceLimit;
}
