import 'package:flutter_test/flutter_test.dart';
import 'package:furryfriends/data/pet_repository.dart';
import 'package:furryfriends/models/pet.dart';

void main() {
  test('seeded catalog has home menu data', () {
    expect(seededPets, isNotEmpty);
    expect(seededPets.where((p) => p.species == PetSpecies.dog).length, greaterThan(0));
    expect(seededPets.where((p) => p.species == PetSpecies.cat).length, greaterThan(0));
    expect(seededPets.where((p) => p.isFeatured).length, greaterThanOrEqualTo(4));
    expect(seededPets.first.name, 'Buddy');
  });
}
