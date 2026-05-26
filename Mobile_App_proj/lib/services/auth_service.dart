import '../models/user_model.dart';
import 'campus_api.dart';

class AuthService {
  UserModel? _currentUser;

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  Future<UserModel?> login(String email, String password) async {
    try {
      _currentUser = await CampusApi.login(email, password);
      return _currentUser;
    } on CampusApiException {
      return null;
    }
  }

  void logout() => _currentUser = null;
}
