/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'sustainability/activity_photo_upload.dart' as _i7nvnmgd;
import 'sustainability/sustainability_activity.dart' as _i45s6360;
import 'sustainability/sustainability_activity_view.dart' as _irw1kcj2;
import 'sustainability/sustainability_dashboard.dart' as _i1dzloj2;
import 'sustainability/sustainability_profile.dart' as _itoew9bv;
import 'sustainability/sustainability_profile_view.dart' as _iqewga3b;
import 'sustainability/sustainability_reward.dart' as _ibaw2oqh;
import 'sustainability/sustainability_reward_view.dart' as _ioomsjjp;
export 'greetings/greeting.dart';
export 'sustainability/activity_photo_upload.dart';
export 'sustainability/sustainability_activity.dart';
export 'sustainability/sustainability_activity_view.dart';
export 'sustainability/sustainability_dashboard.dart';
export 'sustainability/sustainability_profile.dart';
export 'sustainability/sustainability_profile_view.dart';
export 'sustainability/sustainability_reward.dart';
export 'sustainability/sustainability_reward_view.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_i7nvnmgd.ActivityPhotoUpload>,
          _is.getType<_i45s6360.SustainabilityActivity>,
          _is.getType<_irw1kcj2.SustainabilityActivityView>,
          _is.getType<_i1dzloj2.SustainabilityDashboard>,
          _is.getType<_itoew9bv.SustainabilityProfile>,
          _is.getType<_iqewga3b.SustainabilityProfileView>,
          _is.getType<_ibaw2oqh.SustainabilityReward>,
          _is.getType<_ioomsjjp.SustainabilityRewardView>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_i7nvnmgd.ActivityPhotoUpload?>,
          _is.getType<_i45s6360.SustainabilityActivity?>,
          _is.getType<_irw1kcj2.SustainabilityActivityView?>,
          _is.getType<_i1dzloj2.SustainabilityDashboard?>,
          _is.getType<_itoew9bv.SustainabilityProfile?>,
          _is.getType<_iqewga3b.SustainabilityProfileView?>,
          _is.getType<_ibaw2oqh.SustainabilityReward?>,
          _is.getType<_ioomsjjp.SustainabilityRewardView?>,
          _is.getType<List<_irw1kcj2.SustainabilityActivityView>>,
          _is.getType<List<_ioomsjjp.SustainabilityRewardView>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'ActivityPhotoUpload',
          'SustainabilityActivity',
          'SustainabilityActivityView',
          'SustainabilityDashboard',
          'SustainabilityProfile',
          'SustainabilityProfileView',
          'SustainabilityReward',
          'SustainabilityRewardView',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'sustainability_activity',
      dartName: 'SustainabilityActivity',
      schema: 'public',
      module: 'sus_project',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'photoPath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'pointsAwarded',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'sustainability_activity_auth_user_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'sustainability_profile',
      dartName: 'SustainabilityProfile',
      schema: 'public',
      module: 'sus_project',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'fullName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'phone',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'points',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'activityCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'sustainability_profile_auth_user_id_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'sustainability_reward',
      dartName: 'SustainabilityReward',
      schema: 'public',
      module: 'sus_project',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pointsRequired',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'earnedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'sustainability_reward_user_code_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _i7nvnmgd.ActivityPhotoUpload) {
      return _i7nvnmgd.ActivityPhotoUpload.fromJson(data) as T;
    }
    if (t == _i45s6360.SustainabilityActivity) {
      return _i45s6360.SustainabilityActivity.fromJson(data) as T;
    }
    if (t == _irw1kcj2.SustainabilityActivityView) {
      return _irw1kcj2.SustainabilityActivityView.fromJson(data) as T;
    }
    if (t == _i1dzloj2.SustainabilityDashboard) {
      return _i1dzloj2.SustainabilityDashboard.fromJson(data) as T;
    }
    if (t == _itoew9bv.SustainabilityProfile) {
      return _itoew9bv.SustainabilityProfile.fromJson(data) as T;
    }
    if (t == _iqewga3b.SustainabilityProfileView) {
      return _iqewga3b.SustainabilityProfileView.fromJson(data) as T;
    }
    if (t == _ibaw2oqh.SustainabilityReward) {
      return _ibaw2oqh.SustainabilityReward.fromJson(data) as T;
    }
    if (t == _ioomsjjp.SustainabilityRewardView) {
      return _ioomsjjp.SustainabilityRewardView.fromJson(data) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7nvnmgd.ActivityPhotoUpload?>()) {
      return (data != null
              ? _i7nvnmgd.ActivityPhotoUpload.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i45s6360.SustainabilityActivity?>()) {
      return (data != null
              ? _i45s6360.SustainabilityActivity.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_irw1kcj2.SustainabilityActivityView?>()) {
      return (data != null
              ? _irw1kcj2.SustainabilityActivityView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i1dzloj2.SustainabilityDashboard?>()) {
      return (data != null
              ? _i1dzloj2.SustainabilityDashboard.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_itoew9bv.SustainabilityProfile?>()) {
      return (data != null
              ? _itoew9bv.SustainabilityProfile.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iqewga3b.SustainabilityProfileView?>()) {
      return (data != null
              ? _iqewga3b.SustainabilityProfileView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ibaw2oqh.SustainabilityReward?>()) {
      return (data != null
              ? _ibaw2oqh.SustainabilityReward.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ioomsjjp.SustainabilityRewardView?>()) {
      return (data != null
              ? _ioomsjjp.SustainabilityRewardView.fromJson(data)
              : null)
          as T;
    }
    if (t == List<_irw1kcj2.SustainabilityActivityView>) {
      return (data as List)
              .map((e) => deserialize<_irw1kcj2.SustainabilityActivityView>(e))
              .toList()
          as T;
    }
    if (t == List<_ioomsjjp.SustainabilityRewardView>) {
      return (data as List)
              .map((e) => deserialize<_ioomsjjp.SustainabilityRewardView>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _i7nvnmgd.ActivityPhotoUpload => 'ActivityPhotoUpload',
      _i45s6360.SustainabilityActivity => 'SustainabilityActivity',
      _irw1kcj2.SustainabilityActivityView => 'SustainabilityActivityView',
      _i1dzloj2.SustainabilityDashboard => 'SustainabilityDashboard',
      _itoew9bv.SustainabilityProfile => 'SustainabilityProfile',
      _iqewga3b.SustainabilityProfileView => 'SustainabilityProfileView',
      _ibaw2oqh.SustainabilityReward => 'SustainabilityReward',
      _ioomsjjp.SustainabilityRewardView => 'SustainabilityRewardView',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('sus_project.', '');
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _i7nvnmgd.ActivityPhotoUpload():
        return 'ActivityPhotoUpload';
      case _i45s6360.SustainabilityActivity():
        return 'SustainabilityActivity';
      case _irw1kcj2.SustainabilityActivityView():
        return 'SustainabilityActivityView';
      case _i1dzloj2.SustainabilityDashboard():
        return 'SustainabilityDashboard';
      case _itoew9bv.SustainabilityProfile():
        return 'SustainabilityProfile';
      case _iqewga3b.SustainabilityProfileView():
        return 'SustainabilityProfileView';
      case _ibaw2oqh.SustainabilityReward():
        return 'SustainabilityReward';
      case _ioomsjjp.SustainabilityRewardView():
        return 'SustainabilityRewardView';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'ActivityPhotoUpload') {
      return deserialize<_i7nvnmgd.ActivityPhotoUpload>(data['data']);
    }
    if (dataClassName == 'SustainabilityActivity') {
      return deserialize<_i45s6360.SustainabilityActivity>(data['data']);
    }
    if (dataClassName == 'SustainabilityActivityView') {
      return deserialize<_irw1kcj2.SustainabilityActivityView>(data['data']);
    }
    if (dataClassName == 'SustainabilityDashboard') {
      return deserialize<_i1dzloj2.SustainabilityDashboard>(data['data']);
    }
    if (dataClassName == 'SustainabilityProfile') {
      return deserialize<_itoew9bv.SustainabilityProfile>(data['data']);
    }
    if (dataClassName == 'SustainabilityProfileView') {
      return deserialize<_iqewga3b.SustainabilityProfileView>(data['data']);
    }
    if (dataClassName == 'SustainabilityReward') {
      return deserialize<_ibaw2oqh.SustainabilityReward>(data['data']);
    }
    if (dataClassName == 'SustainabilityRewardView') {
      return deserialize<_ioomsjjp.SustainabilityRewardView>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('sus_project', this);
    _iacs.Protocol().registerHostProtocol('sus_project', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i45s6360.SustainabilityActivity:
        return _i45s6360.SustainabilityActivity.t;
      case _itoew9bv.SustainabilityProfile:
        return _itoew9bv.SustainabilityProfile.t;
      case _ibaw2oqh.SustainabilityReward:
        return _ibaw2oqh.SustainabilityReward.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'sus_project';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
