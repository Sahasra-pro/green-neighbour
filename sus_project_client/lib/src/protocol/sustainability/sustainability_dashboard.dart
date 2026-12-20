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
import 'package:sus_project_client/src/protocol/protocol.dart' as _iayskawm;
import '../sustainability/sustainability_activity_view.dart' as _iqj8oddi;
import '../sustainability/sustainability_profile_view.dart' as _ini5ejbo;
import '../sustainability/sustainability_reward_view.dart' as _i97bo9vz;

abstract class SustainabilityDashboard
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SustainabilityDashboard._({
    required this.profile,
    required this.activities,
    required this.rewards,
  });

  factory SustainabilityDashboard({
    required _ini5ejbo.SustainabilityProfileView profile,
    required List<_iqj8oddi.SustainabilityActivityView> activities,
    required List<_i97bo9vz.SustainabilityRewardView> rewards,
  }) = _SustainabilityDashboardImpl;

  factory SustainabilityDashboard.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SustainabilityDashboard(
      profile: _iayskawm.Protocol()
          .deserialize<_ini5ejbo.SustainabilityProfileView>(
            jsonSerialization['profile'],
          ),
      activities: _iayskawm.Protocol()
          .deserialize<List<_iqj8oddi.SustainabilityActivityView>>(
            jsonSerialization['activities'],
          ),
      rewards: _iayskawm.Protocol()
          .deserialize<List<_i97bo9vz.SustainabilityRewardView>>(
            jsonSerialization['rewards'],
          ),
    );
  }

  _ini5ejbo.SustainabilityProfileView profile;

  List<_iqj8oddi.SustainabilityActivityView> activities;

  List<_i97bo9vz.SustainabilityRewardView> rewards;

  /// Returns a shallow copy of this [SustainabilityDashboard]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SustainabilityDashboard copyWith({
    _ini5ejbo.SustainabilityProfileView? profile,
    List<_iqj8oddi.SustainabilityActivityView>? activities,
    List<_i97bo9vz.SustainabilityRewardView>? rewards,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SustainabilityDashboard',
      'profile': profile.toJson(),
      'activities': activities.toJson(valueToJson: (v) => v.toJson()),
      'rewards': rewards.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SustainabilityDashboard',
      'profile': profile.toJsonForProtocol(),
      'activities': activities.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'rewards': rewards.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SustainabilityDashboardImpl extends SustainabilityDashboard {
  _SustainabilityDashboardImpl({
    required _ini5ejbo.SustainabilityProfileView profile,
    required List<_iqj8oddi.SustainabilityActivityView> activities,
    required List<_i97bo9vz.SustainabilityRewardView> rewards,
  }) : super._(
         profile: profile,
         activities: activities,
         rewards: rewards,
       );

  /// Returns a shallow copy of this [SustainabilityDashboard]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SustainabilityDashboard copyWith({
    _ini5ejbo.SustainabilityProfileView? profile,
    List<_iqj8oddi.SustainabilityActivityView>? activities,
    List<_i97bo9vz.SustainabilityRewardView>? rewards,
  }) {
    return SustainabilityDashboard(
      profile: profile ?? this.profile.copyWith(),
      activities:
          activities ?? this.activities.map((e0) => e0.copyWith()).toList(),
      rewards: rewards ?? this.rewards.map((e0) => e0.copyWith()).toList(),
    );
  }
}
