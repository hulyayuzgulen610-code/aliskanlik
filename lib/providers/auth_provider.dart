import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String? _email;

  bool get isLoggedIn => _isLoggedIn;
  String? get email => _email;

  AuthProvider() {
    checkLogin();
  }

  Future<void> checkLogin() async {
    _isLoggedIn = await AuthService.isLoggedIn();
    _email = await AuthService.getCurrentUser();
    notifyListeners();
  }

  Future<String?> login(String email, String password) async {
    if (password.length < 6) {
      return 'Şifre en az 6 karakter olmalı';
    }

    final success = await AuthService.login(email, password);
    if (success) {
      _isLoggedIn = true;
      _email = email;
      notifyListeners();
      return null;
    }
    return 'E-posta veya şifre hatalı';
  }

  Future<String?> register(String email, String password) async {
    if (password.length < 6) {
      return 'Şifre en az 6 karakter olmalı';
    }

    final success = await AuthService.register(email, password);
    if (success) {
      _isLoggedIn = true;
      _email = email;
      notifyListeners();
      return null;
    }
    return 'Bu e-posta zaten kayıtlı';
  }

  Future<void> logout() async {
    await AuthService.logout();
    _isLoggedIn = false;
    _email = null;
    notifyListeners();
  }
}
