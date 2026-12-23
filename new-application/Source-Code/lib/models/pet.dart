import 'package:flutter/foundation.dart';

enum PetSpecies { dog, cat }

extension PetSpeciesX on PetSpecies {
  String get label => this == PetSpecies.dog ? 'Dog' : 'Cat';
  String get emoji => this == PetSpecies.dog ? '🐶' : '🐱';
  static PetSpecies fromName(String value) =>
      PetSpecies.values.firstWhere((e) => e.name == value, orElse: () => PetSpecies.dog);
}

enum PetSize { small, medium, large }

extension PetSizeX on PetSize {
  String get label => switch (this) {
        PetSize.small => 'Small',
        PetSize.medium => 'Medium',
        PetSize.large => 'Large',
      };
  static PetSize fromName(String value) =>
      PetSize.values.firstWhere((e) => e.name == value, orElse: () => PetSize.medium);
}

enum PetStatus { available, pending, adopted }

extension PetStatusX on PetStatus {
  String get label => switch (this) {
        PetStatus.available => 'Available',
        PetStatus.pending => 'Pending',
        PetStatus.adopted => 'Adopted',
      };
  static PetStatus fromName(String value) =>
      PetStatus.values.firstWhere((e) => e.name == value, orElse: () => PetStatus.available);
}

@immutable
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

  String get imageUrl => 'https://placedog.net/600/600?id=$imageSeed';
  String get imageUrlCat => 'https://cataas.com/cat?width=600&height=600&seed=$imageSeed';
  String get photoUrl => species == PetSpecies.dog ? imageUrl : imageUrlCat;

  Pet copyWith({PetStatus? status, bool? isFeatured}) => Pet(
        id: id,
        name: name,
        species: species,
        breed: breed,
        ageMonths: ageMonths,
        gender: gender,
        size: size,
        shelterName: shelterName,
        location: location,
        description: description,
        healthNotes: healthNotes,
        imageSeed: imageSeed,
        status: status ?? this.status,
        isFeatured: isFeatured ?? this.isFeatured,
      );
}

