import 'dart:math';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

class SustainabilityEndpoint extends Endpoint {
  static const _activityPoints = 10;
  static const _maxPhotoSize = 5 * 1024 * 1024;
  static const _allowedPhotoExtensions = {'jpg', 'jpeg', 'png', 'webp'};

  @override
  bool get requireLogin => true;

  Future<SustainabilityDashboard> getDashboard(Session session) async {
    final userId = _userId(session);
    return _loadDashboard(session, userId);
  }

  Stream<SustainabilityDashboard> watchDashboard(Session session) async* {
    final userId = _userId(session);
    final updates = session.messages.createStream<SustainabilityDashboard>(
      _channelFor(userId),
    );

    yield await _loadDashboard(session, userId);
    await for (final dashboard in updates) {
      yield dashboard;
    }
  }

  Future<SustainabilityProfileView> updateProfile(
    Session session,
    String fullName,
    String? phone,
  ) async {
    final userId = _userId(session);
    final name = fullName.trim();
    final normalizedPhone = phone?.trim();
    if (name.length < 2 || name.length > 100) {
      throw ArgumentError.value(
        fullName,
        'fullName',
        'Enter a name of 2-100 characters.',
      );
    }
    if (normalizedPhone != null && normalizedPhone.isNotEmpty) {
      final digits = normalizedPhone.replaceAll(RegExp(r'\D'), '');
      if (digits.length < 10 || digits.length > 15) {
        throw ArgumentError.value(
          phone,
          'phone',
          'Enter a valid phone number.',
        );
      }
    }

    final profile = await _ensureProfile(session, userId);
    final updated = profile.copyWith(
      fullName: name,
      phone: normalizedPhone == null || normalizedPhone.isEmpty
          ? null
          : normalizedPhone,
      updatedAt: DateTime.now().toUtc(),
    );
    await SustainabilityProfile.db.updateRow(session, updated);
    await _publishDashboard(session, userId);
    return _profileView(updated);
  }

  Future<SustainabilityActivityView> submitActivity(
    Session session,
    String title,
    String category,
    String? description,
    String? photoPath,
  ) async {
    final userId = _userId(session);
    final cleanTitle = title.trim();
    final cleanCategory = category.trim();
    final cleanDescription = description?.trim();
    if (cleanTitle.isEmpty || cleanTitle.length > 100) {
      throw ArgumentError.value(
        title,
        'title',
        'Title must be 1-100 characters.',
      );
    }
    if (cleanCategory.isEmpty || cleanCategory.length > 50) {
      throw ArgumentError.value(
        category,
        'category',
        'Category must be 1-50 characters.',
      );
    }
    if (cleanDescription != null && cleanDescription.length > 2000) {
      throw ArgumentError.value(
        description,
        'description',
        'Description is too long.',
      );
    }

    if (photoPath != null) {
      _validatePhotoPath(userId, photoPath);
      final verified = await session.storage.verifyUpload(
        storageId: 'private',
        path: photoPath,
      );
      if (!verified) {
        throw StateError('The selected photo upload could not be verified.');
      }
    }

    await _ensureProfile(session, userId);
    late SustainabilityActivity activity;
    await session.db.transaction((transaction) async {
      final profile = await SustainabilityProfile.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(userId),
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );
      if (profile == null) {
        throw StateError('The signed-in user profile could not be loaded.');
      }

      activity = await SustainabilityActivity.db.insertRow(
        session,
        SustainabilityActivity(
          authUserId: userId,
          title: cleanTitle,
          category: cleanCategory,
          description: cleanDescription,
          photoPath: photoPath,
          pointsAwarded: _activityPoints,
        ),
        transaction: transaction,
      );

      final updatedCount = profile.activityCount + 1;
      final updatedProfile = profile.copyWith(
        points: profile.points + _activityPoints,
        activityCount: updatedCount,
        updatedAt: DateTime.now().toUtc(),
      );
      await SustainabilityProfile.db.updateRow(
        session,
        updatedProfile,
        transaction: transaction,
      );

      await _awardMilestone(
        session,
        userId,
        updatedCount,
        threshold: 3,
        code: 'neighbourhood-starter',
        title: 'Neighbourhood Starter',
        description: 'Submitted 3 community sustainability activities.',
        transaction: transaction,
      );
      await _awardMilestone(
        session,
        userId,
        updatedCount,
        threshold: 10,
        code: 'green-neighbour',
        title: 'Green Neighbour',
        description: 'Submitted 10 community sustainability activities.',
        transaction: transaction,
      );
    });

