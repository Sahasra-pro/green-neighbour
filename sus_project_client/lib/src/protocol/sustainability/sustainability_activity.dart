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

abstract class SustainabilityActivity
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue authUserId,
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
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      title: jsonSerialization['title'] as String,
      category: jsonSerialization['category'] as String,
      description: jsonSerialization['description'] as String?,
      photoPath: jsonSerialization['photoPath'] as String?,
      pointsAwarded: jsonSerialization['pointsAwarded'] as int,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  String title;

  String category;

  String? description;

  String? photoPath;

  int pointsAwarded;

  DateTime createdAt;

  /// Returns a shallow copy of this [SustainabilityActivity]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SustainabilityActivity copyWith({
    int? id,
    _isc.UuidValue? authUserId,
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SustainabilityActivityImpl extends SustainabilityActivity {
  _SustainabilityActivityImpl({
    int? id,
    required _isc.UuidValue authUserId,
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
  @_isc.useResult
  @override
  SustainabilityActivity copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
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
