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

abstract class SustainabilityActivityView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SustainabilityActivityView._({
    required this.id,
    required this.title,
    required this.category,
    this.description,
    this.photoUrl,
    required this.pointsAwarded,
    required this.createdAt,
  });

  factory SustainabilityActivityView({
    required int id,
    required String title,
    required String category,
    String? description,
    Uri? photoUrl,
    required int pointsAwarded,
    required DateTime createdAt,
  }) = _SustainabilityActivityViewImpl;

  factory SustainabilityActivityView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SustainabilityActivityView(
      id: jsonSerialization['id'] as int,
      title: jsonSerialization['title'] as String,
      category: jsonSerialization['category'] as String,
      description: jsonSerialization['description'] as String?,
      photoUrl: jsonSerialization['photoUrl'] == null
          ? null
          : _isc.UriJsonExtension.fromJson(jsonSerialization['photoUrl']),
      pointsAwarded: jsonSerialization['pointsAwarded'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  int id;

  String title;

  String category;

  String? description;

  Uri? photoUrl;

  int pointsAwarded;

  DateTime createdAt;

  /// Returns a shallow copy of this [SustainabilityActivityView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SustainabilityActivityView copyWith({
    int? id,
    String? title,
    String? category,
    String? description,
    Uri? photoUrl = const _isc.$UndefinedUri(),
    int? pointsAwarded,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SustainabilityActivityView',
      'id': id,
      'title': title,
      'category': category,
      if (description != null) 'description': description,
      if (photoUrl != null) 'photoUrl': photoUrl?.toJson(),
      'pointsAwarded': pointsAwarded,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SustainabilityActivityView',
      'id': id,
      'title': title,
      'category': category,
      if (description != null) 'description': description,
      if (photoUrl != null) 'photoUrl': photoUrl?.toJson(),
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

class _SustainabilityActivityViewImpl extends SustainabilityActivityView {
  _SustainabilityActivityViewImpl({
    required int id,
    required String title,
    required String category,
    String? description,
    Uri? photoUrl,
    required int pointsAwarded,
    required DateTime createdAt,
  }) : super._(
         id: id,
         title: title,
         category: category,
         description: description,
         photoUrl: photoUrl,
         pointsAwarded: pointsAwarded,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SustainabilityActivityView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SustainabilityActivityView copyWith({
    int? id,
    String? title,
    String? category,
    Object? description = _Undefined,
    Uri? photoUrl = const _isc.$UndefinedUri(),
    int? pointsAwarded,
    DateTime? createdAt,
  }) {
    return SustainabilityActivityView(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      description: description is String? ? description : this.description,
      photoUrl: photoUrl is _isc.UndefinedSentinel ? this.photoUrl : photoUrl,
      pointsAwarded: pointsAwarded ?? this.pointsAwarded,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
