import '../models/adoption_application_model.dart';
import '../storage/local_storage_service.dart';

/// Contract for adoption application data access (local now, Firebase later).
abstract interface class AdoptionRepository {
  Future<List<AdoptionApplicationModel>> fetchApplications();
  Future<void> submitApplication(AdoptionApplicationModel application);
}

/// Local storage implementation of [AdoptionRepository].
class LocalAdoptionRepository implements AdoptionRepository {
  LocalAdoptionRepository(this._storage);

  static const String _applicationsKey = 'ff_adoption_applications';

  final LocalStorageService _storage;

  @override
  Future<List<AdoptionApplicationModel>> fetchApplications() async {
    final list = await _storage.getJsonList(_applicationsKey);
    return list.map(AdoptionApplicationModel.fromJson).toList();
  }

  @override
  Future<void> submitApplication(AdoptionApplicationModel application) async {
    final existing = await fetchApplications();
    existing.add(application);
    await _storage.setJsonList(
      _applicationsKey,
      existing.map((e) => e.toJson()).toList(),
    );
  }
}
