import 'package:flutter/foundation.dart';

import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _auth = AuthService();

  UserModel? get user => _auth.currentUser;
  bool get isLoggedIn => _auth.isLoggedIn;
  bool _loading = false;
  String? _error;

  bool get isLoading => _loading;
  String? get error => _error;

  Future<bool> login(String email, String password) async {
    _loading = true;
    _error = null;
    notifyListeners();
    final result = await _auth.login(email, password);
    _loading = false;
    if (result == null) {
      _error = 'Invalid email or password. Start XAMPP + MySQL? Password: astu123';
      notifyListeners();
      return false;
    }
    notifyListeners();
    return true;
  }

  void logout() {
    _auth.logout();
    _error = null;
    notifyListeners();
  }
}
