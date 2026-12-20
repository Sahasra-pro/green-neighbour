/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class SustainabilityReward
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SustainabilityReward._({
    this.id,
    required this.authUserId,
    required this.code,
    required this.title,
    required this.description,
    required this.pointsRequired,
    DateTime? earnedAt,
  }) : earnedAt = earnedAt ?? DateTime.now();

  factory SustainabilityReward({
    int? id,
    required _is.UuidValue authUserId,
    required String code,
    required String title,
    required String description,
    required int pointsRequired,
    DateTime? earnedAt,
  }) = _SustainabilityRewardImpl;

  factory SustainabilityReward.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SustainabilityReward(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      pointsRequired: jsonSerialization['pointsRequired'] as int,
      earnedAt: jsonSerialization['earnedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['earnedAt']),
    );
  }

  static final t = SustainabilityRewardTable();

  static const db = SustainabilityRewardRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  String code;

  String title;

  String description;

  int pointsRequired;

  DateTime earnedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SustainabilityReward]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SustainabilityReward copyWith({
    int? id,
    _is.UuidValue? authUserId,
    String? code,
    String? title,
    String? description,
    int? pointsRequired,
    DateTime? earnedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SustainabilityReward',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'code': code,
      'title': title,
      'description': description,
      'pointsRequired': pointsRequired,
      'earnedAt': earnedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SustainabilityReward',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'code': code,
      'title': title,
      'description': description,
      'pointsRequired': pointsRequired,
      'earnedAt': earnedAt.toJson(),
    };
  }

  static SustainabilityRewardInclude include() {
    return SustainabilityRewardInclude._();
  }

  static SustainabilityRewardIncludeList includeList({
    _is.WhereExpressionBuilder<SustainabilityRewardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SustainabilityRewardTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityRewardTable>? orderByList,
    SustainabilityRewardInclude? include,
  }) {
    return SustainabilityRewardIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SustainabilityReward.t),
      orderByList: orderByList?.call(SustainabilityReward.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SustainabilityRewardImpl extends SustainabilityReward {
  _SustainabilityRewardImpl({
    int? id,
    required _is.UuidValue authUserId,
    required String code,
    required String title,
    required String description,
    required int pointsRequired,
    DateTime? earnedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         code: code,
         title: title,
         description: description,
         pointsRequired: pointsRequired,
         earnedAt: earnedAt,
       );

  /// Returns a shallow copy of this [SustainabilityReward]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SustainabilityReward copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    String? code,
    String? title,
    String? description,
    int? pointsRequired,
    DateTime? earnedAt,
  }) {
    return SustainabilityReward(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      code: code ?? this.code,
      title: title ?? this.title,
      description: description ?? this.description,
      pointsRequired: pointsRequired ?? this.pointsRequired,
      earnedAt: earnedAt ?? this.earnedAt,
    );
  }
}

