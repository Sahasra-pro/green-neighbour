import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sus_project_client/sus_project_client.dart';

import '../client.dart';
import 'storage_service.dart';

class SustainabilityService extends ChangeNotifier {
  SustainabilityDashboard? dashboard;
  Object? error;
  bool isLoading = false;
  StreamSubscription<SustainabilityDashboard>? _updates;

  Future<void> startWatching() async {
    if (_updates != null) return;
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      _updates = client.sustainability.watchDashboard().listen(
        (value) {
          dashboard = value;
          isLoading = false;
          error = null;
          notifyListeners();
        },
        onError: (Object value, StackTrace stackTrace) {
          error = value;
          isLoading = false;
          _updates = null;
          notifyListeners();
        },
        onDone: () {
          _updates = null;
          error ??= StateError('The live dashboard connection was closed.');
          isLoading = false;
          notifyListeners();
        },
      );
    } catch (value) {
      error = value;
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> submitActivity({
    required String title,
    required String category,
    String? description,
    XFile? photo,
  }) async {
    final photoPath = photo == null
        ? null
        : await StorageService().uploadActivityPhoto(photo);
    await client.sustainability.submitActivity(
      title,
      category,
      description,
      photoPath,
    );
  }

  Future<void> updateProfile({
    required String fullName,
    String? phone,
  }) async {
    await client.sustainability.updateProfile(fullName, phone);
  }

  Future<void> stopWatching() async {
    await _updates?.cancel();
    _updates = null;
    dashboard = null;
    error = null;
    isLoading = false;
    notifyListeners();
  }

  Future<void> retryWatching() async {
    await _updates?.cancel();
    _updates = null;
    await startWatching();
  }
}

final sustainabilityService = SustainabilityService();
