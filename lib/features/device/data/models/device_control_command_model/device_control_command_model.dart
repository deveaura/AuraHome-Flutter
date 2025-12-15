import '../../../domain/entities/device_control_command.dart';

class DeviceControlCommandModel {
  final String controlId;
  final String type;
  final Map<String, dynamic> command;

  DeviceControlCommandModel({
    required this.controlId,
    required this.type,
    required this.command,
  });

  Map<String, dynamic> toJson() {
    return command;
  }

  factory DeviceControlCommandModel.fromEntity(DeviceControlCommand entity) {
    return DeviceControlCommandModel(
      controlId: entity.controlId,
      type: entity.type,
      command: entity.command,
    );
  }
}
