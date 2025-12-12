// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FirebaseTopicsTable extends FirebaseTopics
    with TableInfo<$FirebaseTopicsTable, FirebaseTopicRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FirebaseTopicsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _topicNameMeta = const VerificationMeta(
    'topicName',
  );
  @override
  late final GeneratedColumn<String> topicName = GeneratedColumn<String>(
    'topic_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _isSubscribedMeta = const VerificationMeta(
    'isSubscribed',
  );
  @override
  late final GeneratedColumn<bool> isSubscribed = GeneratedColumn<bool>(
    'is_subscribed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_subscribed" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _subscribedAtMeta = const VerificationMeta(
    'subscribedAt',
  );
  @override
  late final GeneratedColumn<DateTime> subscribedAt = GeneratedColumn<DateTime>(
    'subscribed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    topicName,
    isSubscribed,
    subscribedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'firebase_topics';
  @override
  VerificationContext validateIntegrity(
    Insertable<FirebaseTopicRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('topic_name')) {
      context.handle(
        _topicNameMeta,
        topicName.isAcceptableOrUnknown(data['topic_name']!, _topicNameMeta),
      );
    } else if (isInserting) {
      context.missing(_topicNameMeta);
    }
    if (data.containsKey('is_subscribed')) {
      context.handle(
        _isSubscribedMeta,
        isSubscribed.isAcceptableOrUnknown(
          data['is_subscribed']!,
          _isSubscribedMeta,
        ),
      );
    }
    if (data.containsKey('subscribed_at')) {
      context.handle(
        _subscribedAtMeta,
        subscribedAt.isAcceptableOrUnknown(
          data['subscribed_at']!,
          _subscribedAtMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FirebaseTopicRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FirebaseTopicRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      topicName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}topic_name'],
      )!,
      isSubscribed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_subscribed'],
      )!,
      subscribedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}subscribed_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $FirebaseTopicsTable createAlias(String alias) {
    return $FirebaseTopicsTable(attachedDatabase, alias);
  }
}

