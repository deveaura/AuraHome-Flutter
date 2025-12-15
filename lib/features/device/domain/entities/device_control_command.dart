class DeviceControlCommand {
  final String controlId;
  final String type;
  final Map<String, dynamic> command;

  DeviceControlCommand({
    required this.controlId,
    required this.type,
    required this.command,
  });
}
