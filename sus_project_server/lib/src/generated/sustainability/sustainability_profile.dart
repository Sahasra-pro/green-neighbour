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

abstract class SustainabilityProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SustainabilityProfile._({
    this.id,
    required this.authUserId,
    required this.fullName,
    required this.email,
    this.phone,
    int? points,
    int? activityCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : points = points ?? 0,
       activityCount = activityCount ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory SustainabilityProfile({
    int? id,
    required _is.UuidValue authUserId,
    required String fullName,
    required String email,
    String? phone,
    int? points,
    int? activityCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _SustainabilityProfileImpl;

  factory SustainabilityProfile.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SustainabilityProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String?,
      points: jsonSerialization['points'] as int?,
      activityCount: jsonSerialization['activityCount'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = SustainabilityProfileTable();

  static const db = SustainabilityProfileRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  String fullName;

  String email;

  String? phone;

  int points;

  int activityCount;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SustainabilityProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SustainabilityProfile copyWith({
    int? id,
    _is.UuidValue? authUserId,
    String? fullName,
    String? email,
    String? phone,
    int? points,
    int? activityCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SustainabilityProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'fullName': fullName,
      'email': email,
      if (phone != null) 'phone': phone,
      'points': points,
      'activityCount': activityCount,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SustainabilityProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'fullName': fullName,
      'email': email,
      if (phone != null) 'phone': phone,
      'points': points,
      'activityCount': activityCount,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static SustainabilityProfileInclude include() {
    return SustainabilityProfileInclude._();
  }

  static SustainabilityProfileIncludeList includeList({
    _is.WhereExpressionBuilder<SustainabilityProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SustainabilityProfileTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityProfileTable>? orderByList,
    SustainabilityProfileInclude? include,
  }) {
    return SustainabilityProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SustainabilityProfile.t),
      orderByList: orderByList?.call(SustainabilityProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SustainabilityProfileImpl extends SustainabilityProfile {
  _SustainabilityProfileImpl({
    int? id,
    required _is.UuidValue authUserId,
    required String fullName,
    required String email,
    String? phone,
    int? points,
    int? activityCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         fullName: fullName,
         email: email,
         phone: phone,
         points: points,
         activityCount: activityCount,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [SustainabilityProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SustainabilityProfile copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    String? fullName,
    String? email,
    Object? phone = _Undefined,
    int? points,
    int? activityCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SustainabilityProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone is String? ? phone : this.phone,
      points: points ?? this.points,
      activityCount: activityCount ?? this.activityCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class SustainabilityProfileUpdateTable
    extends _is.UpdateTable<SustainabilityProfileTable> {
  SustainabilityProfileUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> fullName(String value) => _is.ColumnValue(
    table.fullName,
    value,
  );

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> phone(String? value) => _is.ColumnValue(
    table.phone,
    value,
  );

  _is.ColumnValue<int, int> points(int value) => _is.ColumnValue(
    table.points,
    value,
  );

  _is.ColumnValue<int, int> activityCount(int value) => _is.ColumnValue(
    table.activityCount,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class SustainabilityProfileTable extends _is.Table<int?> {
  SustainabilityProfileTable({super.tableRelation})
    : super(tableName: 'sustainability_profile') {
    updateTable = SustainabilityProfileUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    fullName = _is.ColumnString(
      'fullName',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    phone = _is.ColumnString(
      'phone',
      this,
    );
    points = _is.ColumnInt(
      'points',
      this,
      hasDefault: true,
    );
    activityCount = _is.ColumnInt(
      'activityCount',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final SustainabilityProfileUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  late final _is.ColumnString fullName;

  late final _is.ColumnString email;

  late final _is.ColumnString phone;

  late final _is.ColumnInt points;

  late final _is.ColumnInt activityCount;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    fullName,
    email,
    phone,
    points,
    activityCount,
    createdAt,
    updatedAt,
  ];
}

class SustainabilityProfileInclude extends _is.IncludeObject {
  SustainabilityProfileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SustainabilityProfile.t;
}

class SustainabilityProfileIncludeList extends _is.IncludeList {
  SustainabilityProfileIncludeList._({
    _is.WhereExpressionBuilder<SustainabilityProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SustainabilityProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SustainabilityProfile.t;
}

class SustainabilityProfileRepository {
  const SustainabilityProfileRepository._();

  /// Returns a list of [SustainabilityProfile]s matching the given query parameters.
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
  Future<List<SustainabilityProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SustainabilityProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SustainabilityProfileTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SustainabilityProfile>(
      where: where?.call(SustainabilityProfile.t),
      orderBy: orderBy?.call(SustainabilityProfile.t),
      orderByList: orderByList?.call(SustainabilityProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SustainabilityProfile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SustainabilityProfile.t`.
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
  _ida.Stream<List<SustainabilityProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SustainabilityProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SustainabilityProfileTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityProfileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SustainabilityProfile>(
      where: where?.call(SustainabilityProfile.t),
      orderBy: orderBy?.call(SustainabilityProfile.t),
      orderByList: orderByList?.call(SustainabilityProfile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SustainabilityProfile] matching the given query parameters.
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
  Future<SustainabilityProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SustainabilityProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<SustainabilityProfileTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SustainabilityProfile>(
      where: where?.call(SustainabilityProfile.t),
      orderBy: orderBy?.call(SustainabilityProfile.t),
      orderByList: orderByList?.call(SustainabilityProfile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SustainabilityProfile] by its [id] or null if no such row exists.
  Future<SustainabilityProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SustainabilityProfile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SustainabilityProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [SustainabilityProfile]s will have their `id` fields set.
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
  Future<List<SustainabilityProfile>> insert(
    _is.DatabaseSession session,
    List<SustainabilityProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SustainabilityProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SustainabilityProfile] and returns the inserted row.
  ///
  /// The returned [SustainabilityProfile] will have its `id` field set.
  Future<SustainabilityProfile> insertRow(
    _is.DatabaseSession session,
    SustainabilityProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SustainabilityProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SustainabilityProfile]s in the list and returns the resulting rows.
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
  /// The returned [SustainabilityProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SustainabilityProfile>> upsert(
    _is.DatabaseSession session,
    List<SustainabilityProfile> rows, {
    required _is.ColumnSelections<SustainabilityProfileTable> conflictColumns,
    _is.ColumnSelections<SustainabilityProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<SustainabilityProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SustainabilityProfile>(
      rows,
      conflictColumns: conflictColumns(SustainabilityProfile.t),
      updateColumns: updateColumns?.call(SustainabilityProfile.t),
      updateWhere: updateWhere?.call(SustainabilityProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SustainabilityProfile] and returns the resulting row.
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
  /// The returned [SustainabilityProfile] will have its `id` field set.
  Future<SustainabilityProfile?> upsertRow(
    _is.DatabaseSession session,
    SustainabilityProfile row, {
    required _is.ColumnSelections<SustainabilityProfileTable> conflictColumns,
    _is.ColumnSelections<SustainabilityProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<SustainabilityProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SustainabilityProfile>(
      row,
      conflictColumns: conflictColumns(SustainabilityProfile.t),
      updateColumns: updateColumns?.call(SustainabilityProfile.t),
      updateWhere: updateWhere?.call(SustainabilityProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [SustainabilityProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SustainabilityProfile>> update(
    _is.DatabaseSession session,
    List<SustainabilityProfile> rows, {
    _is.ColumnSelections<SustainabilityProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SustainabilityProfile>(
      rows,
      columns: columns?.call(SustainabilityProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SustainabilityProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SustainabilityProfile> updateRow(
    _is.DatabaseSession session,
    SustainabilityProfile row, {
    _is.ColumnSelections<SustainabilityProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SustainabilityProfile>(
      row,
      columns: columns?.call(SustainabilityProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SustainabilityProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SustainabilityProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SustainabilityProfileUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SustainabilityProfile>(
      id,
      columnValues: columnValues(SustainabilityProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SustainabilityProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SustainabilityProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SustainabilityProfileUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<SustainabilityProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SustainabilityProfileTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SustainabilityProfile>(
      columnValues: columnValues(SustainabilityProfile.t.updateTable),
      where: where(SustainabilityProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SustainabilityProfile.t),
      orderByList: orderByList?.call(SustainabilityProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SustainabilityProfile]s in the list and returns the deleted rows.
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
  Future<List<SustainabilityProfile>> delete(
    _is.DatabaseSession session,
    List<SustainabilityProfile> rows, {
    _is.OrderByBuilder<SustainabilityProfileTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SustainabilityProfile>(
      rows,
      orderBy: orderBy?.call(SustainabilityProfile.t),
      orderByList: orderByList?.call(SustainabilityProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SustainabilityProfile].
  Future<SustainabilityProfile> deleteRow(
    _is.DatabaseSession session,
    SustainabilityProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SustainabilityProfile>(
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
  Future<List<SustainabilityProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SustainabilityProfileTable> where,
    _is.OrderByBuilder<SustainabilityProfileTable>? orderBy,
    _is.OrderByListBuilder<SustainabilityProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SustainabilityProfile>(
      where: where(SustainabilityProfile.t),
      orderBy: orderBy?.call(SustainabilityProfile.t),
      orderByList: orderByList?.call(SustainabilityProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SustainabilityProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SustainabilityProfile>(
      where: where?.call(SustainabilityProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SustainabilityProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SustainabilityProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SustainabilityProfile>(
      where: where(SustainabilityProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