    await _publishDashboard(session, userId);
    return _activityView(session, activity);
  }

  Future<ActivityPhotoUpload> createActivityPhotoUpload(
    Session session,
    String extension,
    int contentLength,
  ) async {
    final userId = _userId(session);
    final normalizedExtension = extension.toLowerCase().replaceFirst('.', '');
    if (!_allowedPhotoExtensions.contains(normalizedExtension)) {
      throw ArgumentError.value(
        extension,
        'extension',
        'Use a JPG, PNG, or WebP image.',
      );
    }
    if (contentLength < 1 || contentLength > _maxPhotoSize) {
      throw ArgumentError.value(
        contentLength,
        'contentLength',
        'Photo must be between 1 byte and 5 MB.',
      );
    }

    final suffix = Random.secure().nextInt(1 << 32).toRadixString(16);
    final path =
        'users/$userId/activities/${DateTime.now().microsecondsSinceEpoch}-$suffix.$normalizedExtension';
    final uploadDescription = await session.storage.createUploadDescription(
      storageId: 'private',
      path: path,
      options: UploadOptions(
        maxFileSize: _maxPhotoSize,
        contentLength: contentLength,
        preventOverwrite: true,
      ),
    );
    return ActivityPhotoUpload(
      path: path,
      uploadDescription: uploadDescription,
    );
  }

  UuidValue _userId(Session session) {
    final userId = session.authenticated?.authUserId;
    if (userId == null) {
      throw StateError('A signed-in user is required.');
    }
    return userId;
  }

  Future<SustainabilityProfile> _ensureProfile(
    Session session,
    UuidValue userId,
  ) async {
    final existing = await SustainabilityProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    if (existing != null) return existing;

    final authProfile = await session.authenticated!.userProfile(session);
    final email = authProfile?.email?.trim().toLowerCase();
    if (email == null || email.isEmpty) {
      throw StateError('The signed-in account does not have an email address.');
    }
    final fullName = authProfile?.fullName?.trim().isNotEmpty == true
        ? authProfile!.fullName!.trim()
        : authProfile?.userName?.trim().isNotEmpty == true
        ? authProfile!.userName!.trim()
        : email.split('@').first;
    return SustainabilityProfile.db.insertRow(
      session,
      SustainabilityProfile(
        authUserId: userId,
        fullName: fullName,
        email: email,
        phone: null,
        points: 0,
        activityCount: 0,
        createdAt: DateTime.now().toUtc(),
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<SustainabilityDashboard> _loadDashboard(
    Session session,
    UuidValue userId,
  ) async {
    final profile = await _ensureProfile(session, userId);
    final activities = await SustainabilityActivity.db.find(
      session,
      where: (t) => t.authUserId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
    final rewards = await SustainabilityReward.db.find(
      session,
      where: (t) => t.authUserId.equals(userId),
      orderBy: (t) => t.earnedAt.desc(),
    );

    return SustainabilityDashboard(
      profile: _profileView(profile),
      activities: await Future.wait(
        activities.map((activity) => _activityView(session, activity)),
      ),
      rewards: rewards
          .map(
            (reward) => SustainabilityRewardView(
              code: reward.code,
              title: reward.title,
              description: reward.description,
              pointsRequired: reward.pointsRequired,
              earnedAt: reward.earnedAt,
            ),
          )
          .toList(),
    );
  }

  SustainabilityProfileView _profileView(SustainabilityProfile profile) =>
      SustainabilityProfileView(
        authUserId: profile.authUserId,
        fullName: profile.fullName,
        email: profile.email,
        phone: profile.phone,
        points: profile.points,
        activityCount: profile.activityCount,
      );

  Future<SustainabilityActivityView> _activityView(
    Session session,
    SustainabilityActivity activity,
  ) async {
    final photoUrl = activity.photoPath == null
        ? null
        : await session.storage.temporaryDownloadUrl(
            storageId: 'private',
            path: activity.photoPath!,
          );
    final id = activity.id;
    if (id == null) {
      throw StateError('The saved activity is missing its database ID.');
    }
    return SustainabilityActivityView(
      id: id,
      title: activity.title,
      category: activity.category,
      description: activity.description,
      photoUrl: photoUrl,
      pointsAwarded: activity.pointsAwarded,
      createdAt: activity.createdAt,
    );
  }

  Future<void> _awardMilestone(
    Session session,
    UuidValue userId,
    int activityCount, {
    required int threshold,
    required String code,
    required String title,
    required String description,
    required Transaction transaction,
  }) async {
    if (activityCount < threshold) return;
    final existing = await SustainabilityReward.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId) & t.code.equals(code),
      transaction: transaction,
    );
    if (existing != null) return;
    await SustainabilityReward.db.insertRow(
      session,
      SustainabilityReward(
        authUserId: userId,
        code: code,
        title: title,
        description: description,
        pointsRequired: threshold * _activityPoints,
      ),
      transaction: transaction,
    );
  }

  void _validatePhotoPath(UuidValue userId, String path) {
    final prefix = 'users/$userId/activities/';
    if (!path.startsWith(prefix) ||
        path.substring(prefix.length).isEmpty ||
        path.substring(prefix.length).contains('/') ||
        path.contains('..') ||
        path.contains('\\')) {
      throw ArgumentError.value(path, 'photoPath', 'Invalid photo path.');
    }
    final extension = path.split('.').last.toLowerCase();
    if (!_allowedPhotoExtensions.contains(extension)) {
      throw ArgumentError.value(path, 'photoPath', 'Unsupported photo type.');
    }
  }

  Future<void> _publishDashboard(Session session, UuidValue userId) async {
    await session.messages.postMessage(
      _channelFor(userId),
      await _loadDashboard(session, userId),
    );
  }

  String _channelFor(UuidValue userId) => 'sustainability-dashboard-$userId';
}
