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

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FirebaseTopicsTable firebaseTopics = $FirebaseTopicsTable(this);
  late final FirebaseTopicsDao firebaseTopicsDao = FirebaseTopicsDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [firebaseTopics];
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

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FirebaseTopicsTableTableManager get firebaseTopics =>
      $$FirebaseTopicsTableTableManager(_db, _db.firebaseTopics);
}
