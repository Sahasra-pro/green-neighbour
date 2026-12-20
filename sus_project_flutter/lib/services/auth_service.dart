import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';

class AuthService {
  const AuthService._();

  static Future<void> signOut() => client.auth.signOutAllDevices();
}
