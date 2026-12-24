import '../storage/local_storage_service.dart';

/// Persists onboarding completion state locally.
abstract interface class OnboardingRepository {
  Future<bool> isOnboardingCompleted();
  Future<void> setOnboardingCompleted(bool completed);
}

class LocalOnboardingRepository implements OnboardingRepository {
  LocalOnboardingRepository(this._storage);

  static const String _completedKey = 'ff_onboarding_completed';
  final LocalStorageService _storage;

  @override
  Future<bool> isOnboardingCompleted() {
    return _storage.getBool(_completedKey);
  }

  @override
  Future<void> setOnboardingCompleted(bool completed) {
    return _storage.setBool(_completedKey, completed);
  }
}
