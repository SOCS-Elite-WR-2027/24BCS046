import 'package:flutter/foundation.dart';
import '../models/pet_model.dart';
import '../repositories/pet_repository.dart';
import '../utils/app_error.dart';

/// Sort order for pet listings.
enum PetSortOrder { newest, oldest }

/// Age bracket filter options.
enum PetAgeGroup { underOneYear, oneYearPlus }

/// State provider for adoptable pets, filtering, sorting, and favorites.
class PetProvider extends ChangeNotifier {
  PetProvider(this._repository);

  final PetRepository _repository;

  List<PetModel> _pets = [];
  Set<String> _favoriteIds = {};
  PetSpecies? _selectedSpecies;
  String? _selectedGender;
  String? _selectedLocation;
  PetAgeGroup? _selectedAgeGroup;
  PetSortOrder _sortOrder = PetSortOrder.newest;
  String _searchQuery = '';
  bool _isLoading = false;
  String? _errorMessage;

  List<PetModel> get allPets => List.unmodifiable(_pets);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  PetSpecies? get selectedSpecies => _selectedSpecies;
  String? get selectedGender => _selectedGender;
  String? get selectedLocation => _selectedLocation;
  PetAgeGroup? get selectedAgeGroup => _selectedAgeGroup;
  PetSortOrder get sortOrder => _sortOrder;
  String get searchQuery => _searchQuery;
  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);

  bool get hasActiveFilters =>
      _selectedSpecies != null ||
      _selectedGender != null ||
      _selectedLocation != null ||
      _selectedAgeGroup != null ||
      _searchQuery.trim().isNotEmpty;

  List<String> get availableGenders =>
      _pets.map((p) => p.gender).where((g) => g.isNotEmpty).toSet().toList()
        ..sort();

  List<String> get availableLocations =>
      _pets.map((p) => p.location).where((l) => l.isNotEmpty).toSet().toList()
        ..sort();

  List<PetModel> get filteredPets {
    final results = _pets.where((pet) {
      final matchesSpecies =
          _selectedSpecies == null || pet.species == _selectedSpecies;
      final matchesGender =
          _selectedGender == null || pet.gender == _selectedGender;
      final matchesLocation =
          _selectedLocation == null || pet.location == _selectedLocation;
      final matchesAge =
          _selectedAgeGroup == null || _matchesAgeGroup(pet, _selectedAgeGroup!);

      final q = _searchQuery.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          pet.name.toLowerCase().contains(q) ||
          pet.breed.toLowerCase().contains(q);

      return matchesSpecies &&
          matchesGender &&
          matchesLocation &&
          matchesAge &&
          matchesQuery;
    }).toList();

    results.sort((a, b) {
      final cmp = a.createdAtIso.compareTo(b.createdAtIso);
      return _sortOrder == PetSortOrder.newest ? -cmp : cmp;
    });

    return results;
  }

  static bool _matchesAgeGroup(PetModel pet, PetAgeGroup group) {
    final isMonths = pet.ageLabel.toLowerCase().contains('mo');
    return switch (group) {
      PetAgeGroup.underOneYear => isMonths,
      PetAgeGroup.oneYearPlus => !isMonths,
    };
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

  void setGenderFilter(String? gender) {
    _selectedGender = gender;
    notifyListeners();
  }

  void setLocationFilter(String? location) {
    _selectedLocation = location;
    notifyListeners();
  }

  void setAgeGroupFilter(PetAgeGroup? ageGroup) {
    _selectedAgeGroup = ageGroup;
    notifyListeners();
  }

  void setSortOrder(PetSortOrder order) {
    _sortOrder = order;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void resetFilters() {
    _selectedSpecies = null;
    _selectedGender = null;
    _selectedLocation = null;
    _selectedAgeGroup = null;
    _searchQuery = '';
    notifyListeners();
  }

  Future<void> addPet(PetModel pet) async {
    _pets = [pet, ..._pets];
    notifyListeners();
    try {
      await _repository.savePets(_pets);
    } on AppError catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    }
  }

  Future<void> updatePet(PetModel pet) async {
    _pets = _pets.map((p) => p.id == pet.id ? pet : p).toList();
    notifyListeners();
    try {
      await _repository.savePets(_pets);
    } on AppError catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    }
  }

  Future<void> deletePet(String petId) async {
    _pets = _pets.where((p) => p.id != petId).toList();
    final updatedFavorites = Set<String>.from(_favoriteIds)..remove(petId);
    final favoritesChanged = updatedFavorites.length != _favoriteIds.length;
    _favoriteIds = updatedFavorites;
    notifyListeners();
    try {
      await _repository.savePets(_pets);
      if (favoritesChanged) {
        await _repository.saveFavoriteIds(updatedFavorites);
      }
    } on AppError catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    }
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
