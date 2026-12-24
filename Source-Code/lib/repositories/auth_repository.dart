import '../models/user_model.dart';
import '../storage/local_storage_service.dart';
import '../utils/app_error.dart';

/// Contract for authentication & current user profile (local now, Firebase Auth later).
abstract interface class AuthRepository {
  Future<UserModel?> getCurrentUser();
  Future<void> saveCurrentUser(UserModel? user);
  Future<List<UserModel>> fetchAllUsers();
  Future<UserModel> updateProfile(UserModel updated);
  Future<UserModel> loginWithEmailPassword({
    required String email,
    required String password,
  });
  Future<UserModel> registerUser({
    required String name,
    required String email,
    required String password,
  });
  Future<void> resetPasswordDemo({
    required String email,
    required String newPassword,
  });
}

/// Local demo authentication implementation backed by [LocalStorageService].
class LocalAuthRepository implements AuthRepository {
  LocalAuthRepository(this._storage);

  static const String _userKey = 'ff_current_user';
  static const String _accountsKey = 'ff_demo_accounts';

  final LocalStorageService _storage;

  static const Map<String, dynamic> _defaultDemoAccount = {
    'id': 'demo_user_1',
    'name': 'Demo Adopter',
    'email': 'demo@furryfriends.local',
    'password': 'password123',
    'role': 'adopter',
  };

  Future<List<Map<String, dynamic>>> _loadAccounts() async {
    final accounts = await _storage.getJsonList(_accountsKey);
    if (accounts.isEmpty) {
      final seeded = [Map<String, dynamic>.from(_defaultDemoAccount)];
      await _storage.setJsonList(_accountsKey, seeded);
      return seeded;
    }
    return accounts;
  }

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

  @override
  Future<List<UserModel>> fetchAllUsers() async {
    final accounts = await _loadAccounts();
    return accounts.map(UserModel.fromJson).toList();
  }

  @override
  Future<UserModel> updateProfile(UserModel updated) async {
    final accounts = await _loadAccounts();
    final normalizedEmail = updated.email.trim().toLowerCase();
    final index = accounts.indexWhere(
      (a) =>
          a['id'] == updated.id ||
          (a['email'] as String? ?? '').toLowerCase() == normalizedEmail,
    );

    if (index != -1) {
      accounts[index] = {
        ...accounts[index],
        'name': updated.name.trim(),
        'phone': updated.phone.trim(),
        'city': updated.city.trim(),
      };
      await _storage.setJsonList(_accountsKey, accounts);
    }

    await saveCurrentUser(updated);
    return updated;
  }

  @override
  Future<UserModel> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final accounts = await _loadAccounts();

    final match = accounts.cast<Map<String, dynamic>?>().firstWhere(
          (a) =>
              (a?['email'] as String? ?? '').toLowerCase() == normalizedEmail,
          orElse: () => null,
        );

    if (match == null) {
      throw const AppError(
        message: 'No account found for that email. Please register first.',
        code: 'user_not_found',
      );
    }

    if (match['password'] != password) {
      throw const AppError(
        message: 'Incorrect password. Please try again.',
        code: 'invalid_password',
      );
    }

    final user = UserModel.fromJson(match);
    await saveCurrentUser(user);
    return user;
  }

  @override
  Future<UserModel> registerUser({
    required String name,
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final accounts = await _loadAccounts();

    final exists = accounts.any(
      (a) => (a['email'] as String? ?? '').toLowerCase() == normalizedEmail,
    );
    if (exists) {
      throw const AppError(
        message: 'An account with this email already exists.',
        code: 'email_already_in_use',
      );
    }

    final newAccount = {
      'id': 'local_${DateTime.now().millisecondsSinceEpoch}',
      'name': name.trim(),
      'email': normalizedEmail,
      'password': password,
      'role': UserRole.adopter.name,
    };

    accounts.add(newAccount);
    await _storage.setJsonList(_accountsKey, accounts);

    final user = UserModel.fromJson(newAccount);
    await saveCurrentUser(user);
    return user;
  }

  @override
  Future<void> resetPasswordDemo({
    required String email,
    required String newPassword,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final accounts = await _loadAccounts();

    final index = accounts.indexWhere(
      (a) => (a['email'] as String? ?? '').toLowerCase() == normalizedEmail,
    );

    if (index == -1) {
      throw const AppError(
        message: 'No demo account found with that email address.',
        code: 'user_not_found',
      );
    }

    accounts[index] = {
      ...accounts[index],
      'password': newPassword,
    };
    await _storage.setJsonList(_accountsKey, accounts);
  }
}
