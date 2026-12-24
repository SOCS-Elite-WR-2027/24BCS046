import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../repositories/auth_repository.dart';

/// State provider for the currently signed-in local user.
class UserProvider extends ChangeNotifier {
  UserProvider(this._authRepository);

  final AuthRepository _authRepository;

  UserModel? _currentUser;
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String get displayName => _currentUser?.name.isNotEmpty == true
      ? _currentUser!.name
      : 'Friend';

  Future<void> loadUser() async {
    _isLoading = true;
    notifyListeners();
    try {
      _currentUser = await _authRepository.getCurrentUser();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await _authRepository.saveCurrentUser(null);
    _currentUser = null;
    notifyListeners();
  }
}
