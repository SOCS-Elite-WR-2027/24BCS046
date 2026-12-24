import '../models/user_model.dart';
import '../storage/local_storage_service.dart';

/// Contract for authentication & current user profile (local now, Firebase Auth later).
abstract interface class AuthRepository {
  Future<UserModel?> getCurrentUser();
  Future<void> saveCurrentUser(UserModel? user);
}

/// Local storage implementation of [AuthRepository].
class LocalAuthRepository implements AuthRepository {
  LocalAuthRepository(this._storage);

  static const String _userKey = 'ff_current_user';

  final LocalStorageService _storage;

  @override
  Future<UserModel?> getCurrentUser() async {
    final json = await _storage.getJsonMap(_userKey);
    if (json == null) return null;
    return UserModel.fromJson(json);
  }

  @override
  Future<void> saveCurrentUser(UserModel? user) async {
    await _storage.setJsonMap(_userKey, user?.toJson());
  }
}
