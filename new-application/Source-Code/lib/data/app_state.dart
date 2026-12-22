import 'package:flutter/foundation.dart';

import '../models/adopter.dart';
import '../models/adoption_request.dart';
import '../models/pet.dart';

/// Application-wide state for FurryFriends (filled in M4/M5/M6).
class AppState extends ChangeNotifier {
  List<Pet> get pets => const <Pet>[];
  List<AdoptionRequest> get requests => const <AdoptionRequest>[];
  Set<String> get favoritePetIds => const <String>{};
  Adopter get adopter => const Adopter();
}
