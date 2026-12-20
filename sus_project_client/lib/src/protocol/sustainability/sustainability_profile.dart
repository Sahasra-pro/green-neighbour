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

abstract class SustainabilityProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue authUserId,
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
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String?,
      points: jsonSerialization['points'] as int?,
      activityCount: jsonSerialization['activityCount'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  String fullName;

  String email;

  String? phone;

  int points;

  int activityCount;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [SustainabilityProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SustainabilityProfile copyWith({
    int? id,
    _isc.UuidValue? authUserId,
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SustainabilityProfileImpl extends SustainabilityProfile {
  _SustainabilityProfileImpl({
    int? id,
    required _isc.UuidValue authUserId,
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
  @_isc.useResult
  @override
  SustainabilityProfile copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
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
