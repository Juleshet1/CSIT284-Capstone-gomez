import 'package:flutter/foundation.dart';

class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();
  factory AuthService() => instance;

  static const String dummyEmail = 'admin@library.com';
  static const String dummyPassword = 'admin123';

  final ValueNotifier<bool> isLoggedIn = ValueNotifier(false);

  Future<bool> signIn(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final ok = email.trim().toLowerCase() == dummyEmail &&
        password == dummyPassword;
    if (ok) isLoggedIn.value = true;
    return ok;
  }

  void signOut() => isLoggedIn.value = false;
}