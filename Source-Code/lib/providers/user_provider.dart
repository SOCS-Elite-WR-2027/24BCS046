import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../repositories/auth_repository.dart';

/// State provider for the currently signed-in local user and user directory.
class UserProvider extends ChangeNotifier {
  UserProvider(this._authRepository);

  final AuthRepository _authRepository;

  UserModel? _currentUser;
  List<UserModel> _allUsers = [];
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  List<UserModel> get allUsers => List.unmodifiable(_allUsers);
  int get totalUsers => _allUsers.length;
  bool get isLoading => _isLoading;
  String get displayName => _currentUser?.name.isNotEmpty == true
      ? _currentUser!.name
      : 'Friend';

  Future<void> loadUser() async {
    _isLoading = true;
    notifyListeners();
    try {
      final results = await Future.wait([
        _authRepository.getCurrentUser(),
        _authRepository.fetchAllUsers(),
      ]);
      _currentUser = results[0] as UserModel?;
      _allUsers = results[1] as List<UserModel>;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateProfile({
    required String name,
    required String phone,
    required String city,
  }) async {
    final existing = _currentUser ??
        const UserModel(
          id: 'guest_user',
          name: 'Guest Adopter',
          email: 'guest@furryfriends.local',
          role: UserRole.adopter,
        );

    final updated = UserModel(
      id: existing.id,
      name: name.trim(),
      email: existing.email,
      role: existing.role,
      phone: phone.trim(),
      city: city.trim(),
    );

    _currentUser = await _authRepository.updateProfile(updated);
    _allUsers = await _authRepository.fetchAllUsers();
    notifyListeners();
  }

  Future<void> signOut() async {
    await _authRepository.saveCurrentUser(null);
    _currentUser = null;
    notifyListeners();
  }
}
