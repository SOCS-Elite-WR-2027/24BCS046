import 'package:flutter/foundation.dart';
import '../models/shelter_model.dart';
import '../repositories/shelter_repository.dart';
import '../utils/app_error.dart';

/// State provider for partner shelters.
class ShelterProvider extends ChangeNotifier {
  ShelterProvider(this._repository);

  final ShelterRepository _repository;

  List<ShelterModel> _shelters = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<ShelterModel> get shelters => List.unmodifiable(_shelters);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadShelters() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _shelters = await _repository.fetchShelters();
    } on AppError catch (e) {
      _errorMessage = e.message;
    } catch (_) {
      _errorMessage = 'Unable to load shelters right now.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
