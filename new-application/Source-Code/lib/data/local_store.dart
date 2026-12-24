import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/adopter.dart';
import '../models/adoption_request.dart';
import '../models/pet.dart';

class LocalStore {
  static const _adopterKey = 'adopter_profile';
  static const _requestsKey = 'adoption_requests';
  static const _favoritesKey = 'favorite_pet_ids';
  static const _statusKey = 'pet_status_overrides';

  Future<Adopter> loadAdopter() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_adopterKey);
    if (raw == null || raw.isEmpty) return const Adopter();
    try {
      return Adopter.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return const Adopter();
    }
  }

  Future<void> saveAdopter(Adopter adopter) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_adopterKey, jsonEncode(adopter.toJson()));
  }

  Future<List<AdoptionRequest>> loadRequests() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_requestsKey);
    if (raw == null || raw.isEmpty) return <AdoptionRequest>[];
    try {
      final list = (jsonDecode(raw) as List).cast<dynamic>();
      return list
          .map((e) => AdoptionRequest.fromJson((e as Map).cast<String, dynamic>()))
          .toList();
    } catch (_) {
      return <AdoptionRequest>[];
    }
  }

  Future<void> saveRequests(List<AdoptionRequest> requests) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_requestsKey, jsonEncode(requests.map((e) => e.toJson()).toList()));
  }

  Future<Set<String>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_favoritesKey) ?? const <String>[];
    return list.toSet();
  }

  Future<void> saveFavorites(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_favoritesKey, ids.toList());
  }

  Future<Map<String, PetStatus>> loadStatusOverrides() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_statusKey);
    if (raw == null || raw.isEmpty) return <String, PetStatus>{};
    try {
      final map = (jsonDecode(raw) as Map).cast<String, dynamic>();
      return map.map((k, v) => MapEntry(k, PetStatusX.fromName(v as String)));
    } catch (_) {
      return <String, PetStatus>{};
    }
  }

  Future<void> saveStatusOverrides(Map<String, PetStatus> map) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_statusKey, jsonEncode(map.map((k, v) => MapEntry(k, v.name))));
  }
}
