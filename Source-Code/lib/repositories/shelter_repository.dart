import '../models/shelter_model.dart';
import '../storage/local_storage_service.dart';
import '../storage/sample_data.dart';

/// Contract for shelter data access (local now, Firebase Firestore later).
abstract interface class ShelterRepository {
  Future<List<ShelterModel>> fetchShelters();
}

/// Local storage + sample data implementation of [ShelterRepository].
class LocalShelterRepository implements ShelterRepository {
  LocalShelterRepository(this._storage);

  static const String _sheltersKey = 'ff_shelters_cache';

  final LocalStorageService _storage;

  @override
  Future<List<ShelterModel>> fetchShelters() async {
    final cached = await _storage.getJsonList(_sheltersKey);
    if (cached.isNotEmpty) {
      return cached.map(ShelterModel.fromJson).toList();
    }
    await _storage.setJsonList(
      _sheltersKey,
      SampleData.shelters.map((s) => s.toJson()).toList(),
    );
    return List<ShelterModel>.from(SampleData.shelters);
  }
}
