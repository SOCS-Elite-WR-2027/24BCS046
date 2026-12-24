/// Species categories supported by FurryFriends Adopt.
enum PetSpecies { dog, cat, rabbit, bird, other }

/// Adoption availability status.
enum AdoptionStatus { available, pending, adopted }

/// Domain model representing an adoptable pet.
class PetModel {
  const PetModel({
    required this.id,
    required this.name,
    required this.species,
    required this.breed,
    required this.ageLabel,
    required this.gender,
    required this.size,
    required this.shelterId,
    required this.shelterName,
    required this.location,
    required this.description,
    required this.isVaccinated,
    required this.isNeutered,
    required this.status,
    this.imageUrl = '',
    this.tags = const [],
    this.isFeatured = false,
    this.isRecentlyAdded = false,
    this.createdAtIso = '',
  });

  final String id;
  final String name;
  final PetSpecies species;
  final String breed;
  final String ageLabel;
  final String gender;
  final String size;
  final String shelterId;
  final String shelterName;
  final String location;
  final String description;
  final bool isVaccinated;
  final bool isNeutered;
  final AdoptionStatus status;
  final String imageUrl;
  final List<String> tags;
  final bool isFeatured;
  final bool isRecentlyAdded;
  final String createdAtIso;

  factory PetModel.fromJson(Map<String, dynamic> json) {
    return PetModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      species: PetSpecies.values.firstWhere(
        (e) => e.name == json['species'],
        orElse: () => PetSpecies.other,
      ),
      breed: json['breed'] as String? ?? '',
      ageLabel: json['ageLabel'] as String? ?? '',
      gender: json['gender'] as String? ?? '',
      size: json['size'] as String? ?? '',
      shelterId: json['shelterId'] as String? ?? '',
      shelterName: json['shelterName'] as String? ?? '',
      location: json['location'] as String? ?? '',
      description: json['description'] as String? ?? '',
      isVaccinated: json['isVaccinated'] as bool? ?? false,
      isNeutered: json['isNeutered'] as bool? ?? false,
      status: AdoptionStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => AdoptionStatus.available,
      ),
      imageUrl: json['imageUrl'] as String? ?? '',
      tags: List<String>.from(json['tags'] as List? ?? const []),
      isFeatured: json['isFeatured'] as bool? ?? false,
      isRecentlyAdded: json['isRecentlyAdded'] as bool? ?? false,
      createdAtIso: json['createdAtIso'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'species': species.name,
      'breed': breed,
      'ageLabel': ageLabel,
      'gender': gender,
      'size': size,
      'shelterId': shelterId,
      'shelterName': shelterName,
      'location': location,
      'description': description,
      'isVaccinated': isVaccinated,
      'isNeutered': isNeutered,
      'status': status.name,
      'imageUrl': imageUrl,
      'tags': tags,
      'isFeatured': isFeatured,
      'isRecentlyAdded': isRecentlyAdded,
      'createdAtIso': createdAtIso,
    };
  }
}
