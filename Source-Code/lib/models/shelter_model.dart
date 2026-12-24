/// Domain model representing an animal shelter or rescue organization.
class ShelterModel {
  const ShelterModel({
    required this.id,
    required this.name,
    required this.city,
    required this.address,
    required this.phone,
    required this.email,
    required this.description,
    this.isVerified = true,
  });

  final String id;
  final String name;
  final String city;
  final String address;
  final String phone;
  final String email;
  final String description;
  final bool isVerified;

  factory ShelterModel.fromJson(Map<String, dynamic> json) {
    return ShelterModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      city: json['city'] as String? ?? '',
      address: json['address'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      email: json['email'] as String? ?? '',
      description: json['description'] as String? ?? '',
      isVerified: json['isVerified'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'city': city,
      'address': address,
      'phone': phone,
      'email': email,
      'description': description,
      'isVerified': isVerified,
    };
  }
}
