import '../models/pet_model.dart';
import '../storage/local_storage_service.dart';
import '../storage/sample_data.dart';

/// Contract for pet data access (local now, Firebase Firestore later).
abstract interface class PetRepository {
  Future<List<PetModel>> fetchPets();
  Future<void> savePets(List<PetModel> pets);
  Future<Set<String>> fetchFavoriteIds();
  Future<void> saveFavoriteIds(Set<String> ids);
}

/// Local storage + sample data implementation of [PetRepository].
class LocalPetRepository implements PetRepository {
  LocalPetRepository(this._storage);

  static const String _favoritesKey = 'ff_favorite_pet_ids';
  static const String _petsKey = 'ff_pets_cache';

  final LocalStorageService _storage;

  @override
  Future<List<PetModel>> fetchPets() async {
    final cached = await _storage.getJsonList(_petsKey);
    if (cached.isNotEmpty) {
      return cached.map(PetModel.fromJson).toList();
    }
    await _storage.setJsonList(
      _petsKey,
      SampleData.pets.map((p) => p.toJson()).toList(),
    );
    return List<PetModel>.from(SampleData.pets);
  }

  @override
  Future<void> savePets(List<PetModel> pets) async {
    await _storage.setJsonList(
      _petsKey,
      pets.map((p) => p.toJson()).toList(),
    );
  }

  @override
  Future<Set<String>> fetchFavoriteIds() async {
    final ids = await _storage.getStringList(_favoritesKey);
    return ids.toSet();
  }

  @override
  Future<void> saveFavoriteIds(Set<String> ids) async {
    await _storage.setStringList(_favoritesKey, ids.toList());
  }
}
