/// Pet species/category.
enum PetSpecies { dog, cat }

/// Pet size classification.
enum PetSize { small, medium, large }

/// Adoption availability status.
enum PetStatus { available, pending, adopted }

/// A rescued pet available through local animal shelters.
class Pet {
  const Pet({
    required this.id,
    required this.name,
    required this.species,
    required this.breed,
    required this.ageMonths,
    required this.gender,
    required this.size,
    required this.shelterName,
    required this.location,
    required this.description,
    required this.healthNotes,
    required this.imageSeed,
    this.status = PetStatus.available,
    this.isFeatured = false,
  });

  final String id;
  final String name;
  final PetSpecies species;
  final String breed;
  final int ageMonths;
  final String gender;
  final PetSize size;
  final String shelterName;
  final String location;
  final String description;
  final String healthNotes;
  final int imageSeed;
  final PetStatus status;
  final bool isFeatured;

  String get ageLabel {
    if (ageMonths < 12) return '$ageMonths mo';
    final years = ageMonths ~/ 12;
    final months = ageMonths % 12;
    return months == 0 ? '$years yr' : '$years yr $months mo';
  }
}
