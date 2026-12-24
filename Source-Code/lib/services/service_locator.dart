import '../repositories/adoption_repository.dart';
import '../repositories/auth_repository.dart';
import '../repositories/notification_repository.dart';
import '../repositories/onboarding_repository.dart';
import '../repositories/pet_repository.dart';
import '../repositories/shelter_repository.dart';
import '../storage/local_storage_service.dart';

/// Dependency container for repositories and services.
/// Swap local repository implementations here when enabling Firebase later.
class ServiceLocator {
  ServiceLocator({LocalStorageService? storage})
      : storage = storage ?? PrefsLocalStorageService() {
    petRepository = LocalPetRepository(this.storage);
    shelterRepository = LocalShelterRepository(this.storage);
    adoptionRepository = LocalAdoptionRepository(this.storage);
    authRepository = LocalAuthRepository(this.storage);
    onboardingRepository = LocalOnboardingRepository(this.storage);
    notificationRepository = LocalNotificationRepository(this.storage);
  }

  final LocalStorageService storage;
  late final PetRepository petRepository;
  late final ShelterRepository shelterRepository;
  late final AdoptionRepository adoptionRepository;
  late final AuthRepository authRepository;
  late final OnboardingRepository onboardingRepository;
  late final NotificationRepository notificationRepository;
}
