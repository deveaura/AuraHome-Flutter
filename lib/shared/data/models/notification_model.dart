import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/database/app_database.dart';
import '../../../core/dependencies/injection_container.dart';

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

@freezed
abstract class NotificationModel with _$NotificationModel {
  @JsonSerializable(explicitToJson: true)
  const factory NotificationModel({
    required String title,
    required String body,
    required DataModel data,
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
      data: DataModel.fromJson(Map<String, dynamic>.from(message.data)),
    );
  }

  Future<void> insertToDatabase() async {
    final db = getIt<AppDatabase>();
    final notificationsCompanion = NotificationsTableCompanion.insert(
      title: title,
      body: body,
      deviceToken: data.deviceToken,
      deviceType: data.deviceType,
      alertType: data.alertType,
      value: data.value,
      threshold: data.threshold,
      timestamp: DateTime.now(),
    );

    await db.notificationsDao.insertNotification(notificationsCompanion);
  }
}

@freezed
abstract class DataModel with _$DataModel {
  const factory DataModel({
    required String deviceToken,
    required String deviceType,
    required String alertType,
    required String value,
    required String threshold,
  }) = _DataModel;

  const DataModel._();

  factory DataModel.fromJson(Map<String, dynamic> json) =>
      _$DataModelFromJson(json);
}
