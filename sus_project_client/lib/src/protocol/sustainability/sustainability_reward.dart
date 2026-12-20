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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class SustainabilityReward
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue authUserId,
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
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      pointsRequired: jsonSerialization['pointsRequired'] as int,
      earnedAt: jsonSerialization['earnedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['earnedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  String code;

  String title;

  String description;

  int pointsRequired;

  DateTime earnedAt;

  /// Returns a shallow copy of this [SustainabilityReward]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SustainabilityReward copyWith({
    int? id,
    _isc.UuidValue? authUserId,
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SustainabilityRewardImpl extends SustainabilityReward {
  _SustainabilityRewardImpl({
    int? id,
    required _isc.UuidValue authUserId,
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
  @_isc.useResult
  @override
  SustainabilityReward copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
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
