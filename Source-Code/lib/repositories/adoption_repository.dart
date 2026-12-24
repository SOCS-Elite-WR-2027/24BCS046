import '../models/adoption_application_model.dart';
import '../storage/local_storage_service.dart';

/// Contract for adoption application data access (local now, Firebase later).
abstract interface class AdoptionRepository {
  Future<List<AdoptionApplicationModel>> fetchApplications();
  Future<void> submitApplication(AdoptionApplicationModel application);
  Future<void> updateApplicationStatus(String id, ApplicationStatus status);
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
    existing.insert(0, application);
    await _storage.setJsonList(
      _applicationsKey,
      existing.map((e) => e.toJson()).toList(),
    );
  }

  @override
  Future<void> updateApplicationStatus(
    String id,
    ApplicationStatus status,
  ) async {
    final existing = await fetchApplications();
    final updated = existing.map((app) {
      if (app.id != id) return app;
      return AdoptionApplicationModel(
        id: app.id,
        petId: app.petId,
        petName: app.petName,
        userId: app.userId,
        shelterId: app.shelterId,
        applicantName: app.applicantName,
        applicantEmail: app.applicantEmail,
        notes: app.notes,
        status: status,
        createdAtIso: app.createdAtIso,
        applicantAge: app.applicantAge,
        applicantPhone: app.applicantPhone,
        applicantAddress: app.applicantAddress,
        petCareExperience: app.petCareExperience,
        familyDetails: app.familyDetails,
        homeType: app.homeType,
        hasSafeEnvironment: app.hasSafeEnvironment,
        hasLandlordApproval: app.hasLandlordApproval,
      );
    }).toList();

    await _storage.setJsonList(
      _applicationsKey,
      updated.map((e) => e.toJson()).toList(),
    );
  }
}
