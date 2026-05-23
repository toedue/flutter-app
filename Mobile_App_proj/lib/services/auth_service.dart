import '../models/user_model.dart';
import 'mock_data.dart';

class AuthService {
  UserModel? _currentUser;

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  Future<UserModel?> login(String email, String password) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    final normalized = email.trim().toLowerCase();
    final match = MockData.users.where(
      (u) => u.email.toLowerCase() == normalized,
    );
    if (match.isEmpty) return null;
    if (password != 'astu123') return null;
    _currentUser = match.first;
    return _currentUser;
  }

  void logout() => _currentUser = null;
}
