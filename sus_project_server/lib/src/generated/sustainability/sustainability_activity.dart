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

abstract class SustainabilityActivity
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SustainabilityActivity._({
    this.id,
    required this.authUserId,
    required this.title,
    required this.category,
    this.description,
    this.photoPath,
    required this.pointsAwarded,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory SustainabilityActivity({
    int? id,
    required _is.UuidValue authUserId,
    required String title,
    required String category,
    String? description,
    String? photoPath,
    required int pointsAwarded,
    DateTime? createdAt,
  }) = _SustainabilityActivityImpl;

  factory SustainabilityActivity.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SustainabilityActivity(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      title: jsonSerialization['title'] as String,
      category: jsonSerialization['category'] as String,
      description: jsonSerialization['description'] as String?,
      photoPath: jsonSerialization['photoPath'] as String?,
      pointsAwarded: jsonSerialization['pointsAwarded'] as int,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = SustainabilityActivityTable();

  static const db = SustainabilityActivityRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  String title;

  String category;

  String? description;

  String? photoPath;

  int pointsAwarded;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SustainabilityActivity]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SustainabilityActivity copyWith({
    int? id,
    _is.UuidValue? authUserId,
    String? title,
    String? category,
    String? description,
    String? photoPath,
    int? pointsAwarded,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SustainabilityActivity',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'title': title,
      'category': category,
      if (description != null) 'description': description,
      if (photoPath != null) 'photoPath': photoPath,
      'pointsAwarded': pointsAwarded,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SustainabilityActivity',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'title': title,
      'category': category,
      if (description != null) 'description': description,
      if (photoPath != null) 'photoPath': photoPath,
      'pointsAwarded': pointsAwarded,
      'createdAt': createdAt.toJson(),
    };
  }

  static SustainabilityActivityInclude include() {
    return SustainabilityActivityInclude._();
  }

  static SustainabilityActivityIncludeList includeList({
    _is.WhereExpressionBuilder<SustainabilityActivityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SustainabilityActivityTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityActivityTable>? orderByList,
    SustainabilityActivityInclude? include,
  }) {
    return SustainabilityActivityIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SustainabilityActivity.t),
      orderByList: orderByList?.call(SustainabilityActivity.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SustainabilityActivityImpl extends SustainabilityActivity {
  _SustainabilityActivityImpl({
    int? id,
    required _is.UuidValue authUserId,
    required String title,
    required String category,
    String? description,
    String? photoPath,
    required int pointsAwarded,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         category: category,
         description: description,
         photoPath: photoPath,
         pointsAwarded: pointsAwarded,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SustainabilityActivity]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SustainabilityActivity copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    String? title,
    String? category,
    Object? description = _Undefined,
    Object? photoPath = _Undefined,
    int? pointsAwarded,
    DateTime? createdAt,
  }) {
    return SustainabilityActivity(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      category: category ?? this.category,
      description: description is String? ? description : this.description,
      photoPath: photoPath is String? ? photoPath : this.photoPath,
      pointsAwarded: pointsAwarded ?? this.pointsAwarded,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class SustainabilityActivityUpdateTable
    extends _is.UpdateTable<SustainabilityActivityTable> {
  SustainabilityActivityUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> description(String? value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> photoPath(String? value) => _is.ColumnValue(
    table.photoPath,
    value,
  );

  _is.ColumnValue<int, int> pointsAwarded(int value) => _is.ColumnValue(
    table.pointsAwarded,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class SustainabilityActivityTable extends _is.Table<int?> {
  SustainabilityActivityTable({super.tableRelation})
    : super(tableName: 'sustainability_activity') {
    updateTable = SustainabilityActivityUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    photoPath = _is.ColumnString(
      'photoPath',
      this,
    );
    pointsAwarded = _is.ColumnInt(
      'pointsAwarded',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final SustainabilityActivityUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  late final _is.ColumnString title;

  late final _is.ColumnString category;

  late final _is.ColumnString description;

  late final _is.ColumnString photoPath;

  late final _is.ColumnInt pointsAwarded;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    title,
    category,
    description,
    photoPath,
    pointsAwarded,
    createdAt,
  ];
}

class SustainabilityActivityInclude extends _is.IncludeObject {
  SustainabilityActivityInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SustainabilityActivity.t;
}

class SustainabilityActivityIncludeList extends _is.IncludeList {
  SustainabilityActivityIncludeList._({
    _is.WhereExpressionBuilder<SustainabilityActivityTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SustainabilityActivity.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SustainabilityActivity.t;
}

class SustainabilityActivityRepository {
  const SustainabilityActivityRepository._();

  /// Returns a list of [SustainabilityActivity]s matching the given query parameters.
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
  Future<List<SustainabilityActivity>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SustainabilityActivityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SustainabilityActivityTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityActivityTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SustainabilityActivity>(
      where: where?.call(SustainabilityActivity.t),
      orderBy: orderBy?.call(SustainabilityActivity.t),
      orderByList: orderByList?.call(SustainabilityActivity.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SustainabilityActivity]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SustainabilityActivity.t`.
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
  _ida.Stream<List<SustainabilityActivity>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SustainabilityActivityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SustainabilityActivityTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityActivityTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SustainabilityActivity>(
      where: where?.call(SustainabilityActivity.t),
      orderBy: orderBy?.call(SustainabilityActivity.t),
      orderByList: orderByList?.call(SustainabilityActivity.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SustainabilityActivity] matching the given query parameters.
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
  Future<SustainabilityActivity?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SustainabilityActivityTable>? where,
    int? offset,
    _is.OrderByBuilder<SustainabilityActivityTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityActivityTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SustainabilityActivity>(
      where: where?.call(SustainabilityActivity.t),
      orderBy: orderBy?.call(SustainabilityActivity.t),
      orderByList: orderByList?.call(SustainabilityActivity.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SustainabilityActivity] by its [id] or null if no such row exists.
  Future<SustainabilityActivity?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SustainabilityActivity>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SustainabilityActivity]s in the list and returns the inserted rows.
  ///
  /// The returned [SustainabilityActivity]s will have their `id` fields set.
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
  Future<List<SustainabilityActivity>> insert(
    _is.DatabaseSession session,
    List<SustainabilityActivity> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SustainabilityActivity>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SustainabilityActivity] and returns the inserted row.
  ///
  /// The returned [SustainabilityActivity] will have its `id` field set.
  Future<SustainabilityActivity> insertRow(
    _is.DatabaseSession session,
    SustainabilityActivity row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SustainabilityActivity>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SustainabilityActivity]s in the list and returns the resulting rows.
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
  /// The returned [SustainabilityActivity]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SustainabilityActivity>> upsert(
    _is.DatabaseSession session,
    List<SustainabilityActivity> rows, {
    required _is.ColumnSelections<SustainabilityActivityTable> conflictColumns,
    _is.ColumnSelections<SustainabilityActivityTable>? updateColumns,
    _is.WhereExpressionBuilder<SustainabilityActivityTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SustainabilityActivity>(
      rows,
      conflictColumns: conflictColumns(SustainabilityActivity.t),
      updateColumns: updateColumns?.call(SustainabilityActivity.t),
      updateWhere: updateWhere?.call(SustainabilityActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SustainabilityActivity] and returns the resulting row.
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
  /// The returned [SustainabilityActivity] will have its `id` field set.
  Future<SustainabilityActivity?> upsertRow(
    _is.DatabaseSession session,
    SustainabilityActivity row, {
    required _is.ColumnSelections<SustainabilityActivityTable> conflictColumns,
    _is.ColumnSelections<SustainabilityActivityTable>? updateColumns,
    _is.WhereExpressionBuilder<SustainabilityActivityTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SustainabilityActivity>(
      row,
      conflictColumns: conflictColumns(SustainabilityActivity.t),
      updateColumns: updateColumns?.call(SustainabilityActivity.t),
      updateWhere: updateWhere?.call(SustainabilityActivity.t),
      transaction: transaction,
    );
  }

  /// Updates all [SustainabilityActivity]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SustainabilityActivity>> update(
    _is.DatabaseSession session,
    List<SustainabilityActivity> rows, {
    _is.ColumnSelections<SustainabilityActivityTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SustainabilityActivity>(
      rows,
      columns: columns?.call(SustainabilityActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SustainabilityActivity]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SustainabilityActivity> updateRow(
    _is.DatabaseSession session,
    SustainabilityActivity row, {
    _is.ColumnSelections<SustainabilityActivityTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SustainabilityActivity>(
      row,
      columns: columns?.call(SustainabilityActivity.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SustainabilityActivity] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SustainabilityActivity?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SustainabilityActivityUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SustainabilityActivity>(
      id,
      columnValues: columnValues(SustainabilityActivity.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SustainabilityActivity]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SustainabilityActivity>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SustainabilityActivityUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<SustainabilityActivityTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SustainabilityActivityTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityActivityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SustainabilityActivity>(
      columnValues: columnValues(SustainabilityActivity.t.updateTable),
      where: where(SustainabilityActivity.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SustainabilityActivity.t),
      orderByList: orderByList?.call(SustainabilityActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SustainabilityActivity]s in the list and returns the deleted rows.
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
  Future<List<SustainabilityActivity>> delete(
    _is.DatabaseSession session,
    List<SustainabilityActivity> rows, {
    _is.OrderByBuilder<SustainabilityActivityTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityActivityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SustainabilityActivity>(
      rows,
      orderBy: orderBy?.call(SustainabilityActivity.t),
      orderByList: orderByList?.call(SustainabilityActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SustainabilityActivity].
  Future<SustainabilityActivity> deleteRow(
    _is.DatabaseSession session,
    SustainabilityActivity row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SustainabilityActivity>(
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
  Future<List<SustainabilityActivity>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SustainabilityActivityTable> where,
    _is.OrderByBuilder<SustainabilityActivityTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityActivityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SustainabilityActivity>(
      where: where(SustainabilityActivity.t),
      orderBy: orderBy?.call(SustainabilityActivity.t),
      orderByList: orderByList?.call(SustainabilityActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SustainabilityActivityTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SustainabilityActivity>(
      where: where?.call(SustainabilityActivity.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SustainabilityActivity] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SustainabilityActivityTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SustainabilityActivity>(
      where: where(SustainabilityActivity.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