class FirebaseTopicRow extends DataClass
    implements Insertable<FirebaseTopicRow> {
  final int id;
  final String topicName;
  final bool isSubscribed;
  final DateTime subscribedAt;
  final DateTime? updatedAt;
  const FirebaseTopicRow({
    required this.id,
    required this.topicName,
    required this.isSubscribed,
    required this.subscribedAt,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['topic_name'] = Variable<String>(topicName);
    map['is_subscribed'] = Variable<bool>(isSubscribed);
    map['subscribed_at'] = Variable<DateTime>(subscribedAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    return map;
  }

  FirebaseTopicsCompanion toCompanion(bool nullToAbsent) {
    return FirebaseTopicsCompanion(
      id: Value(id),
      topicName: Value(topicName),
      isSubscribed: Value(isSubscribed),
      subscribedAt: Value(subscribedAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory FirebaseTopicRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FirebaseTopicRow(
      id: serializer.fromJson<int>(json['id']),
      topicName: serializer.fromJson<String>(json['topicName']),
      isSubscribed: serializer.fromJson<bool>(json['isSubscribed']),
      subscribedAt: serializer.fromJson<DateTime>(json['subscribedAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'topicName': serializer.toJson<String>(topicName),
      'isSubscribed': serializer.toJson<bool>(isSubscribed),
      'subscribedAt': serializer.toJson<DateTime>(subscribedAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
    };
  }

  FirebaseTopicRow copyWith({
    int? id,
    String? topicName,
    bool? isSubscribed,
    DateTime? subscribedAt,
    Value<DateTime?> updatedAt = const Value.absent(),
  }) => FirebaseTopicRow(
    id: id ?? this.id,
    topicName: topicName ?? this.topicName,
    isSubscribed: isSubscribed ?? this.isSubscribed,
    subscribedAt: subscribedAt ?? this.subscribedAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  FirebaseTopicRow copyWithCompanion(FirebaseTopicsCompanion data) {
    return FirebaseTopicRow(
      id: data.id.present ? data.id.value : this.id,
      topicName: data.topicName.present ? data.topicName.value : this.topicName,
      isSubscribed: data.isSubscribed.present
          ? data.isSubscribed.value
          : this.isSubscribed,
      subscribedAt: data.subscribedAt.present
          ? data.subscribedAt.value
          : this.subscribedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FirebaseTopicRow(')
          ..write('id: $id, ')
          ..write('topicName: $topicName, ')
          ..write('isSubscribed: $isSubscribed, ')
          ..write('subscribedAt: $subscribedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, topicName, isSubscribed, subscribedAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FirebaseTopicRow &&
          other.id == this.id &&
          other.topicName == this.topicName &&
          other.isSubscribed == this.isSubscribed &&
          other.subscribedAt == this.subscribedAt &&
          other.updatedAt == this.updatedAt);
}

class FirebaseTopicsCompanion extends UpdateCompanion<FirebaseTopicRow> {
  final Value<int> id;
  final Value<String> topicName;
  final Value<bool> isSubscribed;
  final Value<DateTime> subscribedAt;
  final Value<DateTime?> updatedAt;
  const FirebaseTopicsCompanion({
    this.id = const Value.absent(),
    this.topicName = const Value.absent(),
    this.isSubscribed = const Value.absent(),
    this.subscribedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  FirebaseTopicsCompanion.insert({
    this.id = const Value.absent(),
    required String topicName,
    this.isSubscribed = const Value.absent(),
    this.subscribedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : topicName = Value(topicName);
  static Insertable<FirebaseTopicRow> custom({
    Expression<int>? id,
    Expression<String>? topicName,
    Expression<bool>? isSubscribed,
    Expression<DateTime>? subscribedAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (topicName != null) 'topic_name': topicName,
      if (isSubscribed != null) 'is_subscribed': isSubscribed,
      if (subscribedAt != null) 'subscribed_at': subscribedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  FirebaseTopicsCompanion copyWith({
    Value<int>? id,
    Value<String>? topicName,
    Value<bool>? isSubscribed,
    Value<DateTime>? subscribedAt,
    Value<DateTime?>? updatedAt,
  }) {
    return FirebaseTopicsCompanion(
      id: id ?? this.id,
      topicName: topicName ?? this.topicName,
      isSubscribed: isSubscribed ?? this.isSubscribed,
      subscribedAt: subscribedAt ?? this.subscribedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (topicName.present) {
      map['topic_name'] = Variable<String>(topicName.value);
    }
    if (isSubscribed.present) {
      map['is_subscribed'] = Variable<bool>(isSubscribed.value);
    }
    if (subscribedAt.present) {
      map['subscribed_at'] = Variable<DateTime>(subscribedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FirebaseTopicsCompanion(')
          ..write('id: $id, ')
          ..write('topicName: $topicName, ')
          ..write('isSubscribed: $isSubscribed, ')
          ..write('subscribedAt: $subscribedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $NotificationsTableTable extends NotificationsTable
    with TableInfo<$NotificationsTableTable, NotificationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotificationsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceTokenMeta = const VerificationMeta(
    'deviceToken',
  );
  @override
  late final GeneratedColumn<String> deviceToken = GeneratedColumn<String>(
    'device_token',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceTypeMeta = const VerificationMeta(
    'deviceType',
  );
  @override
  late final GeneratedColumn<String> deviceType = GeneratedColumn<String>(
    'device_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _alertTypeMeta = const VerificationMeta(
    'alertType',
  );
  @override
  late final GeneratedColumn<String> alertType = GeneratedColumn<String>(
    'alert_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _thresholdMeta = const VerificationMeta(
    'threshold',
  );
  @override
  late final GeneratedColumn<String> threshold = GeneratedColumn<String>(
    'threshold',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _readMeta = const VerificationMeta('read');
  @override
  late final GeneratedColumn<bool> read = GeneratedColumn<bool>(
    'read',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("read" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    body,
    deviceToken,
    deviceType,
    alertType,
    value,
    threshold,
    timestamp,
    read,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notifications';
  @override
  VerificationContext validateIntegrity(
    Insertable<NotificationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('device_token')) {
      context.handle(
        _deviceTokenMeta,
        deviceToken.isAcceptableOrUnknown(
          data['device_token']!,
          _deviceTokenMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_deviceTokenMeta);
    }
    if (data.containsKey('device_type')) {
      context.handle(
        _deviceTypeMeta,
        deviceType.isAcceptableOrUnknown(data['device_type']!, _deviceTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceTypeMeta);
    }
    if (data.containsKey('alert_type')) {
      context.handle(
        _alertTypeMeta,
        alertType.isAcceptableOrUnknown(data['alert_type']!, _alertTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_alertTypeMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('threshold')) {
      context.handle(
        _thresholdMeta,
        threshold.isAcceptableOrUnknown(data['threshold']!, _thresholdMeta),
      );
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('read')) {
      context.handle(
        _readMeta,
        read.isAcceptableOrUnknown(data['read']!, _readMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NotificationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NotificationRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      deviceToken: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_token'],
      )!,
      deviceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_type'],
      )!,
      alertType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alert_type'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      threshold: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}threshold'],
      ),
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      read: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}read'],
      )!,
    );
  }

  @override
  $NotificationsTableTable createAlias(String alias) {
    return $NotificationsTableTable(attachedDatabase, alias);
  }
}

class NotificationRow extends DataClass implements Insertable<NotificationRow> {
  final int id;
  final String title;
  final String body;
  final String deviceToken;
  final String deviceType;
  final String alertType;
  final String value;
  final String? threshold;
  final DateTime timestamp;
  final bool read;
  const NotificationRow({
    required this.id,
    required this.title,
    required this.body,
    required this.deviceToken,
    required this.deviceType,
    required this.alertType,
    required this.value,
    this.threshold,
    required this.timestamp,
    required this.read,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    map['device_token'] = Variable<String>(deviceToken);
    map['device_type'] = Variable<String>(deviceType);
    map['alert_type'] = Variable<String>(alertType);
    map['value'] = Variable<String>(value);
    if (!nullToAbsent || threshold != null) {
      map['threshold'] = Variable<String>(threshold);
    }
    map['timestamp'] = Variable<DateTime>(timestamp);
    map['read'] = Variable<bool>(read);
    return map;
  }

  NotificationsTableCompanion toCompanion(bool nullToAbsent) {
    return NotificationsTableCompanion(
      id: Value(id),
      title: Value(title),
      body: Value(body),
      deviceToken: Value(deviceToken),
      deviceType: Value(deviceType),
      alertType: Value(alertType),
      value: Value(value),
      threshold: threshold == null && nullToAbsent
          ? const Value.absent()
          : Value(threshold),
      timestamp: Value(timestamp),
      read: Value(read),
    );
  }

  factory NotificationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NotificationRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      deviceToken: serializer.fromJson<String>(json['deviceToken']),
      deviceType: serializer.fromJson<String>(json['deviceType']),
      alertType: serializer.fromJson<String>(json['alertType']),
      value: serializer.fromJson<String>(json['value']),
      threshold: serializer.fromJson<String?>(json['threshold']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      read: serializer.fromJson<bool>(json['read']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'deviceToken': serializer.toJson<String>(deviceToken),
      'deviceType': serializer.toJson<String>(deviceType),
      'alertType': serializer.toJson<String>(alertType),
      'value': serializer.toJson<String>(value),
      'threshold': serializer.toJson<String?>(threshold),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'read': serializer.toJson<bool>(read),
    };
  }

  NotificationRow copyWith({
    int? id,
    String? title,
    String? body,
    String? deviceToken,
    String? deviceType,
    String? alertType,
    String? value,
    Value<String?> threshold = const Value.absent(),
    DateTime? timestamp,
    bool? read,
  }) => NotificationRow(
    id: id ?? this.id,
    title: title ?? this.title,
    body: body ?? this.body,
    deviceToken: deviceToken ?? this.deviceToken,
    deviceType: deviceType ?? this.deviceType,
    alertType: alertType ?? this.alertType,
    value: value ?? this.value,
    threshold: threshold.present ? threshold.value : this.threshold,
    timestamp: timestamp ?? this.timestamp,
    read: read ?? this.read,
  );
  NotificationRow copyWithCompanion(NotificationsTableCompanion data) {
    return NotificationRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      deviceToken: data.deviceToken.present
          ? data.deviceToken.value
          : this.deviceToken,
      deviceType: data.deviceType.present
          ? data.deviceType.value
          : this.deviceType,
      alertType: data.alertType.present ? data.alertType.value : this.alertType,
      value: data.value.present ? data.value.value : this.value,
      threshold: data.threshold.present ? data.threshold.value : this.threshold,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      read: data.read.present ? data.read.value : this.read,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NotificationRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('deviceToken: $deviceToken, ')
          ..write('deviceType: $deviceType, ')
          ..write('alertType: $alertType, ')
          ..write('value: $value, ')
          ..write('threshold: $threshold, ')
          ..write('timestamp: $timestamp, ')
          ..write('read: $read')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    body,
    deviceToken,
    deviceType,
    alertType,
    value,
    threshold,
    timestamp,
    read,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.body == this.body &&
          other.deviceToken == this.deviceToken &&
          other.deviceType == this.deviceType &&
          other.alertType == this.alertType &&
          other.value == this.value &&
          other.threshold == this.threshold &&
          other.timestamp == this.timestamp &&
          other.read == this.read);
}

class NotificationsTableCompanion extends UpdateCompanion<NotificationRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> body;
  final Value<String> deviceToken;
  final Value<String> deviceType;
  final Value<String> alertType;
  final Value<String> value;
  final Value<String?> threshold;
  final Value<DateTime> timestamp;
  final Value<bool> read;
  const NotificationsTableCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.deviceToken = const Value.absent(),
    this.deviceType = const Value.absent(),
    this.alertType = const Value.absent(),
    this.value = const Value.absent(),
    this.threshold = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.read = const Value.absent(),
  });
  NotificationsTableCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String body,
    required String deviceToken,
    required String deviceType,
    required String alertType,
    required String value,
    this.threshold = const Value.absent(),
    required DateTime timestamp,
    this.read = const Value.absent(),
  }) : title = Value(title),
       body = Value(body),
       deviceToken = Value(deviceToken),
       deviceType = Value(deviceType),
       alertType = Value(alertType),
       value = Value(value),
       timestamp = Value(timestamp);
  static Insertable<NotificationRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? deviceToken,
    Expression<String>? deviceType,
    Expression<String>? alertType,
    Expression<String>? value,
    Expression<String>? threshold,
    Expression<DateTime>? timestamp,
    Expression<bool>? read,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (deviceToken != null) 'device_token': deviceToken,
      if (deviceType != null) 'device_type': deviceType,
      if (alertType != null) 'alert_type': alertType,
      if (value != null) 'value': value,
      if (threshold != null) 'threshold': threshold,
      if (timestamp != null) 'timestamp': timestamp,
      if (read != null) 'read': read,
    });
  }

  NotificationsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? body,
    Value<String>? deviceToken,
    Value<String>? deviceType,
    Value<String>? alertType,
    Value<String>? value,
    Value<String?>? threshold,
    Value<DateTime>? timestamp,
    Value<bool>? read,
  }) {
    return NotificationsTableCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      deviceToken: deviceToken ?? this.deviceToken,
      deviceType: deviceType ?? this.deviceType,
      alertType: alertType ?? this.alertType,
      value: value ?? this.value,
      threshold: threshold ?? this.threshold,
      timestamp: timestamp ?? this.timestamp,
      read: read ?? this.read,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (deviceToken.present) {
      map['device_token'] = Variable<String>(deviceToken.value);
    }
    if (deviceType.present) {
      map['device_type'] = Variable<String>(deviceType.value);
    }
    if (alertType.present) {
      map['alert_type'] = Variable<String>(alertType.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (threshold.present) {
      map['threshold'] = Variable<String>(threshold.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (read.present) {
      map['read'] = Variable<bool>(read.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotificationsTableCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('deviceToken: $deviceToken, ')
          ..write('deviceType: $deviceType, ')
          ..write('alertType: $alertType, ')
          ..write('value: $value, ')
          ..write('threshold: $threshold, ')
          ..write('timestamp: $timestamp, ')
          ..write('read: $read')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FirebaseTopicsTable firebaseTopics = $FirebaseTopicsTable(this);
  late final $NotificationsTableTable notificationsTable =
      $NotificationsTableTable(this);
  late final FirebaseTopicsDao firebaseTopicsDao = FirebaseTopicsDao(
    this as AppDatabase,
  );
  late final NotificationsDao notificationsDao = NotificationsDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    firebaseTopics,
    notificationsTable,
  ];
}

typedef $$FirebaseTopicsTableCreateCompanionBuilder =
    FirebaseTopicsCompanion Function({
      Value<int> id,
      required String topicName,
      Value<bool> isSubscribed,
      Value<DateTime> subscribedAt,
      Value<DateTime?> updatedAt,
    });
typedef $$FirebaseTopicsTableUpdateCompanionBuilder =
    FirebaseTopicsCompanion Function({
      Value<int> id,
      Value<String> topicName,
      Value<bool> isSubscribed,
      Value<DateTime> subscribedAt,
      Value<DateTime?> updatedAt,
    });

class $$FirebaseTopicsTableFilterComposer
    extends Composer<_$AppDatabase, $FirebaseTopicsTable> {
  $$FirebaseTopicsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get topicName => $composableBuilder(
    column: $table.topicName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSubscribed => $composableBuilder(
    column: $table.isSubscribed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get subscribedAt => $composableBuilder(
    column: $table.subscribedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FirebaseTopicsTableOrderingComposer
    extends Composer<_$AppDatabase, $FirebaseTopicsTable> {
  $$FirebaseTopicsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get topicName => $composableBuilder(
    column: $table.topicName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSubscribed => $composableBuilder(
    column: $table.isSubscribed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get subscribedAt => $composableBuilder(
    column: $table.subscribedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FirebaseTopicsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FirebaseTopicsTable> {
  $$FirebaseTopicsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get topicName =>
      $composableBuilder(column: $table.topicName, builder: (column) => column);

  GeneratedColumn<bool> get isSubscribed => $composableBuilder(
    column: $table.isSubscribed,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get subscribedAt => $composableBuilder(
    column: $table.subscribedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$FirebaseTopicsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FirebaseTopicsTable,
          FirebaseTopicRow,
          $$FirebaseTopicsTableFilterComposer,
          $$FirebaseTopicsTableOrderingComposer,
          $$FirebaseTopicsTableAnnotationComposer,
          $$FirebaseTopicsTableCreateCompanionBuilder,
          $$FirebaseTopicsTableUpdateCompanionBuilder,
          (
            FirebaseTopicRow,
            BaseReferences<
              _$AppDatabase,
              $FirebaseTopicsTable,
              FirebaseTopicRow
            >,
          ),
          FirebaseTopicRow,
          PrefetchHooks Function()
        > {
  $$FirebaseTopicsTableTableManager(
    _$AppDatabase db,
    $FirebaseTopicsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FirebaseTopicsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FirebaseTopicsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FirebaseTopicsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> topicName = const Value.absent(),
                Value<bool> isSubscribed = const Value.absent(),
                Value<DateTime> subscribedAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
              }) => FirebaseTopicsCompanion(
                id: id,
                topicName: topicName,
                isSubscribed: isSubscribed,
                subscribedAt: subscribedAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String topicName,
                Value<bool> isSubscribed = const Value.absent(),
                Value<DateTime> subscribedAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
              }) => FirebaseTopicsCompanion.insert(
                id: id,
                topicName: topicName,
                isSubscribed: isSubscribed,
                subscribedAt: subscribedAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FirebaseTopicsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FirebaseTopicsTable,
      FirebaseTopicRow,
      $$FirebaseTopicsTableFilterComposer,
      $$FirebaseTopicsTableOrderingComposer,
      $$FirebaseTopicsTableAnnotationComposer,
      $$FirebaseTopicsTableCreateCompanionBuilder,
      $$FirebaseTopicsTableUpdateCompanionBuilder,
      (
        FirebaseTopicRow,
        BaseReferences<_$AppDatabase, $FirebaseTopicsTable, FirebaseTopicRow>,
      ),
      FirebaseTopicRow,
      PrefetchHooks Function()
    >;
typedef $$NotificationsTableTableCreateCompanionBuilder =
    NotificationsTableCompanion Function({
      Value<int> id,
      required String title,
      required String body,
      required String deviceToken,
      required String deviceType,
      required String alertType,
      required String value,
      Value<String?> threshold,
      required DateTime timestamp,
      Value<bool> read,
    });
typedef $$NotificationsTableTableUpdateCompanionBuilder =
    NotificationsTableCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> body,
      Value<String> deviceToken,
      Value<String> deviceType,
      Value<String> alertType,
      Value<String> value,
      Value<String?> threshold,
      Value<DateTime> timestamp,
      Value<bool> read,
    });

class $$NotificationsTableTableFilterComposer
    extends Composer<_$AppDatabase, $NotificationsTableTable> {
  $$NotificationsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceToken => $composableBuilder(
    column: $table.deviceToken,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceType => $composableBuilder(
    column: $table.deviceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alertType => $composableBuilder(
    column: $table.alertType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get threshold => $composableBuilder(
    column: $table.threshold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get read => $composableBuilder(
    column: $table.read,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NotificationsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $NotificationsTableTable> {
  $$NotificationsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceToken => $composableBuilder(
    column: $table.deviceToken,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceType => $composableBuilder(
    column: $table.deviceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alertType => $composableBuilder(
    column: $table.alertType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get threshold => $composableBuilder(
    column: $table.threshold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get read => $composableBuilder(
    column: $table.read,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NotificationsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $NotificationsTableTable> {
  $$NotificationsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get deviceToken => $composableBuilder(
    column: $table.deviceToken,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deviceType => $composableBuilder(
    column: $table.deviceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get alertType =>
      $composableBuilder(column: $table.alertType, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get threshold =>
      $composableBuilder(column: $table.threshold, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<bool> get read =>
      $composableBuilder(column: $table.read, builder: (column) => column);
}

class $$NotificationsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NotificationsTableTable,
          NotificationRow,
          $$NotificationsTableTableFilterComposer,
          $$NotificationsTableTableOrderingComposer,
          $$NotificationsTableTableAnnotationComposer,
          $$NotificationsTableTableCreateCompanionBuilder,
          $$NotificationsTableTableUpdateCompanionBuilder,
          (
            NotificationRow,
            BaseReferences<
              _$AppDatabase,
              $NotificationsTableTable,
              NotificationRow
            >,
          ),
          NotificationRow,
          PrefetchHooks Function()
        > {
  $$NotificationsTableTableTableManager(
    _$AppDatabase db,
    $NotificationsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotificationsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NotificationsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NotificationsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String> deviceToken = const Value.absent(),
                Value<String> deviceType = const Value.absent(),
                Value<String> alertType = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<String?> threshold = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<bool> read = const Value.absent(),
              }) => NotificationsTableCompanion(
                id: id,
                title: title,
                body: body,
                deviceToken: deviceToken,
                deviceType: deviceType,
                alertType: alertType,
                value: value,
                threshold: threshold,
                timestamp: timestamp,
                read: read,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String body,
                required String deviceToken,
                required String deviceType,
                required String alertType,
                required String value,
                Value<String?> threshold = const Value.absent(),
                required DateTime timestamp,
                Value<bool> read = const Value.absent(),
              }) => NotificationsTableCompanion.insert(
                id: id,
                title: title,
                body: body,
                deviceToken: deviceToken,
                deviceType: deviceType,
                alertType: alertType,
                value: value,
                threshold: threshold,
                timestamp: timestamp,
                read: read,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NotificationsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NotificationsTableTable,
      NotificationRow,
      $$NotificationsTableTableFilterComposer,
      $$NotificationsTableTableOrderingComposer,
      $$NotificationsTableTableAnnotationComposer,
      $$NotificationsTableTableCreateCompanionBuilder,
      $$NotificationsTableTableUpdateCompanionBuilder,
      (
        NotificationRow,
        BaseReferences<
          _$AppDatabase,
          $NotificationsTableTable,
          NotificationRow
        >,
      ),
      NotificationRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FirebaseTopicsTableTableManager get firebaseTopics =>
      $$FirebaseTopicsTableTableManager(_db, _db.firebaseTopics);
  $$NotificationsTableTableTableManager get notificationsTable =>
      $$NotificationsTableTableTableManager(_db, _db.notificationsTable);
}
