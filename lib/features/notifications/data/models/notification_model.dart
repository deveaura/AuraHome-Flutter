import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/dependencies/injection_container.dart';
import '../../domain/entities/app_notification.dart';
import '../../domain/repositories/notifications_repository.dart';

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

@freezed
abstract class NotificationModel with _$NotificationModel {
  @JsonSerializable(explicitToJson: true)
  const factory NotificationModel({
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) = _NotificationModel;

  const NotificationModel._();

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);

  factory NotificationModel.fromFirebase(RemoteMessage message) {
    final title = message.notification?.title;
    final body = message.notification?.body;

    if (title == null || body == null) {
      throw ArgumentError('Invalid Firebase notification format');
    }

    return NotificationModel(
      title: title,
      body: body,
      data: message.data.isNotEmpty
          ? Map<String, dynamic>.from(message.data)
          : null,
    );
  }

  /// Detect notification type from data payload
  NotificationType _detectType() {
    if (data == null) return NotificationType.system;

    final typeField = data!['type'] as String?;
    if (typeField != null) {
      if (typeField == 'subscription_expiring' ||
          typeField == 'subscription_expired') {
        return NotificationType.subscription;
      }
    }

    // Check for device-specific fields
    if (data!.containsKey('device_token') &&
        data!.containsKey('device_type') &&
        data!.containsKey('alert_type')) {
      return NotificationType.device;
    }

    return NotificationType.system;
  }

  /// Serialize data to JSON string for database storage
  String? _serializeData() {
    if (data == null) return null;
    return jsonEncode(data);
  }

  Future<void> insertToDatabase() async {
    final repository = getIt<NotificationsRepository>();
    final type = _detectType();
    final serializedData = _serializeData();

    await repository
        .insertNotification(
          title: title,
          body: body,
          type: type.name,
          data: serializedData,
        )
        .run();
  }
}
