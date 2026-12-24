import 'package:flutter/foundation.dart';
import '../models/pet_model.dart';
import '../repositories/pet_repository.dart';
import '../utils/app_error.dart';

/// State provider for adoptable pets, filtering, and favorites.
class PetProvider extends ChangeNotifier {
  PetProvider(this._repository);

  final PetRepository _repository;

  List<PetModel> _pets = [];
  Set<String> _favoriteIds = {};
  PetSpecies? _selectedSpecies;
  String _searchQuery = '';
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  PetSpecies? get selectedSpecies => _selectedSpecies;
  String get searchQuery => _searchQuery;
  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);

  List<PetModel> get filteredPets {
    return _pets.where((pet) {
      final matchesSpecies =
          _selectedSpecies == null || pet.species == _selectedSpecies;
      final q = _searchQuery.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          pet.name.toLowerCase().contains(q) ||
          pet.breed.toLowerCase().contains(q) ||
          pet.location.toLowerCase().contains(q);
      return matchesSpecies && matchesQuery;
    }).toList();
  }

  List<PetModel> get favoritePets =>
      _pets.where((pet) => _favoriteIds.contains(pet.id)).toList();

  List<PetModel> get featuredPets =>
      _pets.where((pet) => pet.isFeatured).toList();

  List<PetModel> get recentlyAddedPets =>
      _pets.where((pet) => pet.isRecentlyAdded).toList();

  bool isFavorite(String petId) => _favoriteIds.contains(petId);

  Future<void> loadInitialData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        _repository.fetchPets(),
        _repository.fetchFavoriteIds(),
      ]);
      _pets = results[0] as List<PetModel>;
      _favoriteIds = results[1] as Set<String>;
    } on AppError catch (e) {
      _errorMessage = e.message;
    } catch (_) {
      _errorMessage = 'Unable to load pets right now. Please try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setSpeciesFilter(PetSpecies? species) {
    _selectedSpecies = species;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> toggleFavorite(String petId) async {
    final updated = Set<String>.from(_favoriteIds);
    if (updated.contains(petId)) {
      updated.remove(petId);
    } else {
      updated.add(petId);
    }
    _favoriteIds = updated;
    notifyListeners();

    try {
      await _repository.saveFavoriteIds(updated);
    } on AppError catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    }
  }
}