class SustainabilityRewardUpdateTable
    extends _is.UpdateTable<SustainabilityRewardTable> {
  SustainabilityRewardUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<int, int> pointsRequired(int value) => _is.ColumnValue(
    table.pointsRequired,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> earnedAt(DateTime value) =>
      _is.ColumnValue(
        table.earnedAt,
        value,
      );
}

class SustainabilityRewardTable extends _is.Table<int?> {
  SustainabilityRewardTable({super.tableRelation})
    : super(tableName: 'sustainability_reward') {
    updateTable = SustainabilityRewardUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    code = _is.ColumnString(
      'code',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    pointsRequired = _is.ColumnInt(
      'pointsRequired',
      this,
    );
    earnedAt = _is.ColumnDateTime(
      'earnedAt',
      this,
      hasDefault: true,
    );
  }

  late final SustainabilityRewardUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  late final _is.ColumnString code;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnInt pointsRequired;

  late final _is.ColumnDateTime earnedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    code,
    title,
    description,
    pointsRequired,
    earnedAt,
  ];
}

class SustainabilityRewardInclude extends _is.IncludeObject {
  SustainabilityRewardInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SustainabilityReward.t;
}

class SustainabilityRewardIncludeList extends _is.IncludeList {
  SustainabilityRewardIncludeList._({
    _is.WhereExpressionBuilder<SustainabilityRewardTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SustainabilityReward.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SustainabilityReward.t;
}

class SustainabilityRewardRepository {
  const SustainabilityRewardRepository._();

  /// Returns a list of [SustainabilityReward]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<SustainabilityReward>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SustainabilityRewardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SustainabilityRewardTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityRewardTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SustainabilityReward>(
      where: where?.call(SustainabilityReward.t),
      orderBy: orderBy?.call(SustainabilityReward.t),
      orderByList: orderByList?.call(SustainabilityReward.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SustainabilityReward]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `SustainabilityReward.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<SustainabilityReward>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SustainabilityRewardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SustainabilityRewardTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityRewardTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SustainabilityReward>(
      where: where?.call(SustainabilityReward.t),
      orderBy: orderBy?.call(SustainabilityReward.t),
      orderByList: orderByList?.call(SustainabilityReward.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SustainabilityReward] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<SustainabilityReward?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SustainabilityRewardTable>? where,
    int? offset,
    _is.OrderByBuilder<SustainabilityRewardTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityRewardTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SustainabilityReward>(
      where: where?.call(SustainabilityReward.t),
      orderBy: orderBy?.call(SustainabilityReward.t),
      orderByList: orderByList?.call(SustainabilityReward.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SustainabilityReward] by its [id] or null if no such row exists.
  Future<SustainabilityReward?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SustainabilityReward>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SustainabilityReward]s in the list and returns the inserted rows.
  ///
  /// The returned [SustainabilityReward]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SustainabilityReward>> insert(
    _is.DatabaseSession session,
    List<SustainabilityReward> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SustainabilityReward>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SustainabilityReward] and returns the inserted row.
  ///
  /// The returned [SustainabilityReward] will have its `id` field set.
  Future<SustainabilityReward> insertRow(
    _is.DatabaseSession session,
    SustainabilityReward row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SustainabilityReward>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SustainabilityReward]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [SustainabilityReward]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SustainabilityReward>> upsert(
    _is.DatabaseSession session,
    List<SustainabilityReward> rows, {
    required _is.ColumnSelections<SustainabilityRewardTable> conflictColumns,
    _is.ColumnSelections<SustainabilityRewardTable>? updateColumns,
    _is.WhereExpressionBuilder<SustainabilityRewardTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SustainabilityReward>(
      rows,
      conflictColumns: conflictColumns(SustainabilityReward.t),
      updateColumns: updateColumns?.call(SustainabilityReward.t),
      updateWhere: updateWhere?.call(SustainabilityReward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SustainabilityReward] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [SustainabilityReward] will have its `id` field set.
  Future<SustainabilityReward?> upsertRow(
    _is.DatabaseSession session,
    SustainabilityReward row, {
    required _is.ColumnSelections<SustainabilityRewardTable> conflictColumns,
    _is.ColumnSelections<SustainabilityRewardTable>? updateColumns,
    _is.WhereExpressionBuilder<SustainabilityRewardTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SustainabilityReward>(
      row,
      conflictColumns: conflictColumns(SustainabilityReward.t),
      updateColumns: updateColumns?.call(SustainabilityReward.t),
      updateWhere: updateWhere?.call(SustainabilityReward.t),
      transaction: transaction,
    );
  }

  /// Updates all [SustainabilityReward]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SustainabilityReward>> update(
    _is.DatabaseSession session,
    List<SustainabilityReward> rows, {
    _is.ColumnSelections<SustainabilityRewardTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SustainabilityReward>(
      rows,
      columns: columns?.call(SustainabilityReward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SustainabilityReward]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SustainabilityReward> updateRow(
    _is.DatabaseSession session,
    SustainabilityReward row, {
    _is.ColumnSelections<SustainabilityRewardTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SustainabilityReward>(
      row,
      columns: columns?.call(SustainabilityReward.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SustainabilityReward] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SustainabilityReward?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SustainabilityRewardUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SustainabilityReward>(
      id,
      columnValues: columnValues(SustainabilityReward.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SustainabilityReward]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SustainabilityReward>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SustainabilityRewardUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<SustainabilityRewardTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SustainabilityRewardTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityRewardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SustainabilityReward>(
      columnValues: columnValues(SustainabilityReward.t.updateTable),
      where: where(SustainabilityReward.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SustainabilityReward.t),
      orderByList: orderByList?.call(SustainabilityReward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SustainabilityReward]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SustainabilityReward>> delete(
    _is.DatabaseSession session,
    List<SustainabilityReward> rows, {
    _is.OrderByBuilder<SustainabilityRewardTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityRewardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SustainabilityReward>(
      rows,
      orderBy: orderBy?.call(SustainabilityReward.t),
      orderByList: orderByList?.call(SustainabilityReward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SustainabilityReward].
  Future<SustainabilityReward> deleteRow(
    _is.DatabaseSession session,
    SustainabilityReward row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SustainabilityReward>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SustainabilityReward>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SustainabilityRewardTable> where,
    _is.OrderByBuilder<SustainabilityRewardTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityRewardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SustainabilityReward>(
      where: where(SustainabilityReward.t),
      orderBy: orderBy?.call(SustainabilityReward.t),
      orderByList: orderByList?.call(SustainabilityReward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SustainabilityRewardTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SustainabilityReward>(
      where: where?.call(SustainabilityReward.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SustainabilityReward] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SustainabilityRewardTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SustainabilityReward>(
      where: where(SustainabilityReward.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
