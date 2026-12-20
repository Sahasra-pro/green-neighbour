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

abstract class SustainabilityRewardView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SustainabilityRewardView._({
    required this.code,
    required this.title,
    required this.description,
    required this.pointsRequired,
    required this.earnedAt,
  });

  factory SustainabilityRewardView({
    required String code,
    required String title,
    required String description,
    required int pointsRequired,
    required DateTime earnedAt,
  }) = _SustainabilityRewardViewImpl;

  factory SustainabilityRewardView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SustainabilityRewardView(
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      pointsRequired: jsonSerialization['pointsRequired'] as int,
      earnedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['earnedAt'],
      ),
    );
  }

  String code;

  String title;

  String description;

  int pointsRequired;

  DateTime earnedAt;

  /// Returns a shallow copy of this [SustainabilityRewardView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SustainabilityRewardView copyWith({
    String? code,
    String? title,
    String? description,
    int? pointsRequired,
    DateTime? earnedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SustainabilityRewardView',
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
      '__className__': 'SustainabilityRewardView',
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

class _SustainabilityRewardViewImpl extends SustainabilityRewardView {
  _SustainabilityRewardViewImpl({
    required String code,
    required String title,
    required String description,
    required int pointsRequired,
    required DateTime earnedAt,
  }) : super._(
         code: code,
         title: title,
         description: description,
         pointsRequired: pointsRequired,
         earnedAt: earnedAt,
       );

  /// Returns a shallow copy of this [SustainabilityRewardView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SustainabilityRewardView copyWith({
    String? code,
    String? title,
    String? description,
    int? pointsRequired,
    DateTime? earnedAt,
  }) {
    return SustainabilityRewardView(
      code: code ?? this.code,
      title: title ?? this.title,
      description: description ?? this.description,
      pointsRequired: pointsRequired ?? this.pointsRequired,
      earnedAt: earnedAt ?? this.earnedAt,
    );
  }
}
