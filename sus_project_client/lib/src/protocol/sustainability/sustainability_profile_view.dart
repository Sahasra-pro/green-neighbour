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

abstract class SustainabilityProfileView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SustainabilityProfileView._({
    required this.authUserId,
    required this.fullName,
    required this.email,
    this.phone,
    required this.points,
    required this.activityCount,
  });

  factory SustainabilityProfileView({
    required _isc.UuidValue authUserId,
    required String fullName,
    required String email,
    String? phone,
    required int points,
    required int activityCount,
  }) = _SustainabilityProfileViewImpl;

  factory SustainabilityProfileView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SustainabilityProfileView(
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String?,
      points: jsonSerialization['points'] as int,
      activityCount: jsonSerialization['activityCount'] as int,
    );
  }

  _isc.UuidValue authUserId;

  String fullName;

  String email;

  String? phone;

  int points;

  int activityCount;

  /// Returns a shallow copy of this [SustainabilityProfileView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SustainabilityProfileView copyWith({
    _isc.UuidValue? authUserId,
    String? fullName,
    String? email,
    String? phone,
    int? points,
    int? activityCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SustainabilityProfileView',
      'authUserId': authUserId.toJson(),
      'fullName': fullName,
      'email': email,
      if (phone != null) 'phone': phone,
      'points': points,
      'activityCount': activityCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SustainabilityProfileView',
      'authUserId': authUserId.toJson(),
      'fullName': fullName,
      'email': email,
      if (phone != null) 'phone': phone,
      'points': points,
      'activityCount': activityCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SustainabilityProfileViewImpl extends SustainabilityProfileView {
  _SustainabilityProfileViewImpl({
    required _isc.UuidValue authUserId,
    required String fullName,
    required String email,
    String? phone,
    required int points,
    required int activityCount,
  }) : super._(
         authUserId: authUserId,
         fullName: fullName,
         email: email,
         phone: phone,
         points: points,
         activityCount: activityCount,
       );

  /// Returns a shallow copy of this [SustainabilityProfileView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SustainabilityProfileView copyWith({
    _isc.UuidValue? authUserId,
    String? fullName,
    String? email,
    Object? phone = _Undefined,
    int? points,
    int? activityCount,
  }) {
    return SustainabilityProfileView(
      authUserId: authUserId ?? this.authUserId,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone is String? ? phone : this.phone,
      points: points ?? this.points,
      activityCount: activityCount ?? this.activityCount,
    );
  }
}
