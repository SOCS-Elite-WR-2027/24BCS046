import "package:flutter_test/flutter_test.dart";

import "package:furryfriends/data/pet_repository.dart";
import "package:furryfriends/models/pet.dart";

void main() {
  test("seeded catalog has dogs, cats and featured pets", () {
    expect(seededPets.isNotEmpty, true);
    expect(seededPets.any((p) => p.species == PetSpecies.dog), true);
    expect(seededPets.any((p) => p.species == PetSpecies.cat), true);
    expect(seededPets.any((p) => p.isFeatured), true);
  });

  test("pet age label formats correctly", () {
    const young = Pet(id: "t1", name: "Pup", species: PetSpecies.dog, breed: "Mix", ageMonths: 5, gender: "Male", size: PetSize.small, shelterName: "S", location: "L", description: "d", healthNotes: "h", imageSeed: 1);
    const adult = Pet(id: "t2", name: "Dog", species: PetSpecies.dog, breed: "Mix", ageMonths: 24, gender: "Male", size: PetSize.small, shelterName: "S", location: "L", description: "d", healthNotes: "h", imageSeed: 2);
    expect(young.ageLabel, "5 mo");
    expect(adult.ageLabel, "2 yr");
  });
}
