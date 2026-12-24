import 'package:flutter/foundation.dart';

import '../models/adopter.dart';
import '../models/adoption_request.dart';
import '../models/pet.dart';
import 'local_store.dart';
import 'pet_repository.dart';

class AppState extends ChangeNotifier {
  AppState({LocalStore? store}) : _store = store ?? LocalStore();

  final LocalStore _store;
  bool _loaded = false;
  bool get loaded => _loaded;

  Adopter _adopter = const Adopter();
  Adopter get adopter => _adopter;

  final Set<String> _favoritePetIds = <String>{};
  Set<String> get favoritePetIds => Set.unmodifiable(_favoritePetIds);

  List<AdoptionRequest> _requests = <AdoptionRequest>[];
  List<AdoptionRequest> get requests => List.unmodifiable(_requests);

  final Map<String, PetStatus> _statusOverrides = <String, PetStatus>{};

  List<Pet> get pets => seededPets
      .map((p) => p.copyWith(status: _statusOverrides[p.id] ?? p.status))
      .toList(growable: false);

  List<Pet> get featuredPets => pets.where((p) => p.isFeatured && p.status != PetStatus.adopted).toList();
  List<Pet> get dogs => pets.where((p) => p.species == PetSpecies.dog).toList();
  List<Pet> get cats => pets.where((p) => p.species == PetSpecies.cat).toList();
  List<Pet> get favoritePets => pets.where((p) => _favoritePetIds.contains(p.id)).toList();

  Pet? petById(String id) {
    for (final p in pets) {
      if (p.id == id) return p;
    }
    return null;
  }

  bool isFavorite(String petId) => _favoritePetIds.contains(petId);

  Future<void> load() async {
    if (_loaded) return;
    _adopter = await _store.loadAdopter();
    _favoritePetIds
      ..clear()
      ..addAll(await _store.loadFavorites());
    _requests = await _store.loadRequests();
    _statusOverrides
      ..clear()
      ..addAll(await _store.loadStatusOverrides());
    if (_favoritePetIds.isEmpty && _requests.isEmpty && _adopter.fullName.isEmpty) {
      _favoritePetIds.addAll(<String>['p1', 'p2']);
      _requests = <AdoptionRequest>[
        AdoptionRequest(
          id: 'r_seed_1',
          petId: 'p7',
          petName: 'Rocky',
          adopterName: 'Aarav Kumar',
          adopterEmail: 'aarav@example.com',
          adopterPhone: '9876543210',
          message: 'We have a safe fenced yard and would love to adopt Rocky.',
          createdAtIso: DateTime.now().subtract(const Duration(days: 1)).toIso8601String(),
          status: RequestStatus.pending,
        ),
      ];
      _statusOverrides['p7'] = PetStatus.pending;
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> saveAdopter(Adopter adopter) async {
    _adopter = adopter;
    await _store.saveAdopter(adopter);
    notifyListeners();
  }

  Future<void> toggleFavorite(String petId) async {
    if (_favoritePetIds.contains(petId)) {
      _favoritePetIds.remove(petId);
    } else {
      _favoritePetIds.add(petId);
    }
    await _store.saveFavorites(_favoritePetIds);
    notifyListeners();
  }

  Future<void> clearFavorites() async {
    if (_favoritePetIds.isEmpty) return;
    _favoritePetIds.clear();
    await _store.saveFavorites(_favoritePetIds);
    notifyListeners();
  }

  Future<void> submitRequest({
    required Pet pet,
    required String name,
    required String email,
    required String phone,
    required String message,
  }) async {
    final req = AdoptionRequest(
      id: 'r${DateTime.now().millisecondsSinceEpoch}',
      petId: pet.id,
      petName: pet.name,
      adopterName: name.trim(),
      adopterEmail: email.trim(),
      adopterPhone: phone.trim(),
      message: message.trim(),
      createdAtIso: DateTime.now().toIso8601String(),
      status: RequestStatus.pending,
    );
    _requests = <AdoptionRequest>[req, ..._requests];
    _statusOverrides[pet.id] = PetStatus.pending;
    await _store.saveRequests(_requests);
    await _store.saveStatusOverrides(_statusOverrides);
    notifyListeners();
  }

  Future<void> updateRequestStatus(AdoptionRequest request, RequestStatus status) async {
    _requests = _requests
        .map((r) => r.id == request.id ? r.copyWith(status: status) : r)
        .toList();
    if (status == RequestStatus.approved) {
      _statusOverrides[request.petId] = PetStatus.adopted;
    } else if (status == RequestStatus.rejected) {
      final hasOtherPending = _requests.any((r) => r.petId == request.petId && r.status == RequestStatus.pending);
      _statusOverrides[request.petId] = hasOtherPending ? PetStatus.pending : PetStatus.available;
    } else {
      _statusOverrides[request.petId] = PetStatus.pending;
    }
    await _store.saveRequests(_requests);
    await _store.saveStatusOverrides(_statusOverrides);
    notifyListeners();
  }

  int get pendingCount => _requests.where((r) => r.status == RequestStatus.pending).length;
  int get approvedCount => _requests.where((r) => r.status == RequestStatus.approved).length;
  int get availableCount => pets.where((p) => p.status == PetStatus.available).length;
}
